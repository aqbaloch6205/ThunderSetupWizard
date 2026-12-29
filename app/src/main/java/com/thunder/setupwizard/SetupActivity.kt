package com.thunder.setupwizard

import android.app.Activity
import android.app.UiModeManager
import android.app.admin.DevicePolicyManager
import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.os.Bundle
import android.provider.Settings
import android.view.Gravity
import android.view.View
import android.view.WindowInsets
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import android.window.OnBackInvokedDispatcher

class SetupActivity : Activity() {
    private class Page(val kind: String, val title: String, val sub: String, val next: String = "Next")

    private val pages = listOf(
        Page("charge", "Welcome to Thunder", "Let's set up your phone", "Get started"),
        Page("globe", "Language", "Choose the language for your phone"),
        Page("wifi", "Wi-Fi", "Connect to a network, or skip for now"),
        Page("moon", "Appearance", "Pick light or dark"),
        Page("lock", "Screen lock", "Protect your phone with a PIN or pattern"),
        Page("charge", "All set", "Thunder OS is ready", "Start")
    )
    private var page = 0
    private lateinit var pal: Pal

    override fun onCreate(state: Bundle?) {
        super.onCreate(state)
        pal = Pal(isNight(this))
        page = state?.getInt("page") ?: 0
        onBackInvokedDispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_DEFAULT) {
            if (page > 0) go(page - 1)
        }
        show(0)
        barsFor(pal.night)
    }

    override fun onSaveInstanceState(out: Bundle) {
        super.onSaveInstanceState(out)
        out.putInt("page", page)
    }

    // Redraw after coming back from Settings, so the Wi-Fi status is fresh
    override fun onRestart() { super.onRestart(); show(0) }

    private fun go(to: Int) {
        val dir = if (to > page) 1 else -1
        page = to
        show(dir)
    }

    private fun label(s: String, size: Float, color: Int, bold: Boolean = false) = TextView(this).apply {
        text = s; textSize = size; setTextColor(color); gravity = Gravity.CENTER
        if (bold) typeface = Typeface.DEFAULT_BOLD
    }

    private fun button(s: String, fill: Int, color: Int, click: () -> Unit) = label(s, 16f, color, true).apply {
        background = rounded(fill, 100)
        setOnClickListener { click() }
        pressScale()
    }

    private fun lp(top: Int = 0, height: Int = -2) = LinearLayout.LayoutParams(-1, height).apply { topMargin = dp(top) }

    private fun show(dir: Int) {
        val p = pages[page]
        val col = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(24), dp(24), dp(24), dp(20))
        }
        col.addView(label("THUNDER OS  ·  ${page + 1}/${pages.size}", 12f, pal.accent, true).apply { letterSpacing = 0.18f }, lp())
        val badge = FrameLayout(this).apply {
            background = GradientDrawable(GradientDrawable.Orientation.TL_BR, intArrayOf(0xFF38BDF8.toInt(), 0xFF8B5CF6.toInt()))
                .apply { cornerRadius = dp(28).toFloat() }
            addView(SysGlyph(this@SetupActivity, p.kind), FrameLayout.LayoutParams(dp(46), dp(46), Gravity.CENTER))
        }
        col.addView(badge, LinearLayout.LayoutParams(dp(92), dp(92)).apply { topMargin = dp(48); gravity = Gravity.CENTER_HORIZONTAL })
        col.addView(label(p.title, 30f, pal.text, true), lp(24))
        col.addView(label(p.sub, 15f, pal.sub), lp(8))

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = FrostDrawable(this@SetupActivity, pal.night, 28)
            setPadding(dp(16), dp(16), dp(16), dp(16))
        }
        fun action(s: String, on: Boolean = false, click: () -> Unit) {
            card.addView(button(s, if (on) pal.accent else pal.chip, if (on) -1 else pal.text, click),
                lp(if (card.childCount > 0) 10 else 0, dp(52)))
        }
        when (p.kind) {
            "globe" -> action(resources.configuration.locales[0].displayName) { open(Intent(Settings.ACTION_LOCALE_SETTINGS)) }
            "wifi" -> action(if (online()) "Connected  ·  Change network" else "Choose network") { open(Intent(Settings.ACTION_WIFI_SETTINGS)) }
            "moon" -> {
                val ui = getSystemService(UiModeManager::class.java)
                action("Light", !pal.night) { ui.setNightModeActivated(false) }
                action("Dark", pal.night) { ui.setNightModeActivated(true) }
            }
            "lock" -> action("Set screen lock") { open(Intent(DevicePolicyManager.ACTION_SET_NEW_PASSWORD)) }
        }
        if (card.childCount > 0) col.addView(card, lp(32))

        col.addView(View(this), LinearLayout.LayoutParams(-1, 0, 1f))
        col.addView(button(p.next, pal.accent, -1) { if (page == pages.lastIndex) done() else go(page + 1) }, lp(0, dp(56)))
        col.addView(button("Back", 0, pal.sub) { go(page - 1) }.apply {
            visibility = if (page > 0) View.VISIBLE else View.INVISIBLE
        }, lp(4, dp(48)))

        col.setOnApplyWindowInsetsListener { v, ins ->
            val b = ins.getInsets(WindowInsets.Type.systemBars())
            v.setPadding(dp(24), b.top + dp(24), dp(24), b.bottom + dp(20))
            WindowInsets.CONSUMED
        }
        col.setBackgroundColor(pal.bg)
        setContentView(col)
        if (dir != 0) {
            col.translationX = dir * dp(90).toFloat()
            col.alpha = 0f
            col.animate().translationX(0f).alpha(1f).setDuration(440).setInterpolator(Motion.emphasized).start()
        }
    }

    private fun online(): Boolean {
        val cm = getSystemService(ConnectivityManager::class.java)
        return cm.getNetworkCapabilities(cm.activeNetwork)?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
    }

    private fun open(i: Intent) {
        try { startActivity(i) } catch (e: Exception) {
            Log2.e("open ${i.action}", e)
            Toast.makeText(this, "Not available, you can set this later", Toast.LENGTH_SHORT).show()
        }
    }

    /** Mark the phone as set up, switch this wizard off, go to the launcher. */
    private fun done() {
        try {
            Settings.Global.putInt(contentResolver, Settings.Global.DEVICE_PROVISIONED, 1)
            Settings.Secure.putInt(contentResolver, "user_setup_complete", 1)
        } catch (e: SecurityException) {
            Log2.e("finish", e)
            Toast.makeText(this, "Missing WRITE_SECURE_SETTINGS: install as priv-app", Toast.LENGTH_LONG).show()
            return
        }
        packageManager.setComponentEnabledSetting(ComponentName(this, SetupActivity::class.java),
            PackageManager.COMPONENT_ENABLED_STATE_DISABLED, PackageManager.DONT_KILL_APP)
        startActivity(Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        finish()
    }
}
