package com.e39.ak.e39ibus.app;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.BitmapFactory;

/* JADX INFO: compiled from: ConnectNotification.java */
/* JADX INFO: loaded from: classes.dex */
public class d1 extends Notification.Builder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Context f4961a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    NotificationManager f4962b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f4963c;

    public d1(Context context) {
        super(context);
        this.f4963c = 1;
        this.f4961a = context;
    }

    public void a() {
        setSmallIcon(R.drawable.logo_nobg);
        setLargeIcon(BitmapFactory.decodeResource(this.f4961a.getResources(), R.mipmap.ibus_icon));
        setContentTitle(this.f4961a.getString(R.string.app_name));
        setContentText(this.f4961a.getString(R.string.ConnectNotification));
        setContentIntent(PendingIntent.getActivity(this.f4961a, 0, new Intent(this.f4961a, (Class<?>) MainActivity.class), 134217728));
        Notification notificationBuild = build();
        notificationBuild.flags |= 34;
        NotificationManager notificationManager = (NotificationManager) this.f4961a.getSystemService("notification");
        this.f4962b = notificationManager;
        if (notificationManager != null) {
            notificationManager.notify(this.f4963c, notificationBuild);
        }
    }

    void b() {
        NotificationManager notificationManager = this.f4962b;
        if (notificationManager != null) {
            notificationManager.cancel(this.f4963c);
        }
    }
}
