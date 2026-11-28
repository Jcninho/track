package com.example.track

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin
import kotlin.math.abs

class CalorieWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
    ) {
        val prefs = HomeWidgetPlugin.getData(context)

        val consumed = prefs.getInt("consumed_kcal", 0)
        val goal = prefs.getInt("goal_kcal", 2100).coerceAtLeast(1)
        val remaining = prefs.getInt("remaining_kcal", goal - consumed)
        val progress = prefs.getInt("progress_percent", 0).coerceIn(0, 100)
        val waterGlasses = prefs.getInt("water_glasses", 0)
        val waterTarget = prefs.getInt("water_target", 8).coerceAtLeast(1)

        val openAppIntent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pendingIntent = PendingIntent.getActivity(
            context,
            0,
            openAppIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        for (widgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.calorie_widget).apply {
                setTextViewText(R.id.widget_consumed, "$consumed kcal")
                setTextViewText(R.id.widget_goal, "/ $goal kcal")
                setTextViewText(R.id.widget_water, "💧 $waterGlasses/$waterTarget")
                setProgressBar(R.id.widget_progress, 100, progress, false)

                if (remaining < 0) {
                    val over = abs(remaining)
                    setTextViewText(R.id.widget_remaining, "+$over kcal en trop")
                    setTextColor(R.id.widget_remaining, Color.parseColor("#DC2626"))
                } else {
                    setTextViewText(R.id.widget_remaining, "$remaining kcal rest.")
                    setTextColor(R.id.widget_remaining, Color.parseColor("#0F766E"))
                }

                setOnClickPendingIntent(R.id.widget_root, pendingIntent)
            }

            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
