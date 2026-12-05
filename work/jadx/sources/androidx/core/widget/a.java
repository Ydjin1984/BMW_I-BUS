package androidx.core.widget;

import android.content.res.Resources;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import b.g.l.b0;

/* JADX INFO: compiled from: AutoScrollHelper.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f1240b = ViewConfiguration.getTapTimeout();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final View f1243e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Runnable f1244f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f1247i;
    private int j;
    private boolean n;
    boolean o;
    boolean p;
    boolean q;
    private boolean r;
    private boolean s;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final C0023a f1241c = new C0023a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Interpolator f1242d = new AccelerateInterpolator();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float[] f1245g = {0.0f, 0.0f};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float[] f1246h = {Float.MAX_VALUE, Float.MAX_VALUE};
    private float[] k = {0.0f, 0.0f};
    private float[] l = {0.0f, 0.0f};
    private float[] m = {Float.MAX_VALUE, Float.MAX_VALUE};

    /* JADX INFO: renamed from: androidx.core.widget.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AutoScrollHelper.java */
    private static class C0023a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f1248a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f1249b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private float f1250c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private float f1251d;
        private float j;
        private int k;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private long f1252e = Long.MIN_VALUE;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private long f1256i = -1;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private long f1253f = 0;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private int f1254g = 0;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private int f1255h = 0;

        C0023a() {
        }

        private float e(long j) {
            long j2 = this.f1252e;
            if (j < j2) {
                return 0.0f;
            }
            long j3 = this.f1256i;
            if (j3 < 0 || j < j3) {
                return a.e((j - j2) / this.f1248a, 0.0f, 1.0f) * 0.5f;
            }
            float f2 = this.j;
            return (1.0f - f2) + (f2 * a.e((j - j3) / this.k, 0.0f, 1.0f));
        }

        private float g(float f2) {
            return ((-4.0f) * f2 * f2) + (f2 * 4.0f);
        }

        public void a() {
            if (this.f1253f == 0) {
                throw new RuntimeException("Cannot compute scroll delta before calling start()");
            }
            long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
            float fG = g(e(jCurrentAnimationTimeMillis));
            long j = jCurrentAnimationTimeMillis - this.f1253f;
            this.f1253f = jCurrentAnimationTimeMillis;
            float f2 = j * fG;
            this.f1254g = (int) (this.f1250c * f2);
            this.f1255h = (int) (f2 * this.f1251d);
        }

        public int b() {
            return this.f1254g;
        }

        public int c() {
            return this.f1255h;
        }

        public int d() {
            float f2 = this.f1250c;
            return (int) (f2 / Math.abs(f2));
        }

        public int f() {
            float f2 = this.f1251d;
            return (int) (f2 / Math.abs(f2));
        }

        public boolean h() {
            return this.f1256i > 0 && AnimationUtils.currentAnimationTimeMillis() > this.f1256i + ((long) this.k);
        }

        public void i() {
            long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
            this.k = a.f((int) (jCurrentAnimationTimeMillis - this.f1252e), 0, this.f1249b);
            this.j = e(jCurrentAnimationTimeMillis);
            this.f1256i = jCurrentAnimationTimeMillis;
        }

        public void j(int i2) {
            this.f1249b = i2;
        }

        public void k(int i2) {
            this.f1248a = i2;
        }

        public void l(float f2, float f3) {
            this.f1250c = f2;
            this.f1251d = f3;
        }

        public void m() {
            long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
            this.f1252e = jCurrentAnimationTimeMillis;
            this.f1256i = -1L;
            this.f1253f = jCurrentAnimationTimeMillis;
            this.j = 0.5f;
            this.f1254g = 0;
            this.f1255h = 0;
        }
    }

    /* JADX INFO: compiled from: AutoScrollHelper.java */
    private class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            a aVar = a.this;
            if (aVar.q) {
                if (aVar.o) {
                    aVar.o = false;
                    aVar.f1241c.m();
                }
                C0023a c0023a = a.this.f1241c;
                if (c0023a.h() || !a.this.u()) {
                    a.this.q = false;
                    return;
                }
                a aVar2 = a.this;
                if (aVar2.p) {
                    aVar2.p = false;
                    aVar2.c();
                }
                c0023a.a();
                a.this.j(c0023a.b(), c0023a.c());
                b0.i0(a.this.f1243e, this);
            }
        }
    }

    public a(View view) {
        this.f1243e = view;
        float f2 = Resources.getSystem().getDisplayMetrics().density;
        float f3 = (int) ((1575.0f * f2) + 0.5f);
        o(f3, f3);
        float f4 = (int) ((f2 * 315.0f) + 0.5f);
        p(f4, f4);
        l(1);
        n(Float.MAX_VALUE, Float.MAX_VALUE);
        s(0.2f, 0.2f);
        t(1.0f, 1.0f);
        k(f1240b);
        r(500);
        q(500);
    }

    private float d(int i2, float f2, float f3, float f4) {
        float fH = h(this.f1245g[i2], f3, this.f1246h[i2], f2);
        if (fH == 0.0f) {
            return 0.0f;
        }
        float f5 = this.k[i2];
        float f6 = this.l[i2];
        float f7 = this.m[i2];
        float f8 = f5 * f4;
        return fH > 0.0f ? e(fH * f8, f6, f7) : -e((-fH) * f8, f6, f7);
    }

    static float e(float f2, float f3, float f4) {
        if (f2 > f4) {
            return f4;
        }
        return f2 < f3 ? f3 : f2;
    }

    static int f(int i2, int i3, int i4) {
        if (i2 > i4) {
            return i4;
        }
        return i2 < i3 ? i3 : i2;
    }

    private float g(float f2, float f3) {
        if (f3 == 0.0f) {
            return 0.0f;
        }
        int i2 = this.f1247i;
        if (i2 == 0 || i2 == 1) {
            if (f2 < f3) {
                if (f2 >= 0.0f) {
                    return 1.0f - (f2 / f3);
                }
                if (this.q && i2 == 1) {
                    return 1.0f;
                }
            }
        } else if (i2 == 2 && f2 < 0.0f) {
            return f2 / (-f3);
        }
        return 0.0f;
    }

    private float h(float f2, float f3, float f4, float f5) {
        float interpolation;
        float fE = e(f2 * f3, 0.0f, f4);
        float fG = g(f3 - f5, fE) - g(f5, fE);
        if (fG < 0.0f) {
            interpolation = -this.f1242d.getInterpolation(-fG);
        } else {
            if (fG <= 0.0f) {
                return 0.0f;
            }
            interpolation = this.f1242d.getInterpolation(fG);
        }
        return e(interpolation, -1.0f, 1.0f);
    }

    private void i() {
        if (this.o) {
            this.q = false;
        } else {
            this.f1241c.i();
        }
    }

    private void v() {
        int i2;
        if (this.f1244f == null) {
            this.f1244f = new b();
        }
        this.q = true;
        this.o = true;
        if (this.n || (i2 = this.j) <= 0) {
            this.f1244f.run();
        } else {
            b0.j0(this.f1243e, this.f1244f, i2);
        }
        this.n = true;
    }

    public abstract boolean a(int i2);

    public abstract boolean b(int i2);

    void c() {
        long jUptimeMillis = SystemClock.uptimeMillis();
        MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
        this.f1243e.onTouchEvent(motionEventObtain);
        motionEventObtain.recycle();
    }

    public abstract void j(int i2, int i3);

    public a k(int i2) {
        this.j = i2;
        return this;
    }

    public a l(int i2) {
        this.f1247i = i2;
        return this;
    }

    public a m(boolean z) {
        if (this.r && !z) {
            i();
        }
        this.r = z;
        return this;
    }

    public a n(float f2, float f3) {
        float[] fArr = this.f1246h;
        fArr[0] = f2;
        fArr[1] = f3;
        return this;
    }

    public a o(float f2, float f3) {
        float[] fArr = this.m;
        fArr[0] = f2 / 1000.0f;
        fArr[1] = f3 / 1000.0f;
        return this;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0016  */
    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        if (!this.r) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked == 1) {
                i();
            } else if (actionMasked != 2) {
                if (actionMasked == 3) {
                    i();
                }
            }
            return this.s && this.q;
        }
        this.p = true;
        this.n = false;
        this.f1241c.l(d(0, motionEvent.getX(), view.getWidth(), this.f1243e.getWidth()), d(1, motionEvent.getY(), view.getHeight(), this.f1243e.getHeight()));
        if (!this.q && u()) {
            v();
        }
        if (this.s) {
            return false;
        }
    }

    public a p(float f2, float f3) {
        float[] fArr = this.l;
        fArr[0] = f2 / 1000.0f;
        fArr[1] = f3 / 1000.0f;
        return this;
    }

    public a q(int i2) {
        this.f1241c.j(i2);
        return this;
    }

    public a r(int i2) {
        this.f1241c.k(i2);
        return this;
    }

    public a s(float f2, float f3) {
        float[] fArr = this.f1245g;
        fArr[0] = f2;
        fArr[1] = f3;
        return this;
    }

    public a t(float f2, float f3) {
        float[] fArr = this.k;
        fArr[0] = f2 / 1000.0f;
        fArr[1] = f3 / 1000.0f;
        return this;
    }

    boolean u() {
        C0023a c0023a = this.f1241c;
        int iF = c0023a.f();
        int iD = c0023a.d();
        return (iF != 0 && b(iF)) || (iD != 0 && a(iD));
    }
}
