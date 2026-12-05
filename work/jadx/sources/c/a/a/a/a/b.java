package c.a.a.a.a;

import android.animation.TimeInterpolator;

/* JADX INFO: compiled from: Easing.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c0 f3669a = new k();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c0 f3670b = new u();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c0 f3671c = new v();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final c0 f3672d = new w();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final c0 f3673e = new x();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final c0 f3674f = new y();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final c0 f3675g = new z();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final c0 f3676h = new a0();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final c0 f3677i = new b0();
    public static final c0 j = new a();
    public static final c0 k = new C0079b();
    public static final c0 l = new c();
    public static final c0 m = new d();
    public static final c0 n = new e();
    public static final c0 o = new f();
    public static final c0 p = new g();
    public static final c0 q = new h();
    public static final c0 r = new i();
    public static final c0 s = new j();
    public static final c0 t = new l();
    public static final c0 u = new m();
    public static final c0 v = new n();
    public static final c0 w = new o();
    public static final c0 x = new p();
    public static final c0 y = new q();
    public static final c0 z = new r();
    public static final c0 A = new s();
    public static final c0 B = new t();

    /* JADX INFO: compiled from: Easing.java */
    static class a implements c0 {
        a() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 * 2.0f;
            return f3 < 1.0f ? ((float) Math.pow(f3, 4.0d)) * 0.5f : (((float) Math.pow(f3 - 2.0f, 4.0d)) - 2.0f) * (-0.5f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class a0 implements c0 {
        a0() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return (float) Math.pow(f2, 4.0d);
        }
    }

    /* JADX INFO: renamed from: c.a.a.a.a.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Easing.java */
    static class C0079b implements c0 {
        C0079b() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            double d2 = f2;
            Double.isNaN(d2);
            return (-((float) Math.cos(d2 * 1.5707963267948966d))) + 1.0f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class b0 implements c0 {
        b0() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return -(((float) Math.pow(f2 - 1.0f, 4.0d)) - 1.0f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class c implements c0 {
        c() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            double d2 = f2;
            Double.isNaN(d2);
            return (float) Math.sin(d2 * 1.5707963267948966d);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    public interface c0 extends TimeInterpolator {
        @Override // android.animation.TimeInterpolator
        float getInterpolation(float f2);
    }

    /* JADX INFO: compiled from: Easing.java */
    static class d implements c0 {
        d() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            double d2 = f2;
            Double.isNaN(d2);
            return (((float) Math.cos(d2 * 3.141592653589793d)) - 1.0f) * (-0.5f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class e implements c0 {
        e() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            if (f2 == 0.0f) {
                return 0.0f;
            }
            return (float) Math.pow(2.0d, (f2 - 1.0f) * 10.0f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class f implements c0 {
        f() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            if (f2 == 1.0f) {
                return 1.0f;
            }
            return -((float) Math.pow(2.0d, (f2 + 1.0f) * (-10.0f)));
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class g implements c0 {
        g() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            if (f2 == 0.0f) {
                return 0.0f;
            }
            if (f2 == 1.0f) {
                return 1.0f;
            }
            float f3 = f2 * 2.0f;
            return (f3 < 1.0f ? (float) Math.pow(2.0d, (f3 - 1.0f) * 10.0f) : (-((float) Math.pow(2.0d, (f3 - 1.0f) * (-10.0f)))) + 2.0f) * 0.5f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class h implements c0 {
        h() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return -(((float) Math.sqrt(1.0f - (f2 * f2))) - 1.0f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class i implements c0 {
        i() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 - 1.0f;
            return (float) Math.sqrt(1.0f - (f3 * f3));
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class j implements c0 {
        j() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 * 2.0f;
            if (f3 < 1.0f) {
                return (((float) Math.sqrt(1.0f - (f3 * f3))) - 1.0f) * (-0.5f);
            }
            float f4 = f3 - 2.0f;
            return (((float) Math.sqrt(1.0f - (f4 * f4))) + 1.0f) * 0.5f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class k implements c0 {
        k() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return f2;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class l implements c0 {
        l() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            if (f2 == 0.0f) {
                return 0.0f;
            }
            if (f2 == 1.0f) {
                return 1.0f;
            }
            float f3 = f2 - 1.0f;
            return -(((float) Math.pow(2.0d, 10.0f * f3)) * ((float) Math.sin(((f3 - (0.047746483f * ((float) Math.asin(1.0d)))) * 6.2831855f) / 0.3f)));
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class m implements c0 {
        m() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            if (f2 == 0.0f) {
                return 0.0f;
            }
            if (f2 == 1.0f) {
                return 1.0f;
            }
            return (((float) Math.pow(2.0d, (-10.0f) * f2)) * ((float) Math.sin(((f2 - (0.047746483f * ((float) Math.asin(1.0d)))) * 6.2831855f) / 0.3f))) + 1.0f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class n implements c0 {
        n() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            if (f2 == 0.0f) {
                return 0.0f;
            }
            float f3 = f2 * 2.0f;
            if (f3 == 2.0f) {
                return 1.0f;
            }
            float fAsin = ((float) Math.asin(1.0d)) * 0.07161972f;
            if (f3 < 1.0f) {
                float f4 = f3 - 1.0f;
                return ((float) Math.pow(2.0d, 10.0f * f4)) * ((float) Math.sin(((f4 * 1.0f) - fAsin) * 6.2831855f * 2.2222223f)) * (-0.5f);
            }
            float f5 = f3 - 1.0f;
            return (((float) Math.pow(2.0d, (-10.0f) * f5)) * 0.5f * ((float) Math.sin(((f5 * 1.0f) - fAsin) * 6.2831855f * 2.2222223f))) + 1.0f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class o implements c0 {
        o() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return f2 * f2 * ((f2 * 2.70158f) - 1.70158f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class p implements c0 {
        p() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 - 1.0f;
            return (f3 * f3 * ((f3 * 2.70158f) + 1.70158f)) + 1.0f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class q implements c0 {
        q() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 * 2.0f;
            if (f3 < 1.0f) {
                return f3 * f3 * ((3.5949094f * f3) - 2.5949094f) * 0.5f;
            }
            float f4 = f3 - 2.0f;
            return ((f4 * f4 * ((3.5949094f * f4) + 2.5949094f)) + 2.0f) * 0.5f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class r implements c0 {
        r() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return 1.0f - b.A.getInterpolation(1.0f - f2);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class s implements c0 {
        s() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            if (f2 < 0.36363637f) {
                return 7.5625f * f2 * f2;
            }
            if (f2 < 0.72727275f) {
                float f3 = f2 - 0.54545456f;
                return (7.5625f * f3 * f3) + 0.75f;
            }
            if (f2 < 0.90909094f) {
                float f4 = f2 - 0.8181818f;
                return (7.5625f * f4 * f4) + 0.9375f;
            }
            float f5 = f2 - 0.95454544f;
            return (7.5625f * f5 * f5) + 0.984375f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class t implements c0 {
        t() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return f2 < 0.5f ? b.z.getInterpolation(f2 * 2.0f) * 0.5f : (b.A.getInterpolation((f2 * 2.0f) - 1.0f) * 0.5f) + 0.5f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class u implements c0 {
        u() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return f2 * f2;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class v implements c0 {
        v() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return (-f2) * (f2 - 2.0f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class w implements c0 {
        w() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 * 2.0f;
            if (f3 < 1.0f) {
                return 0.5f * f3 * f3;
            }
            float f4 = f3 - 1.0f;
            return ((f4 * (f4 - 2.0f)) - 1.0f) * (-0.5f);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class x implements c0 {
        x() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return (float) Math.pow(f2, 3.0d);
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class y implements c0 {
        y() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            return ((float) Math.pow(f2 - 1.0f, 3.0d)) + 1.0f;
        }
    }

    /* JADX INFO: compiled from: Easing.java */
    static class z implements c0 {
        z() {
        }

        @Override // c.a.a.a.a.b.c0, android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 * 2.0f;
            return (f3 < 1.0f ? (float) Math.pow(f3, 3.0d) : ((float) Math.pow(f3 - 2.0f, 3.0d)) + 2.0f) * 0.5f;
        }
    }
}
