package com.example.app_apromixpolo

import android.content.Context
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

/**
 * The two scroll notices, built with plain views because there is no Flutter
 * engine while the app is closed. Colors follow the dark theme of the app.
 */
object ScrollOverlays {
    private val BACKGROUND = Color.parseColor("#020202")
    private val SURFACE = Color.parseColor("#14201A")
    private val PRIMARY = Color.parseColor("#7A997C")
    private val ON_PRIMARY = Color.parseColor("#041407")
    private val TEXT = Color.parseColor("#E6EDE6")
    private val MUTED = Color.parseColor("#A9B3AA")
    private val OUTLINE = Color.parseColor("#3B4A3F")

    private fun dp(context: Context, value: Int): Int =
        (value * context.resources.displayMetrics.density).toInt()

    private fun box(context: Context, color: Int, radius: Int, stroke: Int? = null) =
        GradientDrawable().apply {
            setColor(color)
            cornerRadius = dp(context, radius).toFloat()
            if (stroke != null) setStroke(dp(context, 1), stroke)
        }

    private fun text(
        context: Context,
        value: String,
        size: Float,
        color: Int = TEXT,
        bold: Boolean = false,
    ) = TextView(context).apply {
        text = value
        textSize = size
        setTextColor(color)
        if (bold) setTypeface(typeface, Typeface.BOLD)
    }

    private fun button(
        context: Context,
        label: String,
        filled: Boolean,
        onClick: () -> Unit,
    ) = Button(context).apply {
        text = label
        isAllCaps = false
        setTextColor(if (filled) ON_PRIMARY else TEXT)
        background = if (filled) {
            box(context, PRIMARY, 24)
        } else {
            box(context, Color.TRANSPARENT, 24, OUTLINE)
        }
        setOnClickListener { onClick() }
    }

    private fun spaced(view: View, top: Int, context: Context): View {
        view.layoutParams = LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT,
        ).apply { topMargin = dp(context, top) }
        return view
    }

    /** The small notice: a card at the top of the screen. */
    fun small(
        context: Context,
        appName: String,
        minutes: Int,
        routineName: String,
        remaining: Int,
        onPause: () -> Unit,
        onMore: () -> Unit,
    ): View {
        val card = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(context, 20), dp(context, 20), dp(context, 20), dp(context, 16))
            background = box(context, SURFACE, 20, OUTLINE)
            elevation = dp(context, 8).toFloat()
        }
        card.addView(text(context, "$minutes min seguidos", 12f, PRIMARY, bold = true))
        card.addView(
            spaced(text(context, "Llevas $minutes min de scroll en $appName", 18f, bold = true), 6, context)
        )
        val goal = if (routineName.isEmpty()) "tu rutina" else "«$routineName»"
        card.addView(
            spaced(
                text(
                    context,
                    "¿Sigues buscando algo en concreto o prefieres volver a $goal?",
                    14f,
                    MUTED,
                ),
                6,
                context,
            )
        )
        val row = LinearLayout(context).apply { orientation = LinearLayout.HORIZONTAL }
        row.addView(
            button(context, "Hacer una pausa", false, onPause),
            LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                .apply { marginEnd = dp(context, 8) },
        )
        if (remaining > 0) {
            row.addView(
                button(context, "5 min más", true, onMore),
                LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f),
            )
        }
        card.addView(spaced(row, 12, context))
        val note = if (remaining > 0) {
            "Puedes usar \"5 min más\" máximo 2 veces · Quedan $remaining"
        } else {
            "Ya usaste los \"5 min más\" de esta vez"
        }
        card.addView(spaced(text(context, note, 12f, MUTED), 10, context))
        return card
    }

    /** Notice for passing the daily limit. It does not block anything. */
    fun limit(
        context: Context,
        limitMinutes: Int,
        onBack: () -> Unit,
        onContinue: () -> Unit,
    ): View {
        val card = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(context, 20), dp(context, 20), dp(context, 20), dp(context, 16))
            background = box(context, SURFACE, 20, OUTLINE)
            elevation = dp(context, 8).toFloat()
        }
        card.addView(text(context, "Límite diario", 12f, PRIMARY, bold = true))
        card.addView(
            spaced(text(context, "Llegaste a tus $limitMinutes min de hoy", 18f, bold = true), 6, context)
        )
        card.addView(
            spaced(
                text(
                    context,
                    "Es solo un aviso: tú decides. Cerrar aquí te devuelve tiempo para lo que importa.",
                    14f,
                    MUTED,
                ),
                6,
                context,
            )
        )
        val row = LinearLayout(context).apply { orientation = LinearLayout.HORIZONTAL }
        row.addView(
            button(context, "Seguir", false, onContinue),
            LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                .apply { marginEnd = dp(context, 8) },
        )
        row.addView(
            button(context, "Volver a mi rutina", true, onBack),
            LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f),
        )
        card.addView(spaced(row, 12, context))
        return card
    }

    /** The full screen pause. [onChoose] receives what the user picked. */
    fun full(
        context: Context,
        appName: String,
        minutes: Int,
        limitText: String,
        routineName: String,
        routineDetail: String,
        streak: Int,
        remaining: Int,
        onBack: (reason: String?) -> Unit,
        onFocus: (reason: String?) -> Unit,
        onMore: (reason: String?) -> Unit,
    ): View {
        var reason: String? = null
        val root = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(dp(context, 24), dp(context, 48), dp(context, 24), dp(context, 32))
            setBackgroundColor(BACKGROUND)
        }
        root.addView(text(context, "apromixpolo · $appName · ${minutes}m", 13f, MUTED))

        val badge = TextView(context).apply {
            text = "${minutes}m"
            textSize = 28f
            gravity = Gravity.CENTER
            setTextColor(PRIMARY)
            setTypeface(typeface, Typeface.BOLD)
            background = box(context, SURFACE, 80, OUTLINE)
        }
        root.addView(
            badge,
            LinearLayout.LayoutParams(dp(context, 120), dp(context, 120)).apply {
                topMargin = dp(context, 32)
            },
        )
        root.addView(
            spaced(
                text(context, "Haz una pausa antes de seguir", 24f, bold = true).apply {
                    gravity = Gravity.CENTER
                },
                24,
                context,
            )
        )
        root.addView(
            spaced(
                text(context, "Llevas $minutes min de scroll continuo. $limitText", 15f, MUTED).apply {
                    gravity = Gravity.CENTER
                },
                8,
                context,
            )
        )

        if (routineName.isNotEmpty()) {
            val card = LinearLayout(context).apply {
                orientation = LinearLayout.VERTICAL
                setPadding(dp(context, 16), dp(context, 14), dp(context, 16), dp(context, 14))
                background = box(context, SURFACE, 16, OUTLINE)
            }
            val head = LinearLayout(context).apply { orientation = LinearLayout.HORIZONTAL }
            head.addView(
                text(context, "Tu rutina pendiente hoy", 12f, PRIMARY, bold = true),
                LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f),
            )
            if (streak > 0) head.addView(text(context, "Racha $streak d", 12f, MUTED))
            card.addView(head)
            card.addView(spaced(text(context, routineName, 16f, bold = true), 4, context))
            if (routineDetail.isNotEmpty()) {
                card.addView(spaced(text(context, routineDetail, 13f, MUTED), 2, context))
            }
            root.addView(spaced(card, 20, context))
        }

        root.addView(spaced(text(context, "¿Qué te trajo al scroll ahora? (opcional)", 13f, MUTED), 20, context))
        val chips = LinearLayout(context).apply { orientation = LinearLayout.HORIZONTAL }
        val options = listOf("Cansancio", "Aburrimiento", "Inercia")
        val views = options.map { option ->
            Button(context).apply {
                text = option
                isAllCaps = false
                textSize = 12f
                setTextColor(TEXT)
                background = box(context, Color.TRANSPARENT, 20, OUTLINE)
            }
        }
        views.forEachIndexed { index, view ->
            view.setOnClickListener {
                reason = if (reason == options[index]) null else options[index]
                views.forEachIndexed { i, other ->
                    val selected = reason == options[i]
                    other.setTextColor(if (selected) ON_PRIMARY else TEXT)
                    other.background = if (selected) box(context, PRIMARY, 20) else box(context, Color.TRANSPARENT, 20, OUTLINE)
                }
            }
            chips.addView(
                view,
                LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
                    marginEnd = if (index < views.size - 1) dp(context, 6) else 0
                },
            )
        }
        root.addView(spaced(chips, 8, context))

        root.addView(spaced(button(context, "Volver a mi rutina", true) { onBack(reason) }, 24, context))
        root.addView(spaced(button(context, "Ir a concentración", false) { onFocus(reason) }, 8, context))
        if (remaining > 0) {
            root.addView(
                spaced(
                    button(context, "Seguir 5 min más (máx. 2 veces · quedan $remaining)", false) {
                        onMore(reason)
                    },
                    8,
                    context,
                )
            )
        }
        return root
    }
}
