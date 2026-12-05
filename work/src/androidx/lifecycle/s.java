package androidx.lifecycle;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;

/* JADX INFO: compiled from: ProcessLifecycleOwner.java */
/* JADX INFO: loaded from: classes.dex */
public class s implements k {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final s f1765b = new s();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Handler f1770g;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f1766c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f1767d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f1768e = true;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f1769f = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final l f1771h = new l(this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Runnable f1772i = new a();
    t.a j = new b();

    /* JADX INFO: compiled from: ProcessLifecycleOwner.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            s.this.i();
            s.this.j();
        }
    }

    /* JADX INFO: compiled from: ProcessLifecycleOwner.java */
    class b implements t.a {
        b() {
        }

        @Override // androidx.lifecycle.t.a
        public void a() {
            s.this.e();
        }

        @Override // androidx.lifecycle.t.a
        public void b() {
            s.this.f();
        }

        @Override // androidx.lifecycle.t.a
        public void onCreate() {
        }
    }

    /* JADX INFO: compiled from: ProcessLifecycleOwner.java */
    class c extends d {

        /* JADX INFO: compiled from: ProcessLifecycleOwner.java */
        class a extends d {
            a() {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPostResumed(Activity activity) {
                s.this.e();
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPostStarted(Activity activity) {
                s.this.f();
            }
        }

        c() {
        }

        @Override // androidx.lifecycle.d, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
            if (Build.VERSION.SDK_INT < 29) {
                t.f(activity).h(s.this.j);
            }
        }

        @Override // androidx.lifecycle.d, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
            s.this.b();
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPreCreated(Activity activity, Bundle bundle) {
            activity.registerActivityLifecycleCallbacks(new a());
        }

        @Override // androidx.lifecycle.d, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
            s.this.g();
        }
    }

    private s() {
    }

    public static k k() {
        return f1765b;
    }

    static void l(Context context) {
        f1765b.h(context);
    }

    @Override // androidx.lifecycle.k
    public g a() {
        return this.f1771h;
    }

    void b() {
        int i2 = this.f1767d - 1;
        this.f1767d = i2;
        if (i2 == 0) {
            this.f1770g.postDelayed(this.f1772i, 700L);
        }
    }

    void e() {
        int i2 = this.f1767d + 1;
        this.f1767d = i2;
        if (i2 == 1) {
            if (!this.f1768e) {
                this.f1770g.removeCallbacks(this.f1772i);
            } else {
                this.f1771h.h(g.b.ON_RESUME);
                this.f1768e = false;
            }
        }
    }

    void f() {
        int i2 = this.f1766c + 1;
        this.f1766c = i2;
        if (i2 == 1 && this.f1769f) {
            this.f1771h.h(g.b.ON_START);
            this.f1769f = false;
        }
    }

    void g() {
        this.f1766c--;
        j();
    }

    void h(Context context) {
        this.f1770g = new Handler();
        this.f1771h.h(g.b.ON_CREATE);
        ((Application) context.getApplicationContext()).registerActivityLifecycleCallbacks(new c());
    }

    void i() {
        if (this.f1767d == 0) {
            this.f1768e = true;
            this.f1771h.h(g.b.ON_PAUSE);
        }
    }

    void j() {
        if (this.f1766c == 0 && this.f1768e) {
            this.f1771h.h(g.b.ON_STOP);
            this.f1769f = true;
        }
    }
}
