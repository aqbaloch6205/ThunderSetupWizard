package com.thunder.setupwizard.hook

import android.app.Activity
import android.app.Application
import android.content.Context
import android.os.Bundle
import android.provider.Settings
import android.util.Log
import android.view.ViewTreeObserver
import java.util.WeakHashMap
import java.util.function.BiConsumer

/** Entry point. ThunderHooks.smali creates this and calls accept(hostApp, ourContext). */
class SuwBridge : BiConsumer<Application, Context> {

    private val watched = WeakHashMap<Activity, ViewTreeObserver.OnGlobalLayoutListener>()

    override fun accept(app: Application, thunder: Context) {
        app.registerActivityLifecycleCallbacks(object : Application.ActivityLifecycleCallbacks {
            override fun onActivityResumed(a: Activity) = watch(a)
            override fun onActivityDestroyed(a: Activity) { watched.remove(a) }
            override fun onActivityCreated(a: Activity, s: Bundle?) {}
            override fun onActivityStarted(a: Activity) {}
            override fun onActivityPaused(a: Activity) {}
            override fun onActivityStopped(a: Activity) {}
            override fun onActivitySaveInstanceState(a: Activity, s: Bundle) {}
        })
        Log.i(TAG, "attached to ${app.packageName}")
    }

    private fun watch(a: Activity) {
        // kill switch: adb shell settings put global thunder_suw_skin 0
        if (Settings.Global.getInt(a.contentResolver, "thunder_suw_skin", 1) == 0) return
        if (watched.containsKey(a)) return
        val root = a.window?.decorView ?: return
        var logged = ""
        // fragments swap content after resume, so re-apply on every layout pass
        val l = ViewTreeObserver.OnGlobalLayoutListener {
            try {
                SuwSkin.apply(a, root)
                val tree = SuwSkin.dump(root)
                if (tree != logged) {
                    logged = tree
                    Log.d(TAG, "screen ${a.javaClass.name}")
                    tree.lineSequence().forEach { Log.d(TAG, it) }
                }
            } catch (t: Throwable) {
                Log.w(TAG, "skin failed, stock stays", t)
            }
        }
        watched[a] = l
        root.viewTreeObserver.addOnGlobalLayoutListener(l)
    }

    companion object { const val TAG = "ThunderSuw" }
}
