package com.attendflow.attend_flow

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetBackgroundIntent
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

class AttendanceWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        for (widgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.attendance_widget)

            val title = widgetData.getString("title", "Bunkmeter") ?: "Bunkmeter"
            val subtitle = widgetData.getString("subtitle", "Open app to set up timetable")
                ?: "Open app to set up timetable"
            val headroom = widgetData.getString("headroom", "") ?: ""
            val markPayload = widgetData.getString("mark_payload", "") ?: ""

            views.setTextViewText(R.id.widget_title, title)
            views.setTextViewText(R.id.widget_subtitle, subtitle)
            views.setTextViewText(R.id.widget_headroom, headroom)
            views.setViewVisibility(
                R.id.widget_headroom,
                if (headroom.isEmpty()) View.GONE else View.VISIBLE,
            )

            val openIntent = HomeWidgetLaunchIntent.getActivity(
                context,
                MainActivity::class.java,
            )
            views.setOnClickPendingIntent(R.id.widget_root, openIntent)

            if (markPayload.isNotEmpty()) {
                views.setViewVisibility(R.id.widget_actions, View.VISIBLE)
                val presentIntent = HomeWidgetBackgroundIntent.getBroadcast(
                    context,
                    Uri.parse("attendflow://mark?status=present&$markPayload"),
                )
                val absentIntent = HomeWidgetBackgroundIntent.getBroadcast(
                    context,
                    Uri.parse("attendflow://mark?status=absent&$markPayload"),
                )
                views.setOnClickPendingIntent(R.id.btn_present, presentIntent)
                views.setOnClickPendingIntent(R.id.btn_absent, absentIntent)
            } else {
                views.setViewVisibility(R.id.widget_actions, View.GONE)
            }

            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
