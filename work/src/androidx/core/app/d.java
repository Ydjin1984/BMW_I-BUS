package androidx.core.app;

import android.app.Activity;
import android.app.Application;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/* JADX INFO: compiled from: ActivityRecreator.java */
/* JADX INFO: loaded from: classes.dex */
final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected static final Class<?> f1074a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected static final Field f1075b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected static final Field f1076c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected static final Method f1077d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected static final Method f1078e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected static final Method f1079f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final Handler f1080g = new Handler(Looper.getMainLooper());

    /* JADX INFO: compiled from: ActivityRecreator.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ C0019d f1081b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Object f1082c;

        a(C0019d c0019d, Object obj) {
            this.f1081b = c0019d;
            this.f1082c = obj;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1081b.f1087a = this.f1082c;
        }
    }

    /* JADX INFO: compiled from: ActivityRecreator.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Application f1083b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ C0019d f1084c;

        b(Application application, C0019d c0019d) {
            this.f1083b = application;
            this.f1084c = c0019d;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1083b.unregisterActivityLifecycleCallbacks(this.f1084c);
        }
    }

    /* JADX INFO: compiled from: ActivityRecreator.java */
    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Object f1085b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Object f1086c;

        c(Object obj, Object obj2) {
            this.f1085b = obj;
            this.f1086c = obj2;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                Method method = d.f1077d;
                if (method != null) {
                    method.invoke(this.f1085b, this.f1086c, Boolean.FALSE, "AppCompat recreation");
                } else {
                    d.f1078e.invoke(this.f1085b, this.f1086c, Boolean.FALSE);
                }
            } catch (RuntimeException e2) {
                if (e2.getClass() == RuntimeException.class && e2.getMessage() != null && e2.getMessage().startsWith("Unable to stop")) {
                    throw e2;
                }
            } catch (Throwable th) {
                Log.e("ActivityRecreator", "Exception while invoking performStopActivity", th);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.core.app.d$d, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ActivityRecreator.java */
    private static final class C0019d implements Application.ActivityLifecycleCallbacks {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        Object f1087a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Activity f1088b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f1089c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private boolean f1090d = false;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private boolean f1091e = false;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private boolean f1092f = false;

        C0019d(Activity activity) {
            this.f1088b = activity;
            this.f1089c = activity.hashCode();
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
            if (this.f1088b == activity) {
                this.f1088b = null;
                this.f1091e = true;
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
            if (!this.f1091e || this.f1092f || this.f1090d || !d.h(this.f1087a, this.f1089c, activity)) {
                return;
            }
            this.f1092f = true;
            this.f1087a = null;
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
            if (this.f1088b == activity) {
                this.f1090d = true;
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
        }
    }

    static {
        Class<?> clsA = a();
        f1074a = clsA;
        f1075b = b();
        f1076c = f();
        f1077d = d(clsA);
        f1078e = c(clsA);
        f1079f = e(clsA);
    }

    private static Class<?> a() {
        try {
            return Class.forName("android.app.ActivityThread");
        } catch (Throwable unused) {
            return null;
        }
    }

    private static Field b() {
        try {
            Field declaredField = Activity.class.getDeclaredField("mMainThread");
            declaredField.setAccessible(true);
            return declaredField;
        } catch (Throwable unused) {
            return null;
        }
    }

    private static Method c(Class<?> cls) {
        if (cls == null) {
            return null;
        }
        try {
            Method declaredMethod = cls.getDeclaredMethod("performStopActivity", IBinder.class, Boolean.TYPE);
            declaredMethod.setAccessible(true);
            return declaredMethod;
        } catch (Throwable unused) {
            return null;
        }
    }

    private static Method d(Class<?> cls) {
        if (cls == null) {
            return null;
        }
        try {
            Method declaredMethod = cls.getDeclaredMethod("performStopActivity", IBinder.class, Boolean.TYPE, String.class);
            declaredMethod.setAccessible(true);
            return declaredMethod;
        } catch (Throwable unused) {
            return null;
        }
    }

    private static Method e(Class<?> cls) {
        if (g() && cls != null) {
            try {
                Class<?> cls2 = Boolean.TYPE;
                Method declaredMethod = cls.getDeclaredMethod("requestRelaunchActivity", IBinder.class, List.class, List.class, Integer.TYPE, cls2, Configuration.class, Configuration.class, cls2, cls2);
                declaredMethod.setAccessible(true);
                return declaredMethod;
            } catch (Throwable unused) {
            }
        }
        return null;
    }

    private static Field f() {
        try {
            Field declaredField = Activity.class.getDeclaredField("mToken");
            declaredField.setAccessible(true);
            return declaredField;
        } catch (Throwable unused) {
            return null;
        }
    }

    private static boolean g() {
        int i2 = Build.VERSION.SDK_INT;
        return i2 == 26 || i2 == 27;
    }

    protected static boolean h(Object obj, int i2, Activity activity) {
        try {
            Object obj2 = f1076c.get(activity);
            if (obj2 == obj && activity.hashCode() == i2) {
                f1080g.postAtFrontOfQueue(new c(f1075b.get(activity), obj2));
                return true;
            }
            return false;
        } catch (Throwable th) {
            Log.e("ActivityRecreator", "Exception while fetching field values", th);
            return false;
        }
    }

    static boolean i(Activity activity) {
        Object obj;
        if (Build.VERSION.SDK_INT >= 28) {
            activity.recreate();
            return true;
        }
        if (g() && f1079f == null) {
            return false;
        }
        if (f1078e == null && f1077d == null) {
            return false;
        }
        try {
            Object obj2 = f1076c.get(activity);
            if (obj2 == null || (obj = f1075b.get(activity)) == null) {
                return false;
            }
            Application application = activity.getApplication();
            C0019d c0019d = new C0019d(activity);
            application.registerActivityLifecycleCallbacks(c0019d);
            f1080g.post(new a(c0019d, obj2));
            try {
                if (g()) {
                    Method method = f1079f;
                    Boolean bool = Boolean.FALSE;
                    method.invoke(obj, obj2, null, null, 0, bool, null, null, bool, bool);
                } else {
                    activity.recreate();
                }
                return true;
            } finally {
                f1080g.post(new b(application, c0019d));
            }
        } catch (Throwable unused) {
            return false;
        }
    }
}
