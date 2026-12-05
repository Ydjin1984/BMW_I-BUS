package org.acra;

import android.app.Application;
import android.content.SharedPreferences;
import android.os.Build;
import e.t.d.i;
import e.y.o;
import java.io.IOException;
import org.acra.config.f;
import org.acra.config.g;
import org.acra.i.j;

/* JADX INFO: compiled from: ACRA.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f7686a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f7687b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f7688c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static org.acra.f.a f7689d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static ErrorReporter f7690e;

    static {
        String simpleName = a.class.getSimpleName();
        i.e(simpleName, "ACRA::class.java.simpleName");
        f7688c = simpleName;
        f7689d = new org.acra.f.b();
        f7690e = j.f7902a.a();
    }

    private a() {
    }

    private final String a() {
        try {
            String strA = new org.acra.i.i("/proc/self/cmdline").a();
            int length = strA.length() - 1;
            int i2 = 0;
            boolean z = false;
            while (i2 <= length) {
                boolean z2 = i.h(strA.charAt(!z ? i2 : length), 32) <= 0;
                if (z) {
                    if (!z2) {
                        break;
                    }
                    length--;
                } else if (z2) {
                    i2++;
                } else {
                    z = true;
                }
            }
            return strA.subSequence(i2, length + 1).toString();
        } catch (IOException unused) {
            return null;
        }
    }

    public static final ErrorReporter b() {
        return f7690e;
    }

    public static final void c(Application application, f fVar, boolean z) {
        i.f(application, "app");
        i.f(fVar, "config");
        a aVar = f7686a;
        boolean zG = g();
        if (zG && f7687b) {
            f7689d.g(f7688c, "Not initialising ACRA to listen for uncaught Exceptions as this is the SendWorker process and we only send reports, we don't capture them to avoid infinite loops");
        }
        boolean z2 = Build.VERSION.SDK_INT >= 14;
        if (!z2) {
            f7689d.f(f7688c, "ACRA 5.1.0+ requires ICS or greater. ACRA is disabled and will NOT catch crashes or send messages.");
        }
        if (aVar.h()) {
            org.acra.f.a aVar2 = f7689d;
            String str = f7688c;
            aVar2.f(str, "ACRA#init called more than once. This might have unexpected side effects. Doing this outside of tests is discouraged.");
            if (f7687b) {
                f7689d.g(str, "Removing old ACRA config...");
            }
            ErrorReporter errorReporter = f7690e;
            i.d(errorReporter, "null cannot be cast to non-null type org.acra.reporter.ErrorReporterImpl");
            ((org.acra.h.a) errorReporter).c();
            f7690e = j.f7902a.a();
        }
        SharedPreferences sharedPreferencesA = new org.acra.g.a(application, fVar).a();
        if (zG) {
            return;
        }
        boolean z3 = z2 && org.acra.g.a.f7879a.a(sharedPreferencesA);
        org.acra.f.a aVar3 = f7689d;
        String str2 = f7688c;
        String str3 = z3 ? "enabled" : "disabled";
        aVar3.b(str2, "ACRA is " + str3 + " for " + application.getPackageName() + ", initializing...");
        org.acra.h.a aVar4 = new org.acra.h.a(application, fVar, z3, z2, z);
        f7690e = aVar4;
        sharedPreferencesA.registerOnSharedPreferenceChangeListener(aVar4);
    }

    public static final void d(Application application, g gVar) {
        i.f(application, "app");
        i.f(gVar, "builder");
        f(application, gVar, false, 4, null);
    }

    public static final void e(Application application, g gVar, boolean z) {
        i.f(application, "app");
        i.f(gVar, "builder");
        try {
            c(application, gVar.c(), z);
        } catch (org.acra.config.a e2) {
            f7689d.a(f7688c, "Configuration Error - ACRA not started.", e2);
        }
    }

    public static /* synthetic */ void f(Application application, g gVar, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            gVar = new g();
        }
        if ((i2 & 4) != 0) {
            z = true;
        }
        e(application, gVar, z);
    }

    public static final boolean g() {
        String strA = f7686a.a();
        if (f7687b) {
            f7689d.g(f7688c, "ACRA processName='" + strA + "'");
        }
        return strA != null && o.c(strA, ":acra", false, 2, null);
    }

    public final boolean h() {
        return f7690e instanceof org.acra.h.a;
    }
}
