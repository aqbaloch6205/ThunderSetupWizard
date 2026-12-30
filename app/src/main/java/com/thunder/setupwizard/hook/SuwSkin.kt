package com.thunder.setupwizard.hook

import android.app.Activity
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.CompoundButton
import android.widget.TextView

/** First Thunder look: background, title, subtitle and buttons. Matches by id name and view type only. */
object SuwSkin {
    private val done = java.util.WeakHashMap<View, Boolean>()

    fun apply(a: Activity, root: View) {
        val night = a.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK ==
            Configuration.UI_MODE_NIGHT_YES
        val bg = if (night) Color.parseColor("#0B0D12") else Color.parseColor("#F4F5FA")
        if (done.put(root, true) == null) a.window.setBackgroundDrawable(ColorDrawable(bg))
        walk(root) { v ->
            if (done.containsKey(v)) return@walk
            val id = idName(v)
            when {
                v is Button && v !is CompoundButton -> pill(v, night)
                v is TextView && id.endsWith("layout_title") -> {
                    v.typeface = Typeface.create("sans-serif", Typeface.BOLD)
                    v.setTextColor(if (night) Color.WHITE else Color.parseColor("#10121A"))
                    v.letterSpacing = -0.01f
                }
                v is TextView && id.endsWith("layout_subtitle") ->
                    v.setTextColor(if (night) Color.parseColor("#B7BCCB") else Color.parseColor("#565C6E"))
                else -> return@walk
            }
            done[v] = true
        }
    }

    private fun pill(b: Button, night: Boolean) {
        // a filled (primary) button has a background tint or a light label on it
        val primary = Color.luminance(b.currentTextColor) > 0.6f != night
        val fill = when {
            primary -> Color.parseColor("#5B6CFF")
            night -> Color.parseColor("#1D2130")
            else -> Color.parseColor("#E4E7F5")
        }
        val shape = GradientDrawable().apply { setColor(fill); cornerRadius = 999f }
        b.backgroundTintList = null
        b.background = RippleDrawable(ColorStateList.valueOf(0x33FFFFFF), shape, null)
        b.setTextColor(if (primary || night) Color.WHITE else Color.parseColor("#2A37B5"))
        b.stateListAnimator = null
        val pad = (20 * b.resources.displayMetrics.density).toInt()
        b.setPadding(pad, b.paddingTop, pad, b.paddingBottom)
    }

    private fun idName(v: View): String = try {
        if (v.id == View.NO_ID) "" else v.resources.getResourceEntryName(v.id)
    } catch (t: Throwable) {
        ""
    }

    private fun walk(v: View, f: (View) -> Unit) {
        f(v)
        if (v is ViewGroup) for (i in 0 until v.childCount) walk(v.getChildAt(i), f)
    }

    /** View types and ids only, never text: setup screens show account names and passwords. */
    fun dump(root: View): String = buildString {
        walk(root) { v -> if (v.id != View.NO_ID) append(v.javaClass.simpleName).append(' ').append(idName(v)).append('\n') }
    }
}
