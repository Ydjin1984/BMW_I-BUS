package com.e39.ak.e39ibus.app.Widget;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.preference.PreferenceManager;
import android.widget.RemoteViews;
import com.e39.ak.e39ibus.app.R;

/* JADX INFO: loaded from: classes.dex */
public class IBUSAppWidget extends AppWidgetProvider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f4771a = "WIDGET_SETTINGS";

    private void a(boolean z, Context context) {
        SharedPreferences.Editor editorEdit = PreferenceManager.getDefaultSharedPreferences(context.getApplicationContext()).edit();
        editorEdit.putBoolean("WIDGET_ACTIVE", z);
        editorEdit.apply();
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onDisabled(Context context) {
        a(false, context);
        super.onDisabled(context);
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onEnabled(Context context) {
        super.onEnabled(context);
        a(true, context);
    }

    @Override // android.appwidget.AppWidgetProvider, android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (intent.getAction().equals("android.appwidget.action.APPWIDGET_UPDATE")) {
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(context);
            appWidgetManager.notifyAppWidgetViewDataChanged(appWidgetManager.getAppWidgetIds(new ComponentName(context, (Class<?>) IBUSAppWidget.class)), R.id.gridview);
        } else if (intent.getAction().equals(f4771a)) {
            context.startActivity(new Intent(context, (Class<?>) ActivityWidget.class));
        }
        super.onReceive(context, intent);
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(Context context, AppWidgetManager appWidgetManager, int[] iArr) {
        for (int i2 = 0; i2 < iArr.length; i2++) {
            Intent intent = new Intent(context, (Class<?>) WidgetService.class);
            intent.putExtra("appWidgetId", iArr[i2]);
            intent.setData(Uri.parse(intent.toUri(1)));
            RemoteViews remoteViews = new RemoteViews(context.getPackageName(), R.layout.ibusapp_widget2);
            remoteViews.setRemoteAdapter(iArr[i2], R.id.gridview, intent);
            Intent intent2 = new Intent(context, (Class<?>) ActivityWidget.class);
            remoteViews.setPendingIntentTemplate(R.id.gridview, Build.VERSION.SDK_INT >= 31 ? PendingIntent.getActivity(context, 0, intent2, 33554432) : PendingIntent.getActivity(context, 0, intent2, 0));
            appWidgetManager.updateAppWidget(iArr[i2], remoteViews);
        }
        super.onUpdate(context, appWidgetManager, iArr);
    }
}
