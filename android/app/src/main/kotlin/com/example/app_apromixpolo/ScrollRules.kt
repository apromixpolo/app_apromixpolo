package com.example.app_apromixpolo

/** What the scroll guard should show next. */
enum class ScrollAction { NONE, SHOW_SMALL, SHOW_FULL }

/**
 * When to warn about continuous scrolling. See docs/reglas-de-negocio.md,
 * "Avisos de uso".
 *
 * - A small notice after [smallMs] of scrolling; a full screen pause after
 *   [fullMs]. A value of 0 turns that notice off.
 * - "5 min más" postpones the next notice by [snoozeMs], at most
 *   [maxSnoozes] times. When they are used up, the full screen pause
 *   comes instead of another small notice.
 *
 * It only counts time: the caller says how much scrolling happened and
 * resets it when the user leaves the apps.
 */
class ScrollRules(
    private val smallMs: Long,
    private val fullMs: Long,
    private val snoozeMs: Long = 5 * 60_000L,
    val maxSnoozes: Int = 2,
) {
    private var scrolled = 0L
    private var smallAt = NEVER
    private var fullAt = NEVER
    private var used = 0
    private var awaiting = false
    private var lastShown = ScrollAction.NONE

    init {
        reset()
    }

    /** Scrolling time of the current streak, in milliseconds. */
    val scrolledMs: Long get() = scrolled

    val remainingSnoozes: Int get() = maxSnoozes - used

    /** True while a notice is waiting for the user's choice. */
    val isAwaiting: Boolean get() = awaiting

    /** Starts over: the user left the apps for long enough. */
    fun reset() {
        scrolled = 0L
        used = 0
        awaiting = false
        lastShown = ScrollAction.NONE
        smallAt = if (smallMs > 0) smallMs else NEVER
        fullAt = if (fullMs > 0) fullMs else NEVER
    }

    /** Adds [ms] of scrolling and says if a notice is due. */
    fun addScrolled(ms: Long): ScrollAction {
        if (awaiting) return ScrollAction.NONE
        scrolled += ms

        if (scrolled >= fullAt) return show(ScrollAction.SHOW_FULL)
        if (scrolled >= smallAt) {
            if (used < maxSnoozes) return show(ScrollAction.SHOW_SMALL)
            // No more "5 min más": the pause screen replaces the small notice.
            smallAt = NEVER
            if (fullAt != NEVER) return show(ScrollAction.SHOW_FULL)
        }
        return ScrollAction.NONE
    }

    /** The user chose "5 min más". False when there are none left. */
    fun snooze(): Boolean {
        if (used >= maxSnoozes) return false
        used++
        awaiting = false
        if (lastShown == ScrollAction.SHOW_FULL) {
            fullAt = scrolled + snoozeMs
            smallAt = NEVER
        } else {
            smallAt = scrolled + snoozeMs
        }
        return true
    }

    /**
     * The notice went away without a choice (the user left the app). The
     * same notice shows again if the user comes back to scroll.
     */
    fun cancelAwaiting() {
        awaiting = false
    }

    private fun show(action: ScrollAction): ScrollAction {
        awaiting = true
        lastShown = action
        return action
    }

    private companion object {
        const val NEVER = Long.MAX_VALUE
    }
}
