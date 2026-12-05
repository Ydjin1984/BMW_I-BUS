package org.acra.i;

import android.app.ActivityManager;
import android.content.Context;
import android.os.DropBoxManager;
import android.telephony.TelephonyManager;

/* JADX INFO: compiled from: SystemServices.kt */
/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final k f7903a = new k();

    /* JADX INFO: compiled from: SystemServices.kt */
    public static final class a extends Exception {
        public a(String str) {
            super(str);
        }
    }

    private k() {
    }

    public static final ActivityManager a(Context context) throws a {
        e.t.d.i.f(context, "context");
        Object objC = f7903a.c(context, "activity");
        e.t.d.i.d(objC, "null cannot be cast to non-null type android.app.ActivityManager");
        return (ActivityManager) objC;
    }

    public static final DropBoxManager b(Context context) throws a {
        e.t.d.i.f(context, "context");
        Object objC = f7903a.c(context, "dropbox");
        e.t.d.i.d(objC, "null cannot be cast to non-null type android.os.DropBoxManager");
        return (DropBoxManager) objC;
    }

    private final Object c(Context context, String str) throws a {
        Object systemService = context.getSystemService(str);
        if (systemService != null) {
            return systemService;
        }
        throw new a("Unable to load SystemService " + str);
    }

    public static final TelephonyManager d(Context context) throws a {
        e.t.d.i.f(context, "context");
        Object objC = f7903a.c(context, "phone");
        e.t.d.i.d(objC, "null cannot be cast to non-null type android.telephony.TelephonyManager");
        return (TelephonyManager) objC;
    }
}
