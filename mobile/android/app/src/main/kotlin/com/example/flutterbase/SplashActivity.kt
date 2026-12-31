package com.example.flutterbase

import android.app.Activity
import android.content.Intent
import android.graphics.Color
import android.os.Bundle
import android.view.View
import android.widget.ImageView

/**
 * Shows the splash picture at once, while Flutter starts behind it.
 *
 * Android 12 and newer draw their own blank screen before a normal activity.
 * They skip it for this one, because its theme is translucent.
 */
class SplashActivity : Activity() {
    private var started = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // Same area as a Flutter page, so the picture does not move afterwards
        @Suppress("DEPRECATION")
        window.statusBarColor = Color.argb(64, 0, 0, 0)
        @Suppress("DEPRECATION")
        window.decorView.systemUiVisibility =
            View.SYSTEM_UI_FLAG_LAYOUT_STABLE or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN

        val screen = resources.displayMetrics
        val isWide = screen.widthPixels.toFloat() / screen.heightPixels > 0.8f
        val picture = ImageView(this).apply {
            setBackgroundResource(R.color.splash_background)
            setImageResource(R.drawable.splash_screen)
            scaleType =
                if (isWide) ImageView.ScaleType.FIT_CENTER else ImageView.ScaleType.CENTER_CROP
        }
        setContentView(picture)

        // Starting Flutter blocks this thread, so the picture is drawn first
        picture.postOnAnimation { picture.postOnAnimation { picture.post(::openApp) } }
    }

    private fun openApp() {
        if (started || isFinishing) return
        started = true
        startActivity(
            Intent(this, MainActivity::class.java).apply {
                // `flutter run` passes its debug settings this way
                intent.extras?.let(::putExtras)
                addFlags(Intent.FLAG_ACTIVITY_NO_ANIMATION)
            },
        )
        @Suppress("DEPRECATION")
        overridePendingTransition(0, 0)
    }
}
