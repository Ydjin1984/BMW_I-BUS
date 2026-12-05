package b.g.l;

import android.annotation.SuppressLint;
import android.graphics.Rect;
import android.os.Build;
import android.util.Log;
import android.view.View;
import android.view.WindowInsets;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Objects;

/* JADX INFO: compiled from: WindowInsetsCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j0 f3206a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final l f3207b;

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    @SuppressLint({"SoonBlockedPrivateApi"})
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static Field f3208a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static Field f3209b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static Field f3210c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static boolean f3211d;

        static {
            try {
                Field declaredField = View.class.getDeclaredField("mAttachInfo");
                f3208a = declaredField;
                declaredField.setAccessible(true);
                Class<?> cls = Class.forName("android.view.View$AttachInfo");
                Field declaredField2 = cls.getDeclaredField("mStableInsets");
                f3209b = declaredField2;
                declaredField2.setAccessible(true);
                Field declaredField3 = cls.getDeclaredField("mContentInsets");
                f3210c = declaredField3;
                declaredField3.setAccessible(true);
                f3211d = true;
            } catch (ReflectiveOperationException e2) {
                Log.w("WindowInsetsCompat", "Failed to get visible insets from AttachInfo " + e2.getMessage(), e2);
            }
        }

        public static j0 a(View view) {
            if (f3211d && view.isAttachedToWindow()) {
                try {
                    Object obj = f3208a.get(view.getRootView());
                    if (obj != null) {
                        Rect rect = (Rect) f3209b.get(obj);
                        Rect rect2 = (Rect) f3210c.get(obj);
                        if (rect != null && rect2 != null) {
                            j0 j0VarA = new b().b(b.g.e.b.c(rect)).c(b.g.e.b.c(rect2)).a();
                            j0VarA.u(j0VarA);
                            j0VarA.d(view.getRootView());
                            return j0VarA;
                        }
                    }
                } catch (IllegalAccessException e2) {
                    Log.w("WindowInsetsCompat", "Failed to get insets from AttachInfo. " + e2.getMessage(), e2);
                }
            }
            return null;
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class e extends d {
        e() {
        }

        e(j0 j0Var) {
            super(j0Var);
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final j0 f3220a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        b.g.e.b[] f3221b;

        f() {
            this(new j0((j0) null));
        }

        protected final void a() {
            b.g.e.b[] bVarArr = this.f3221b;
            if (bVarArr != null) {
                b.g.e.b bVarF = bVarArr[m.a(1)];
                b.g.e.b bVarF2 = this.f3221b[m.a(2)];
                if (bVarF2 == null) {
                    bVarF2 = this.f3220a.f(2);
                }
                if (bVarF == null) {
                    bVarF = this.f3220a.f(1);
                }
                f(b.g.e.b.a(bVarF, bVarF2));
                b.g.e.b bVar = this.f3221b[m.a(16)];
                if (bVar != null) {
                    e(bVar);
                }
                b.g.e.b bVar2 = this.f3221b[m.a(32)];
                if (bVar2 != null) {
                    c(bVar2);
                }
                b.g.e.b bVar3 = this.f3221b[m.a(64)];
                if (bVar3 != null) {
                    g(bVar3);
                }
            }
        }

        j0 b() {
            a();
            return this.f3220a;
        }

        void c(b.g.e.b bVar) {
        }

        void d(b.g.e.b bVar) {
        }

        void e(b.g.e.b bVar) {
        }

        void f(b.g.e.b bVar) {
        }

        void g(b.g.e.b bVar) {
        }

        f(j0 j0Var) {
            this.f3220a = j0Var;
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class i extends h {
        i(j0 j0Var, WindowInsets windowInsets) {
            super(j0Var, windowInsets);
        }

        @Override // b.g.l.j0.l
        j0 a() {
            return j0.x(this.f3227h.consumeDisplayCutout());
        }

        @Override // b.g.l.j0.g, b.g.l.j0.l
        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof i)) {
                return false;
            }
            i iVar = (i) obj;
            return Objects.equals(this.f3227h, iVar.f3227h) && Objects.equals(this.l, iVar.l);
        }

        @Override // b.g.l.j0.l
        b.g.l.g f() {
            return b.g.l.g.e(this.f3227h.getDisplayCutout());
        }

        @Override // b.g.l.j0.l
        public int hashCode() {
            return this.f3227h.hashCode();
        }

        i(j0 j0Var, i iVar) {
            super(j0Var, iVar);
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class k extends j {
        static final j0 q = j0.x(WindowInsets.CONSUMED);

        k(j0 j0Var, WindowInsets windowInsets) {
            super(j0Var, windowInsets);
        }

        @Override // b.g.l.j0.g, b.g.l.j0.l
        final void d(View view) {
        }

        @Override // b.g.l.j0.g, b.g.l.j0.l
        public b.g.e.b g(int i2) {
            return b.g.e.b.d(this.f3227h.getInsets(n.a(i2)));
        }

        k(j0 j0Var, k kVar) {
            super(j0Var, kVar);
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class l {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final j0 f3229a = new b().a().a().b().c();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final j0 f3230b;

        l(j0 j0Var) {
            this.f3230b = j0Var;
        }

        j0 a() {
            return this.f3230b;
        }

        j0 b() {
            return this.f3230b;
        }

        j0 c() {
            return this.f3230b;
        }

        void d(View view) {
        }

        void e(j0 j0Var) {
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof l)) {
                return false;
            }
            l lVar = (l) obj;
            return o() == lVar.o() && n() == lVar.n() && b.g.k.c.a(k(), lVar.k()) && b.g.k.c.a(i(), lVar.i()) && b.g.k.c.a(f(), lVar.f());
        }

        b.g.l.g f() {
            return null;
        }

        b.g.e.b g(int i2) {
            return b.g.e.b.f3005a;
        }

        b.g.e.b h() {
            return k();
        }

        public int hashCode() {
            return b.g.k.c.b(Boolean.valueOf(o()), Boolean.valueOf(n()), k(), i(), f());
        }

        b.g.e.b i() {
            return b.g.e.b.f3005a;
        }

        b.g.e.b j() {
            return k();
        }

        b.g.e.b k() {
            return b.g.e.b.f3005a;
        }

        b.g.e.b l() {
            return k();
        }

        j0 m(int i2, int i3, int i4, int i5) {
            return f3229a;
        }

        boolean n() {
            return false;
        }

        boolean o() {
            return false;
        }

        public void p(b.g.e.b[] bVarArr) {
        }

        void q(b.g.e.b bVar) {
        }

        void r(j0 j0Var) {
        }

        public void s(b.g.e.b bVar) {
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    public static final class m {
        static int a(int i2) {
            if (i2 == 1) {
                return 0;
            }
            if (i2 == 2) {
                return 1;
            }
            if (i2 == 4) {
                return 2;
            }
            if (i2 == 8) {
                return 3;
            }
            if (i2 == 16) {
                return 4;
            }
            if (i2 == 32) {
                return 5;
            }
            if (i2 == 64) {
                return 6;
            }
            if (i2 == 128) {
                return 7;
            }
            if (i2 == 256) {
                return 8;
            }
            throw new IllegalArgumentException("type needs to be >= FIRST and <= LAST, type=" + i2);
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static final class n {
        static int a(int i2) {
            int iStatusBars;
            int i3 = 0;
            for (int i4 = 1; i4 <= 256; i4 <<= 1) {
                if ((i2 & i4) != 0) {
                    if (i4 == 1) {
                        iStatusBars = WindowInsets.Type.statusBars();
                    } else if (i4 == 2) {
                        iStatusBars = WindowInsets.Type.navigationBars();
                    } else if (i4 == 4) {
                        iStatusBars = WindowInsets.Type.captionBar();
                    } else if (i4 == 8) {
                        iStatusBars = WindowInsets.Type.ime();
                    } else if (i4 == 16) {
                        iStatusBars = WindowInsets.Type.systemGestures();
                    } else if (i4 == 32) {
                        iStatusBars = WindowInsets.Type.mandatorySystemGestures();
                    } else if (i4 == 64) {
                        iStatusBars = WindowInsets.Type.tappableElement();
                    } else if (i4 == 128) {
                        iStatusBars = WindowInsets.Type.displayCutout();
                    }
                    i3 |= iStatusBars;
                }
            }
            return i3;
        }
    }

    static {
        if (Build.VERSION.SDK_INT >= 30) {
            f3206a = k.q;
        } else {
            f3206a = l.f3229a;
        }
    }

    private j0(WindowInsets windowInsets) {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 30) {
            this.f3207b = new k(this, windowInsets);
            return;
        }
        if (i2 >= 29) {
            this.f3207b = new j(this, windowInsets);
            return;
        }
        if (i2 >= 28) {
            this.f3207b = new i(this, windowInsets);
            return;
        }
        if (i2 >= 21) {
            this.f3207b = new h(this, windowInsets);
        } else if (i2 >= 20) {
            this.f3207b = new g(this, windowInsets);
        } else {
            this.f3207b = new l(this);
        }
    }

    static b.g.e.b p(b.g.e.b bVar, int i2, int i3, int i4, int i5) {
        int iMax = Math.max(0, bVar.f3006b - i2);
        int iMax2 = Math.max(0, bVar.f3007c - i3);
        int iMax3 = Math.max(0, bVar.f3008d - i4);
        int iMax4 = Math.max(0, bVar.f3009e - i5);
        return (iMax == i2 && iMax2 == i3 && iMax3 == i4 && iMax4 == i5) ? bVar : b.g.e.b.b(iMax, iMax2, iMax3, iMax4);
    }

    public static j0 x(WindowInsets windowInsets) {
        return y(windowInsets, null);
    }

    public static j0 y(WindowInsets windowInsets, View view) {
        j0 j0Var = new j0((WindowInsets) b.g.k.h.f(windowInsets));
        if (view != null && b0.T(view)) {
            j0Var.u(b0.K(view));
            j0Var.d(view.getRootView());
        }
        return j0Var;
    }

    @Deprecated
    public j0 a() {
        return this.f3207b.a();
    }

    @Deprecated
    public j0 b() {
        return this.f3207b.b();
    }

    @Deprecated
    public j0 c() {
        return this.f3207b.c();
    }

    void d(View view) {
        this.f3207b.d(view);
    }

    public b.g.l.g e() {
        return this.f3207b.f();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof j0) {
            return b.g.k.c.a(this.f3207b, ((j0) obj).f3207b);
        }
        return false;
    }

    public b.g.e.b f(int i2) {
        return this.f3207b.g(i2);
    }

    @Deprecated
    public b.g.e.b g() {
        return this.f3207b.h();
    }

    @Deprecated
    public b.g.e.b h() {
        return this.f3207b.i();
    }

    public int hashCode() {
        l lVar = this.f3207b;
        if (lVar == null) {
            return 0;
        }
        return lVar.hashCode();
    }

    @Deprecated
    public b.g.e.b i() {
        return this.f3207b.j();
    }

    @Deprecated
    public int j() {
        return this.f3207b.k().f3009e;
    }

    @Deprecated
    public int k() {
        return this.f3207b.k().f3006b;
    }

    @Deprecated
    public int l() {
        return this.f3207b.k().f3008d;
    }

    @Deprecated
    public int m() {
        return this.f3207b.k().f3007c;
    }

    @Deprecated
    public boolean n() {
        return !this.f3207b.k().equals(b.g.e.b.f3005a);
    }

    public j0 o(int i2, int i3, int i4, int i5) {
        return this.f3207b.m(i2, i3, i4, i5);
    }

    public boolean q() {
        return this.f3207b.n();
    }

    @Deprecated
    public j0 r(int i2, int i3, int i4, int i5) {
        return new b(this).c(b.g.e.b.b(i2, i3, i4, i5)).a();
    }

    void s(b.g.e.b[] bVarArr) {
        this.f3207b.p(bVarArr);
    }

    void t(b.g.e.b bVar) {
        this.f3207b.q(bVar);
    }

    void u(j0 j0Var) {
        this.f3207b.r(j0Var);
    }

    void v(b.g.e.b bVar) {
        this.f3207b.s(bVar);
    }

    public WindowInsets w() {
        l lVar = this.f3207b;
        if (lVar instanceof g) {
            return ((g) lVar).f3227h;
        }
        return null;
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class c extends f {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static Field f3213c = null;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static boolean f3214d = false;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private static Constructor<WindowInsets> f3215e = null;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private static boolean f3216f = false;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private WindowInsets f3217g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private b.g.e.b f3218h;

        c() {
            this.f3217g = h();
        }

        private static WindowInsets h() {
            if (!f3214d) {
                try {
                    f3213c = WindowInsets.class.getDeclaredField("CONSUMED");
                } catch (ReflectiveOperationException e2) {
                    Log.i("WindowInsetsCompat", "Could not retrieve WindowInsets.CONSUMED field", e2);
                }
                f3214d = true;
            }
            Field field = f3213c;
            if (field != null) {
                try {
                    WindowInsets windowInsets = (WindowInsets) field.get(null);
                    if (windowInsets != null) {
                        return new WindowInsets(windowInsets);
                    }
                } catch (ReflectiveOperationException e3) {
                    Log.i("WindowInsetsCompat", "Could not get value from WindowInsets.CONSUMED field", e3);
                }
            }
            if (!f3216f) {
                try {
                    f3215e = WindowInsets.class.getConstructor(Rect.class);
                } catch (ReflectiveOperationException e4) {
                    Log.i("WindowInsetsCompat", "Could not retrieve WindowInsets(Rect) constructor", e4);
                }
                f3216f = true;
            }
            Constructor<WindowInsets> constructor = f3215e;
            if (constructor != null) {
                try {
                    return constructor.newInstance(new Rect());
                } catch (ReflectiveOperationException e5) {
                    Log.i("WindowInsetsCompat", "Could not invoke WindowInsets(Rect) constructor", e5);
                }
            }
            return null;
        }

        @Override // b.g.l.j0.f
        j0 b() {
            a();
            j0 j0VarX = j0.x(this.f3217g);
            j0VarX.s(this.f3221b);
            j0VarX.v(this.f3218h);
            return j0VarX;
        }

        @Override // b.g.l.j0.f
        void d(b.g.e.b bVar) {
            this.f3218h = bVar;
        }

        @Override // b.g.l.j0.f
        void f(b.g.e.b bVar) {
            WindowInsets windowInsets = this.f3217g;
            if (windowInsets != null) {
                this.f3217g = windowInsets.replaceSystemWindowInsets(bVar.f3006b, bVar.f3007c, bVar.f3008d, bVar.f3009e);
            }
        }

        c(j0 j0Var) {
            super(j0Var);
            this.f3217g = j0Var.w();
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class d extends f {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final WindowInsets.Builder f3219c;

        d() {
            this.f3219c = new WindowInsets.Builder();
        }

        @Override // b.g.l.j0.f
        j0 b() {
            a();
            j0 j0VarX = j0.x(this.f3219c.build());
            j0VarX.s(this.f3221b);
            return j0VarX;
        }

        @Override // b.g.l.j0.f
        void c(b.g.e.b bVar) {
            this.f3219c.setMandatorySystemGestureInsets(bVar.e());
        }

        @Override // b.g.l.j0.f
        void d(b.g.e.b bVar) {
            this.f3219c.setStableInsets(bVar.e());
        }

        @Override // b.g.l.j0.f
        void e(b.g.e.b bVar) {
            this.f3219c.setSystemGestureInsets(bVar.e());
        }

        @Override // b.g.l.j0.f
        void f(b.g.e.b bVar) {
            this.f3219c.setSystemWindowInsets(bVar.e());
        }

        @Override // b.g.l.j0.f
        void g(b.g.e.b bVar) {
            this.f3219c.setTappableElementInsets(bVar.e());
        }

        d(j0 j0Var) {
            WindowInsets.Builder builder;
            super(j0Var);
            WindowInsets windowInsetsW = j0Var.w();
            if (windowInsetsW != null) {
                builder = new WindowInsets.Builder(windowInsetsW);
            } else {
                builder = new WindowInsets.Builder();
            }
            this.f3219c = builder;
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class h extends g {
        private b.g.e.b m;

        h(j0 j0Var, WindowInsets windowInsets) {
            super(j0Var, windowInsets);
            this.m = null;
        }

        @Override // b.g.l.j0.l
        j0 b() {
            return j0.x(this.f3227h.consumeStableInsets());
        }

        @Override // b.g.l.j0.l
        j0 c() {
            return j0.x(this.f3227h.consumeSystemWindowInsets());
        }

        @Override // b.g.l.j0.l
        final b.g.e.b i() {
            if (this.m == null) {
                this.m = b.g.e.b.b(this.f3227h.getStableInsetLeft(), this.f3227h.getStableInsetTop(), this.f3227h.getStableInsetRight(), this.f3227h.getStableInsetBottom());
            }
            return this.m;
        }

        @Override // b.g.l.j0.l
        boolean n() {
            return this.f3227h.isConsumed();
        }

        @Override // b.g.l.j0.l
        public void s(b.g.e.b bVar) {
            this.m = bVar;
        }

        h(j0 j0Var, h hVar) {
            super(j0Var, hVar);
            this.m = null;
            this.m = hVar.m;
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class g extends l {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static boolean f3222c = false;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static Method f3223d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private static Class<?> f3224e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private static Field f3225f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private static Field f3226g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final WindowInsets f3227h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private b.g.e.b[] f3228i;
        private b.g.e.b j;
        private j0 k;
        b.g.e.b l;

        g(j0 j0Var, WindowInsets windowInsets) {
            super(j0Var);
            this.j = null;
            this.f3227h = windowInsets;
        }

        @SuppressLint({"WrongConstant"})
        private b.g.e.b t(int i2, boolean z) {
            b.g.e.b bVarA = b.g.e.b.f3005a;
            for (int i3 = 1; i3 <= 256; i3 <<= 1) {
                if ((i2 & i3) != 0) {
                    bVarA = b.g.e.b.a(bVarA, u(i3, z));
                }
            }
            return bVarA;
        }

        private b.g.e.b v() {
            j0 j0Var = this.k;
            return j0Var != null ? j0Var.h() : b.g.e.b.f3005a;
        }

        private b.g.e.b w(View view) {
            if (Build.VERSION.SDK_INT >= 30) {
                throw new UnsupportedOperationException("getVisibleInsets() should not be called on API >= 30. Use WindowInsets.isVisible() instead.");
            }
            if (!f3222c) {
                x();
            }
            Method method = f3223d;
            if (method != null && f3224e != null && f3225f != null) {
                try {
                    Object objInvoke = method.invoke(view, new Object[0]);
                    if (objInvoke == null) {
                        Log.w("WindowInsetsCompat", "Failed to get visible insets. getViewRootImpl() returned null from the provided view. This means that the view is either not attached or the method has been overridden", new NullPointerException());
                        return null;
                    }
                    Rect rect = (Rect) f3225f.get(f3226g.get(objInvoke));
                    if (rect != null) {
                        return b.g.e.b.c(rect);
                    }
                    return null;
                } catch (ReflectiveOperationException e2) {
                    Log.e("WindowInsetsCompat", "Failed to get visible insets. (Reflection error). " + e2.getMessage(), e2);
                }
            }
            return null;
        }

        @SuppressLint({"PrivateApi"})
        private static void x() {
            try {
                f3223d = View.class.getDeclaredMethod("getViewRootImpl", new Class[0]);
                Class<?> cls = Class.forName("android.view.View$AttachInfo");
                f3224e = cls;
                f3225f = cls.getDeclaredField("mVisibleInsets");
                f3226g = Class.forName("android.view.ViewRootImpl").getDeclaredField("mAttachInfo");
                f3225f.setAccessible(true);
                f3226g.setAccessible(true);
            } catch (ReflectiveOperationException e2) {
                Log.e("WindowInsetsCompat", "Failed to get visible insets. (Reflection error). " + e2.getMessage(), e2);
            }
            f3222c = true;
        }

        @Override // b.g.l.j0.l
        void d(View view) {
            b.g.e.b bVarW = w(view);
            if (bVarW == null) {
                bVarW = b.g.e.b.f3005a;
            }
            q(bVarW);
        }

        @Override // b.g.l.j0.l
        void e(j0 j0Var) {
            j0Var.u(this.k);
            j0Var.t(this.l);
        }

        @Override // b.g.l.j0.l
        public boolean equals(Object obj) {
            if (super.equals(obj)) {
                return Objects.equals(this.l, ((g) obj).l);
            }
            return false;
        }

        @Override // b.g.l.j0.l
        public b.g.e.b g(int i2) {
            return t(i2, false);
        }

        @Override // b.g.l.j0.l
        final b.g.e.b k() {
            if (this.j == null) {
                this.j = b.g.e.b.b(this.f3227h.getSystemWindowInsetLeft(), this.f3227h.getSystemWindowInsetTop(), this.f3227h.getSystemWindowInsetRight(), this.f3227h.getSystemWindowInsetBottom());
            }
            return this.j;
        }

        @Override // b.g.l.j0.l
        j0 m(int i2, int i3, int i4, int i5) {
            b bVar = new b(j0.x(this.f3227h));
            bVar.c(j0.p(k(), i2, i3, i4, i5));
            bVar.b(j0.p(i(), i2, i3, i4, i5));
            return bVar.a();
        }

        @Override // b.g.l.j0.l
        boolean o() {
            return this.f3227h.isRound();
        }

        @Override // b.g.l.j0.l
        public void p(b.g.e.b[] bVarArr) {
            this.f3228i = bVarArr;
        }

        @Override // b.g.l.j0.l
        void q(b.g.e.b bVar) {
            this.l = bVar;
        }

        @Override // b.g.l.j0.l
        void r(j0 j0Var) {
            this.k = j0Var;
        }

        protected b.g.e.b u(int i2, boolean z) {
            b.g.e.b bVarH;
            int i3;
            if (i2 == 1) {
                return z ? b.g.e.b.b(0, Math.max(v().f3007c, k().f3007c), 0, 0) : b.g.e.b.b(0, k().f3007c, 0, 0);
            }
            if (i2 == 2) {
                if (z) {
                    b.g.e.b bVarV = v();
                    b.g.e.b bVarI = i();
                    return b.g.e.b.b(Math.max(bVarV.f3006b, bVarI.f3006b), 0, Math.max(bVarV.f3008d, bVarI.f3008d), Math.max(bVarV.f3009e, bVarI.f3009e));
                }
                b.g.e.b bVarK = k();
                j0 j0Var = this.k;
                bVarH = j0Var != null ? j0Var.h() : null;
                int iMin = bVarK.f3009e;
                if (bVarH != null) {
                    iMin = Math.min(iMin, bVarH.f3009e);
                }
                return b.g.e.b.b(bVarK.f3006b, 0, bVarK.f3008d, iMin);
            }
            if (i2 != 8) {
                if (i2 == 16) {
                    return j();
                }
                if (i2 == 32) {
                    return h();
                }
                if (i2 == 64) {
                    return l();
                }
                if (i2 != 128) {
                    return b.g.e.b.f3005a;
                }
                j0 j0Var2 = this.k;
                b.g.l.g gVarE = j0Var2 != null ? j0Var2.e() : f();
                return gVarE != null ? b.g.e.b.b(gVarE.b(), gVarE.d(), gVarE.c(), gVarE.a()) : b.g.e.b.f3005a;
            }
            b.g.e.b[] bVarArr = this.f3228i;
            bVarH = bVarArr != null ? bVarArr[m.a(8)] : null;
            if (bVarH != null) {
                return bVarH;
            }
            b.g.e.b bVarK2 = k();
            b.g.e.b bVarV2 = v();
            int i4 = bVarK2.f3009e;
            if (i4 > bVarV2.f3009e) {
                return b.g.e.b.b(0, 0, 0, i4);
            }
            b.g.e.b bVar = this.l;
            return (bVar == null || bVar.equals(b.g.e.b.f3005a) || (i3 = this.l.f3009e) <= bVarV2.f3009e) ? b.g.e.b.f3005a : b.g.e.b.b(0, 0, 0, i3);
        }

        g(j0 j0Var, g gVar) {
            this(j0Var, new WindowInsets(gVar.f3227h));
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    private static class j extends i {
        private b.g.e.b n;
        private b.g.e.b o;
        private b.g.e.b p;

        j(j0 j0Var, WindowInsets windowInsets) {
            super(j0Var, windowInsets);
            this.n = null;
            this.o = null;
            this.p = null;
        }

        @Override // b.g.l.j0.l
        b.g.e.b h() {
            if (this.o == null) {
                this.o = b.g.e.b.d(this.f3227h.getMandatorySystemGestureInsets());
            }
            return this.o;
        }

        @Override // b.g.l.j0.l
        b.g.e.b j() {
            if (this.n == null) {
                this.n = b.g.e.b.d(this.f3227h.getSystemGestureInsets());
            }
            return this.n;
        }

        @Override // b.g.l.j0.l
        b.g.e.b l() {
            if (this.p == null) {
                this.p = b.g.e.b.d(this.f3227h.getTappableElementInsets());
            }
            return this.p;
        }

        @Override // b.g.l.j0.g, b.g.l.j0.l
        j0 m(int i2, int i3, int i4, int i5) {
            return j0.x(this.f3227h.inset(i2, i3, i4, i5));
        }

        @Override // b.g.l.j0.h, b.g.l.j0.l
        public void s(b.g.e.b bVar) {
        }

        j(j0 j0Var, j jVar) {
            super(j0Var, jVar);
            this.n = null;
            this.o = null;
            this.p = null;
        }
    }

    /* JADX INFO: compiled from: WindowInsetsCompat.java */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final f f3212a;

        public b() {
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 30) {
                this.f3212a = new e();
                return;
            }
            if (i2 >= 29) {
                this.f3212a = new d();
            } else if (i2 >= 20) {
                this.f3212a = new c();
            } else {
                this.f3212a = new f();
            }
        }

        public j0 a() {
            return this.f3212a.b();
        }

        @Deprecated
        public b b(b.g.e.b bVar) {
            this.f3212a.d(bVar);
            return this;
        }

        @Deprecated
        public b c(b.g.e.b bVar) {
            this.f3212a.f(bVar);
            return this;
        }

        public b(j0 j0Var) {
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 30) {
                this.f3212a = new e(j0Var);
                return;
            }
            if (i2 >= 29) {
                this.f3212a = new d(j0Var);
            } else if (i2 >= 20) {
                this.f3212a = new c(j0Var);
            } else {
                this.f3212a = new f(j0Var);
            }
        }
    }

    public j0(j0 j0Var) {
        if (j0Var != null) {
            l lVar = j0Var.f3207b;
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 30 && (lVar instanceof k)) {
                this.f3207b = new k(this, (k) lVar);
            } else if (i2 >= 29 && (lVar instanceof j)) {
                this.f3207b = new j(this, (j) lVar);
            } else if (i2 >= 28 && (lVar instanceof i)) {
                this.f3207b = new i(this, (i) lVar);
            } else if (i2 >= 21 && (lVar instanceof h)) {
                this.f3207b = new h(this, (h) lVar);
            } else if (i2 >= 20 && (lVar instanceof g)) {
                this.f3207b = new g(this, (g) lVar);
            } else {
                this.f3207b = new l(this);
            }
            lVar.e(this);
            return;
        }
        this.f3207b = new l(this);
    }
}
