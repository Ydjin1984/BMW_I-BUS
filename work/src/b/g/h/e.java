package b.g.h;

import android.os.Build;
import android.os.Trace;
import android.util.Log;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: TraceCompat.java */
/* JADX INFO: loaded from: classes.dex */
@Deprecated
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static long f3037a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Method f3038b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Method f3039c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static Method f3040d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static Method f3041e;

    /* JADX INFO: compiled from: TraceCompat.java */
    static class a {
        static void a(String str) {
            Trace.beginSection(str);
        }

        static void b() {
            Trace.endSection();
        }
    }

    static {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 < 18 || i2 >= 29) {
            return;
        }
        try {
            f3037a = Trace.class.getField("TRACE_TAG_APP").getLong(null);
            Class cls = Long.TYPE;
            f3038b = Trace.class.getMethod("isTagEnabled", cls);
            Class cls2 = Integer.TYPE;
            f3039c = Trace.class.getMethod("asyncTraceBegin", cls, String.class, cls2);
            f3040d = Trace.class.getMethod("asyncTraceEnd", cls, String.class, cls2);
            f3041e = Trace.class.getMethod("traceCounter", cls, String.class, cls2);
        } catch (Exception e2) {
            Log.i("TraceCompat", "Unable to initialize via reflection.", e2);
        }
    }

    public static void a(String str) {
        if (Build.VERSION.SDK_INT >= 18) {
            a.a(str);
        }
    }

    public static void b() {
        if (Build.VERSION.SDK_INT >= 18) {
            a.b();
        }
    }
}
