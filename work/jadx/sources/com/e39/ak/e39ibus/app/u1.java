package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.preference.PreferenceManager;
import android.util.Log;

/* JADX INFO: compiled from: KeyHandler.java */
/* JADX INFO: loaded from: classes.dex */
public class u1 extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f6127a = d.a.a.a.a(3269293746191270181L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f6128b = d.a.a.a.a(3269293711831531813L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f6129c = d.a.a.a.a(3269293694651662629L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f6130d = d.a.a.a.a(3269293673176826149L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f6131e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static boolean f6132f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    y1 f6133g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    e1 f6134h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    x0 f6135i;
    Context j;
    boolean k = false;
    int l = 0;

    public u1(x0 x0Var, com.e39.ak.e39ibus.app.f3.b bVar, Context context) {
        this.f6135i = x0Var;
        this.j = context;
        bVar.c(this, d.a.a.a.a(3269295129170739493L));
        bVar.c(this, d.a.a.a.a(3269295094811001125L));
        this.f6134h = new e1(context);
        this.f6133g = new y1(context);
    }

    @Override // android.os.Handler
    public void handleMessage(Message message) {
        super.handleMessage(message);
        if (d.a.a.a.a(3269295086221066533L).equals(message.obj)) {
            Bundle data = message.getData();
            try {
                if (d.a.a.a.a(3269295051861328165L).equals(data.getString(d.a.a.a.a(3269295034681458981L)))) {
                    int i2 = data.getInt(d.a.a.a.a(3269293913694994725L));
                    Log.i(d.a.a.a.a(3269293870745321765L), d.a.a.a.a(3269293823500681509L) + data.getString(d.a.a.a.a(3269293784845975845L)) + d.a.a.a.a(3269293780551008549L) + data.getInt(d.a.a.a.a(3269293754781204773L)));
                    SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(this.j);
                    if (i2 != -1) {
                        boolean z = x0.f6234a;
                        if (!z && !f6132f) {
                            if (defaultSharedPreferences.getBoolean(this.j.getString(R.string.Key_ActivateLightsWithButtons), false)) {
                                v1.f0 = false;
                                switch (i2) {
                                    case 283:
                                        o1.x(0);
                                        break;
                                    case 284:
                                        o1.x(1);
                                        break;
                                    case 285:
                                        o1.x(2);
                                        break;
                                    case 286:
                                        o1.x(3);
                                        break;
                                    case 287:
                                        o1.x(4);
                                        break;
                                    case 288:
                                        o1.x(5);
                                        break;
                                }
                            }
                        } else if (i2 != 257) {
                            switch (i2) {
                                case 283:
                                    this.f6135i.a(1);
                                    break;
                                case 284:
                                    this.f6135i.a(2);
                                    break;
                                case 285:
                                    this.f6135i.a(3);
                                    break;
                                case 286:
                                    this.f6135i.a(4);
                                    break;
                                case 287:
                                    this.f6135i.a(5);
                                    break;
                                case 288:
                                    this.f6135i.a(6);
                                    break;
                                default:
                                    switch (i2) {
                                        case 299:
                                            this.f6135i.j();
                                            break;
                                        case 300:
                                            this.f6135i.h();
                                            break;
                                        case 301:
                                            this.f6135i.f();
                                            break;
                                        case 302:
                                            this.f6135i.e();
                                            break;
                                    }
                                    break;
                            }
                        } else if (z) {
                            f6132f = true;
                            this.f6135i.i();
                        } else {
                            f6132f = false;
                            this.f6135i.m();
                        }
                    }
                }
            } catch (Error | Exception e2) {
                e2.printStackTrace();
            }
        }
    }
}
