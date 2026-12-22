package com.example.app_apromixpolo

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class ScrollRulesTest {
    private val minute = 60_000L

    private fun rules() = ScrollRules(15 * minute, 30 * minute)

    /** Scrolls minute by minute and returns the first action that is not NONE. */
    private fun scrollUntilAction(rules: ScrollRules, maxMinutes: Int): Pair<Int, ScrollAction>? {
        for (m in 1..maxMinutes) {
            val action = rules.addScrolled(minute)
            if (action != ScrollAction.NONE) return m to action
        }
        return null
    }

    @Test
    fun smallNoticeAtFifteenMinutes() {
        val (minutes, action) = scrollUntilAction(rules(), 40)!!
        assertEquals(15, minutes)
        assertEquals(ScrollAction.SHOW_SMALL, action)
    }

    @Test
    fun nothingBeforeTheFirstNotice() {
        val rules = rules()
        for (m in 1..14) assertEquals(ScrollAction.NONE, rules.addScrolled(minute))
    }

    @Test
    fun noRepeatWhileWaitingForTheChoice() {
        val rules = rules()
        scrollUntilAction(rules, 40)
        assertEquals(ScrollAction.NONE, rules.addScrolled(minute))
    }

    @Test
    fun snoozeBringsTheNoticeBackFiveMinutesLater() {
        val rules = rules()
        scrollUntilAction(rules, 40)
        assertTrue(rules.snooze())
        assertEquals(1, rules.remainingSnoozes)
        val (minutes, action) = scrollUntilAction(rules, 10)!!
        assertEquals(5, minutes)
        assertEquals(ScrollAction.SHOW_SMALL, action)
    }

    @Test
    fun afterTwoSnoozesTheFullScreenComes() {
        val rules = rules()
        scrollUntilAction(rules, 40) // 15
        rules.snooze()
        scrollUntilAction(rules, 10) // 20
        rules.snooze()
        assertEquals(0, rules.remainingSnoozes)
        val (minutes, action) = scrollUntilAction(rules, 10)!!
        assertEquals(5, minutes)
        assertEquals(ScrollAction.SHOW_FULL, action)
    }

    @Test
    fun noThirdSnooze() {
        val rules = rules()
        scrollUntilAction(rules, 40)
        rules.snooze()
        scrollUntilAction(rules, 10)
        rules.snooze()
        assertFalse(rules.snooze())
    }

    @Test
    fun fullScreenAtThirtyMinutesWhenNothingIsPostponed() {
        val rules = ScrollRules(0, 30 * minute)
        val (minutes, action) = scrollUntilAction(rules, 40)!!
        assertEquals(30, minutes)
        assertEquals(ScrollAction.SHOW_FULL, action)
    }

    @Test
    fun snoozingTheFullScreenDelaysItFiveMinutes() {
        val rules = ScrollRules(0, 30 * minute)
        scrollUntilAction(rules, 40)
        assertTrue(rules.snooze())
        val (minutes, action) = scrollUntilAction(rules, 10)!!
        assertEquals(5, minutes)
        assertEquals(ScrollAction.SHOW_FULL, action)
    }

    @Test
    fun bothNoticesOffNeverWarn() {
        val rules = ScrollRules(0, 0)
        assertEquals(null, scrollUntilAction(rules, 120))
    }

    @Test
    fun leavingAndComingBackShowsTheSameNoticeAgain() {
        val rules = rules()
        scrollUntilAction(rules, 40)
        rules.cancelAwaiting()
        assertEquals(ScrollAction.SHOW_SMALL, rules.addScrolled(minute))
    }

    @Test
    fun resetStartsOver() {
        val rules = rules()
        scrollUntilAction(rules, 40)
        rules.snooze()
        rules.reset()
        assertEquals(2, rules.remainingSnoozes)
        assertEquals(0L, rules.scrolledMs)
        val (minutes, _) = scrollUntilAction(rules, 40)!!
        assertEquals(15, minutes)
    }
}
