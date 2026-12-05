package androidx.recyclerview.widget;

import android.R;
import android.animation.LayoutTransition;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.database.Observable;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.Display;
import android.view.FocusFinder;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.Interpolator;
import android.widget.EdgeEffect;
import android.widget.OverScroller;
import java.lang.ref.WeakReference;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RecyclerView extends ViewGroup implements b.g.l.p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f2076b = {R.attr.nestedScrollingEnabled};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final boolean f2077c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static final boolean f2078d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    static final boolean f2079e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    static final boolean f2080f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final boolean f2081g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final boolean f2082h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final Class<?>[] f2083i;
    static final Interpolator j;
    private s A;
    private final int[] A0;
    boolean B;
    private b.g.l.q B0;
    boolean C;
    private final int[] C0;
    boolean D;
    private final int[] D0;
    boolean E;
    final int[] E0;
    private int F;
    final List<d0> F0;
    boolean G;
    private Runnable G0;
    boolean H;
    private final androidx.recyclerview.widget.u.b H0;
    private boolean I;
    private int J;
    boolean K;
    private final AccessibilityManager L;
    private List<q> M;
    boolean N;
    boolean O;
    private int P;
    private int Q;
    private k R;
    private EdgeEffect S;
    private EdgeEffect T;
    private EdgeEffect U;
    private EdgeEffect V;
    l W;
    private int a0;
    private int b0;
    private VelocityTracker c0;
    private int d0;
    private int e0;
    private int f0;
    private int g0;
    private int h0;
    private r i0;
    private final int j0;
    private final x k;
    private final int k0;
    final v l;
    private float l0;
    private y m;
    private float m0;
    androidx.recyclerview.widget.a n;
    private boolean n0;
    androidx.recyclerview.widget.d o;
    final c0 o0;
    final androidx.recyclerview.widget.u p;
    androidx.recyclerview.widget.i p0;
    boolean q;
    androidx.recyclerview.widget.i.b q0;
    final Runnable r;
    final a0 r0;
    final Rect s;
    private t s0;
    private final Rect t;
    private List<t> t0;
    final RectF u;
    boolean u0;
    g v;
    boolean v0;
    o w;
    private l.b w0;
    w x;
    boolean x0;
    final ArrayList<n> y;
    androidx.recyclerview.widget.p y0;
    private final ArrayList<s> z;
    private j z0;

    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            RecyclerView recyclerView = RecyclerView.this;
            if (!recyclerView.E || recyclerView.isLayoutRequested()) {
                return;
            }
            RecyclerView recyclerView2 = RecyclerView.this;
            if (!recyclerView2.B) {
                recyclerView2.requestLayout();
            } else if (recyclerView2.H) {
                recyclerView2.G = true;
            } else {
                recyclerView2.u();
            }
        }
    }

    public static class a0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private SparseArray<Object> f2086b;
        int m;
        long n;
        int o;
        int p;
        int q;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2085a = -1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2087c = 0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2088d = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f2089e = 1;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f2090f = 0;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        boolean f2091g = false;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        boolean f2092h = false;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        boolean f2093i = false;
        boolean j = false;
        boolean k = false;
        boolean l = false;

        void a(int i2) {
            if ((this.f2089e & i2) != 0) {
                return;
            }
            throw new IllegalStateException("Layout state should be one of " + Integer.toBinaryString(i2) + " but it is " + Integer.toBinaryString(this.f2089e));
        }

        public int b() {
            return this.f2092h ? this.f2087c - this.f2088d : this.f2090f;
        }

        public int c() {
            return this.f2085a;
        }

        public boolean d() {
            return this.f2085a != -1;
        }

        public boolean e() {
            return this.f2092h;
        }

        void f(g gVar) {
            this.f2089e = 1;
            this.f2090f = gVar.g();
            this.f2092h = false;
            this.f2093i = false;
            this.j = false;
        }

        public boolean g() {
            return this.l;
        }

        public String toString() {
            return "State{mTargetPosition=" + this.f2085a + ", mData=" + this.f2086b + ", mItemCount=" + this.f2090f + ", mIsMeasuring=" + this.j + ", mPreviousLayoutItemCount=" + this.f2087c + ", mDeletedInvisibleItemCountSincePreviousLayout=" + this.f2088d + ", mStructureChanged=" + this.f2091g + ", mInPreLayout=" + this.f2092h + ", mRunSimpleAnimations=" + this.k + ", mRunPredictiveAnimations=" + this.l + '}';
        }
    }

    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            l lVar = RecyclerView.this.W;
            if (lVar != null) {
                lVar.u();
            }
            RecyclerView.this.x0 = false;
        }
    }

    public static abstract class b0 {
    }

    static class c implements Interpolator {
        c() {
        }

        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f2) {
            float f3 = f2 - 1.0f;
            return (f3 * f3 * f3 * f3 * f3) + 1.0f;
        }
    }

    class c0 implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f2095b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f2096c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        OverScroller f2097d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        Interpolator f2098e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private boolean f2099f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private boolean f2100g;

        c0() {
            Interpolator interpolator = RecyclerView.j;
            this.f2098e = interpolator;
            this.f2099f = false;
            this.f2100g = false;
            this.f2097d = new OverScroller(RecyclerView.this.getContext(), interpolator);
        }

        private int a(int i2, int i3, int i4, int i5) {
            int iRound;
            int iAbs = Math.abs(i2);
            int iAbs2 = Math.abs(i3);
            boolean z = iAbs > iAbs2;
            int iSqrt = (int) Math.sqrt((i4 * i4) + (i5 * i5));
            int iSqrt2 = (int) Math.sqrt((i2 * i2) + (i3 * i3));
            RecyclerView recyclerView = RecyclerView.this;
            int width = z ? recyclerView.getWidth() : recyclerView.getHeight();
            int i6 = width / 2;
            float f2 = width;
            float f3 = i6;
            float fB = f3 + (b(Math.min(1.0f, (iSqrt2 * 1.0f) / f2)) * f3);
            if (iSqrt > 0) {
                iRound = Math.round(Math.abs(fB / iSqrt) * 1000.0f) * 4;
            } else {
                if (!z) {
                    iAbs = iAbs2;
                }
                iRound = (int) (((iAbs / f2) + 1.0f) * 300.0f);
            }
            return Math.min(iRound, 2000);
        }

        private float b(float f2) {
            return (float) Math.sin((f2 - 0.5f) * 0.47123894f);
        }

        private void d() {
            RecyclerView.this.removeCallbacks(this);
            b.g.l.b0.i0(RecyclerView.this, this);
        }

        public void c(int i2, int i3) {
            RecyclerView.this.setScrollState(2);
            this.f2096c = 0;
            this.f2095b = 0;
            Interpolator interpolator = this.f2098e;
            Interpolator interpolator2 = RecyclerView.j;
            if (interpolator != interpolator2) {
                this.f2098e = interpolator2;
                this.f2097d = new OverScroller(RecyclerView.this.getContext(), interpolator2);
            }
            this.f2097d.fling(0, 0, i2, i3, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE);
            e();
        }

        void e() {
            if (this.f2099f) {
                this.f2100g = true;
            } else {
                d();
            }
        }

        public void f(int i2, int i3, int i4, Interpolator interpolator) {
            if (i4 == Integer.MIN_VALUE) {
                i4 = a(i2, i3, 0, 0);
            }
            int i5 = i4;
            if (interpolator == null) {
                interpolator = RecyclerView.j;
            }
            if (this.f2098e != interpolator) {
                this.f2098e = interpolator;
                this.f2097d = new OverScroller(RecyclerView.this.getContext(), interpolator);
            }
            this.f2096c = 0;
            this.f2095b = 0;
            RecyclerView.this.setScrollState(2);
            this.f2097d.startScroll(0, 0, i2, i3, i5);
            if (Build.VERSION.SDK_INT < 23) {
                this.f2097d.computeScrollOffset();
            }
            e();
        }

        public void g() {
            RecyclerView.this.removeCallbacks(this);
            this.f2097d.abortAnimation();
        }

        @Override // java.lang.Runnable
        public void run() {
            int i2;
            int i3;
            int i4;
            RecyclerView recyclerView = RecyclerView.this;
            if (recyclerView.w == null) {
                g();
                return;
            }
            this.f2100g = false;
            this.f2099f = true;
            recyclerView.u();
            OverScroller overScroller = this.f2097d;
            if (overScroller.computeScrollOffset()) {
                int currX = overScroller.getCurrX();
                int currY = overScroller.getCurrY();
                int i5 = currX - this.f2095b;
                int i6 = currY - this.f2096c;
                this.f2095b = currX;
                this.f2096c = currY;
                RecyclerView recyclerView2 = RecyclerView.this;
                int[] iArr = recyclerView2.E0;
                iArr[0] = 0;
                iArr[1] = 0;
                if (recyclerView2.F(i5, i6, iArr, null, 1)) {
                    int[] iArr2 = RecyclerView.this.E0;
                    i5 -= iArr2[0];
                    i6 -= iArr2[1];
                }
                if (RecyclerView.this.getOverScrollMode() != 2) {
                    RecyclerView.this.t(i5, i6);
                }
                RecyclerView recyclerView3 = RecyclerView.this;
                if (recyclerView3.v != null) {
                    int[] iArr3 = recyclerView3.E0;
                    iArr3[0] = 0;
                    iArr3[1] = 0;
                    recyclerView3.i1(i5, i6, iArr3);
                    RecyclerView recyclerView4 = RecyclerView.this;
                    int[] iArr4 = recyclerView4.E0;
                    i3 = iArr4[0];
                    i2 = iArr4[1];
                    i5 -= i3;
                    i6 -= i2;
                    z zVar = recyclerView4.w.f2133g;
                    if (zVar != null && !zVar.g() && zVar.h()) {
                        int iB = RecyclerView.this.r0.b();
                        if (iB == 0) {
                            zVar.r();
                        } else if (zVar.f() >= iB) {
                            zVar.p(iB - 1);
                            zVar.j(i3, i2);
                        } else {
                            zVar.j(i3, i2);
                        }
                    }
                } else {
                    i2 = 0;
                    i3 = 0;
                }
                if (!RecyclerView.this.y.isEmpty()) {
                    RecyclerView.this.invalidate();
                }
                RecyclerView recyclerView5 = RecyclerView.this;
                int[] iArr5 = recyclerView5.E0;
                iArr5[0] = 0;
                iArr5[1] = 0;
                recyclerView5.G(i3, i2, i5, i6, null, 1, iArr5);
                RecyclerView recyclerView6 = RecyclerView.this;
                int[] iArr6 = recyclerView6.E0;
                int i7 = i5 - iArr6[0];
                int i8 = i6 - iArr6[1];
                if (i3 != 0 || i2 != 0) {
                    recyclerView6.I(i3, i2);
                }
                if (!RecyclerView.this.awakenScrollBars()) {
                    RecyclerView.this.invalidate();
                }
                boolean z = overScroller.isFinished() || (((overScroller.getCurrX() == overScroller.getFinalX()) || i7 != 0) && ((overScroller.getCurrY() == overScroller.getFinalY()) || i8 != 0));
                z zVar2 = RecyclerView.this.w.f2133g;
                if ((zVar2 != null && zVar2.g()) || !z) {
                    e();
                    RecyclerView recyclerView7 = RecyclerView.this;
                    androidx.recyclerview.widget.i iVar = recyclerView7.p0;
                    if (iVar != null) {
                        iVar.f(recyclerView7, i3, i2);
                    }
                } else {
                    if (RecyclerView.this.getOverScrollMode() != 2) {
                        int currVelocity = (int) overScroller.getCurrVelocity();
                        if (i7 < 0) {
                            i4 = -currVelocity;
                        } else {
                            i4 = i7 > 0 ? currVelocity : 0;
                        }
                        if (i8 < 0) {
                            currVelocity = -currVelocity;
                        } else if (i8 <= 0) {
                            currVelocity = 0;
                        }
                        RecyclerView.this.a(i4, currVelocity);
                    }
                    if (RecyclerView.f2080f) {
                        RecyclerView.this.q0.b();
                    }
                }
            }
            z zVar3 = RecyclerView.this.w.f2133g;
            if (zVar3 != null && zVar3.g()) {
                zVar3.j(0, 0);
            }
            this.f2099f = false;
            if (this.f2100g) {
                d();
            } else {
                RecyclerView.this.setScrollState(0);
                RecyclerView.this.v1(1);
            }
        }
    }

    class d implements androidx.recyclerview.widget.u.b {
        d() {
        }

        @Override // androidx.recyclerview.widget.u.b
        public void a(d0 d0Var) {
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.w.m1(d0Var.f2104b, recyclerView.l);
        }

        @Override // androidx.recyclerview.widget.u.b
        public void b(d0 d0Var, l.c cVar, l.c cVar2) {
            RecyclerView.this.l(d0Var, cVar, cVar2);
        }

        @Override // androidx.recyclerview.widget.u.b
        public void c(d0 d0Var, l.c cVar, l.c cVar2) {
            RecyclerView.this.l.J(d0Var);
            RecyclerView.this.n(d0Var, cVar, cVar2);
        }

        @Override // androidx.recyclerview.widget.u.b
        public void d(d0 d0Var, l.c cVar, l.c cVar2) {
            d0Var.G(false);
            RecyclerView recyclerView = RecyclerView.this;
            if (recyclerView.N) {
                if (recyclerView.W.b(d0Var, d0Var, cVar, cVar2)) {
                    RecyclerView.this.O0();
                }
            } else if (recyclerView.W.d(d0Var, cVar, cVar2)) {
                RecyclerView.this.O0();
            }
        }
    }

    public static abstract class d0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final List<Object> f2103a = Collections.emptyList();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f2104b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        WeakReference<RecyclerView> f2105c;
        int k;
        RecyclerView s;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2106d = -1;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f2107e = -1;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        long f2108f = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f2109g = -1;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f2110h = -1;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        d0 f2111i = null;
        d0 j = null;
        List<Object> l = null;
        List<Object> m = null;
        private int n = 0;
        v o = null;
        boolean p = false;
        private int q = 0;
        int r = -1;

        public d0(View view) {
            if (view == null) {
                throw new IllegalArgumentException("itemView may not be null");
            }
            this.f2104b = view;
        }

        private void g() {
            if (this.l == null) {
                ArrayList arrayList = new ArrayList();
                this.l = arrayList;
                this.m = Collections.unmodifiableList(arrayList);
            }
        }

        void A(int i2, boolean z) {
            if (this.f2107e == -1) {
                this.f2107e = this.f2106d;
            }
            if (this.f2110h == -1) {
                this.f2110h = this.f2106d;
            }
            if (z) {
                this.f2110h += i2;
            }
            this.f2106d += i2;
            if (this.f2104b.getLayoutParams() != null) {
                ((p) this.f2104b.getLayoutParams()).f2144c = true;
            }
        }

        void B(RecyclerView recyclerView) {
            int i2 = this.r;
            if (i2 != -1) {
                this.q = i2;
            } else {
                this.q = b.g.l.b0.B(this.f2104b);
            }
            recyclerView.l1(this, 4);
        }

        void C(RecyclerView recyclerView) {
            recyclerView.l1(this, this.q);
            this.q = 0;
        }

        void D() {
            this.k = 0;
            this.f2106d = -1;
            this.f2107e = -1;
            this.f2108f = -1L;
            this.f2110h = -1;
            this.n = 0;
            this.f2111i = null;
            this.j = null;
            d();
            this.q = 0;
            this.r = -1;
            RecyclerView.r(this);
        }

        void E() {
            if (this.f2107e == -1) {
                this.f2107e = this.f2106d;
            }
        }

        void F(int i2, int i3) {
            this.k = (i2 & i3) | (this.k & (i3 ^ (-1)));
        }

        public final void G(boolean z) {
            int i2 = this.n;
            int i3 = z ? i2 - 1 : i2 + 1;
            this.n = i3;
            if (i3 < 0) {
                this.n = 0;
                Log.e("View", "isRecyclable decremented below 0: unmatched pair of setIsRecyable() calls for " + this);
                return;
            }
            if (!z && i3 == 1) {
                this.k |= 16;
            } else if (z && i3 == 0) {
                this.k &= -17;
            }
        }

        void H(v vVar, boolean z) {
            this.o = vVar;
            this.p = z;
        }

        boolean I() {
            return (this.k & 16) != 0;
        }

        boolean J() {
            return (this.k & 128) != 0;
        }

        void K() {
            this.o.J(this);
        }

        boolean L() {
            return (this.k & 32) != 0;
        }

        void a(Object obj) {
            if (obj == null) {
                b(1024);
            } else if ((1024 & this.k) == 0) {
                g();
                this.l.add(obj);
            }
        }

        void b(int i2) {
            this.k = i2 | this.k;
        }

        void c() {
            this.f2107e = -1;
            this.f2110h = -1;
        }

        void d() {
            List<Object> list = this.l;
            if (list != null) {
                list.clear();
            }
            this.k &= -1025;
        }

        void e() {
            this.k &= -33;
        }

        void f() {
            this.k &= -257;
        }

        boolean h() {
            return (this.k & 16) == 0 && b.g.l.b0.R(this.f2104b);
        }

        void i(int i2, int i3, boolean z) {
            b(8);
            A(i3, z);
            this.f2106d = i2;
        }

        public final int j() {
            RecyclerView recyclerView = this.s;
            if (recyclerView == null) {
                return -1;
            }
            return recyclerView.b0(this);
        }

        public final long k() {
            return this.f2108f;
        }

        public final int l() {
            return this.f2109g;
        }

        public final int m() {
            int i2 = this.f2110h;
            return i2 == -1 ? this.f2106d : i2;
        }

        public final int n() {
            return this.f2107e;
        }

        List<Object> o() {
            if ((this.k & 1024) != 0) {
                return f2103a;
            }
            List<Object> list = this.l;
            return (list == null || list.size() == 0) ? f2103a : this.m;
        }

        boolean p(int i2) {
            return (i2 & this.k) != 0;
        }

        boolean q() {
            return (this.k & 512) != 0 || t();
        }

        boolean r() {
            return (this.f2104b.getParent() == null || this.f2104b.getParent() == this.s) ? false : true;
        }

        boolean s() {
            return (this.k & 1) != 0;
        }

        boolean t() {
            return (this.k & 4) != 0;
        }

        public String toString() {
            StringBuilder sb = new StringBuilder((getClass().isAnonymousClass() ? "ViewHolder" : getClass().getSimpleName()) + "{" + Integer.toHexString(hashCode()) + " position=" + this.f2106d + " id=" + this.f2108f + ", oldPos=" + this.f2107e + ", pLpos:" + this.f2110h);
            if (w()) {
                sb.append(" scrap ");
                sb.append(this.p ? "[changeScrap]" : "[attachedScrap]");
            }
            if (t()) {
                sb.append(" invalid");
            }
            if (!s()) {
                sb.append(" unbound");
            }
            if (z()) {
                sb.append(" update");
            }
            if (v()) {
                sb.append(" removed");
            }
            if (J()) {
                sb.append(" ignored");
            }
            if (x()) {
                sb.append(" tmpDetached");
            }
            if (!u()) {
                sb.append(" not recyclable(" + this.n + ")");
            }
            if (q()) {
                sb.append(" undefined adapter position");
            }
            if (this.f2104b.getParent() == null) {
                sb.append(" no parent");
            }
            sb.append("}");
            return sb.toString();
        }

        public final boolean u() {
            return (this.k & 16) == 0 && !b.g.l.b0.R(this.f2104b);
        }

        boolean v() {
            return (this.k & 8) != 0;
        }

        boolean w() {
            return this.o != null;
        }

        boolean x() {
            return (this.k & 256) != 0;
        }

        boolean y() {
            return (this.k & 2) != 0;
        }

        boolean z() {
            return (this.k & 2) != 0;
        }
    }

    class e implements androidx.recyclerview.widget.d.b {
        e() {
        }

        @Override // androidx.recyclerview.widget.d.b
        public View a(int i2) {
            return RecyclerView.this.getChildAt(i2);
        }

        @Override // androidx.recyclerview.widget.d.b
        public void b(View view) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (d0VarG0 != null) {
                d0VarG0.B(RecyclerView.this);
            }
        }

        @Override // androidx.recyclerview.widget.d.b
        public void c(int i2) {
            View childAt = RecyclerView.this.getChildAt(i2);
            if (childAt != null) {
                RecyclerView.this.z(childAt);
                childAt.clearAnimation();
            }
            RecyclerView.this.removeViewAt(i2);
        }

        @Override // androidx.recyclerview.widget.d.b
        public void d() {
            int iK = k();
            for (int i2 = 0; i2 < iK; i2++) {
                View viewA = a(i2);
                RecyclerView.this.z(viewA);
                viewA.clearAnimation();
            }
            RecyclerView.this.removeAllViews();
        }

        @Override // androidx.recyclerview.widget.d.b
        public d0 e(View view) {
            return RecyclerView.g0(view);
        }

        @Override // androidx.recyclerview.widget.d.b
        public void f(int i2) {
            d0 d0VarG0;
            View viewA = a(i2);
            if (viewA != null && (d0VarG0 = RecyclerView.g0(viewA)) != null) {
                if (d0VarG0.x() && !d0VarG0.J()) {
                    throw new IllegalArgumentException("called detach on an already detached child " + d0VarG0 + RecyclerView.this.P());
                }
                d0VarG0.b(256);
            }
            RecyclerView.this.detachViewFromParent(i2);
        }

        @Override // androidx.recyclerview.widget.d.b
        public void g(View view) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (d0VarG0 != null) {
                d0VarG0.C(RecyclerView.this);
            }
        }

        @Override // androidx.recyclerview.widget.d.b
        public void h(View view, int i2, ViewGroup.LayoutParams layoutParams) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (d0VarG0 != null) {
                if (!d0VarG0.x() && !d0VarG0.J()) {
                    throw new IllegalArgumentException("Called attach on a child which is not detached: " + d0VarG0 + RecyclerView.this.P());
                }
                d0VarG0.f();
            }
            RecyclerView.this.attachViewToParent(view, i2, layoutParams);
        }

        @Override // androidx.recyclerview.widget.d.b
        public void i(View view, int i2) {
            RecyclerView.this.addView(view, i2);
            RecyclerView.this.y(view);
        }

        @Override // androidx.recyclerview.widget.d.b
        public int j(View view) {
            return RecyclerView.this.indexOfChild(view);
        }

        @Override // androidx.recyclerview.widget.d.b
        public int k() {
            return RecyclerView.this.getChildCount();
        }
    }

    class f implements androidx.recyclerview.widget.a.InterfaceC0039a {
        f() {
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public void a(int i2, int i3) {
            RecyclerView.this.E0(i2, i3);
            RecyclerView.this.u0 = true;
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public void b(androidx.recyclerview.widget.a.b bVar) {
            i(bVar);
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public d0 c(int i2) {
            d0 d0VarZ = RecyclerView.this.Z(i2, true);
            if (d0VarZ == null || RecyclerView.this.o.n(d0VarZ.f2104b)) {
                return null;
            }
            return d0VarZ;
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public void d(int i2, int i3) {
            RecyclerView.this.F0(i2, i3, true);
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.u0 = true;
            recyclerView.r0.f2088d += i3;
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public void e(int i2, int i3) {
            RecyclerView.this.F0(i2, i3, false);
            RecyclerView.this.u0 = true;
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public void f(androidx.recyclerview.widget.a.b bVar) {
            i(bVar);
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public void g(int i2, int i3) {
            RecyclerView.this.D0(i2, i3);
            RecyclerView.this.u0 = true;
        }

        @Override // androidx.recyclerview.widget.a.InterfaceC0039a
        public void h(int i2, int i3, Object obj) {
            RecyclerView.this.y1(i2, i3, obj);
            RecyclerView.this.v0 = true;
        }

        void i(androidx.recyclerview.widget.a.b bVar) {
            int i2 = bVar.f2216a;
            if (i2 == 1) {
                RecyclerView recyclerView = RecyclerView.this;
                recyclerView.w.R0(recyclerView, bVar.f2217b, bVar.f2219d);
                return;
            }
            if (i2 == 2) {
                RecyclerView recyclerView2 = RecyclerView.this;
                recyclerView2.w.U0(recyclerView2, bVar.f2217b, bVar.f2219d);
            } else if (i2 == 4) {
                RecyclerView recyclerView3 = RecyclerView.this;
                recyclerView3.w.W0(recyclerView3, bVar.f2217b, bVar.f2219d, bVar.f2218c);
            } else {
                if (i2 != 8) {
                    return;
                }
                RecyclerView recyclerView4 = RecyclerView.this;
                recyclerView4.w.T0(recyclerView4, bVar.f2217b, bVar.f2219d, 1);
            }
        }
    }

    public static abstract class g<VH extends d0> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final h f2114a = new h();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private boolean f2115b = false;

        public void A(i iVar) {
            this.f2114a.registerObserver(iVar);
        }

        public void B(boolean z) {
            if (j()) {
                throw new IllegalStateException("Cannot change whether this adapter has stable IDs while the adapter has registered observers.");
            }
            this.f2115b = z;
        }

        public void C(i iVar) {
            this.f2114a.unregisterObserver(iVar);
        }

        public final void e(VH vh, int i2) {
            vh.f2106d = i2;
            if (k()) {
                vh.f2108f = h(i2);
            }
            vh.F(1, 519);
            b.g.h.e.a("RV OnBindView");
            t(vh, i2, vh.o());
            vh.d();
            ViewGroup.LayoutParams layoutParams = vh.f2104b.getLayoutParams();
            if (layoutParams instanceof p) {
                ((p) layoutParams).f2144c = true;
            }
            b.g.h.e.b();
        }

        public final VH f(ViewGroup viewGroup, int i2) {
            try {
                b.g.h.e.a("RV CreateView");
                VH vh = (VH) u(viewGroup, i2);
                if (vh.f2104b.getParent() != null) {
                    throw new IllegalStateException("ViewHolder views must not be attached when created. Ensure that you are not passing 'true' to the attachToRoot parameter of LayoutInflater.inflate(..., boolean attachToRoot)");
                }
                vh.f2109g = i2;
                b.g.h.e.b();
                return vh;
            } catch (Throwable th) {
                b.g.h.e.b();
                throw th;
            }
        }

        public abstract int g();

        public long h(int i2) {
            return -1L;
        }

        public int i(int i2) {
            return 0;
        }

        public final boolean j() {
            return this.f2114a.a();
        }

        public final boolean k() {
            return this.f2115b;
        }

        public final void l() {
            this.f2114a.b();
        }

        public final void m(int i2, Object obj) {
            this.f2114a.d(i2, 1, obj);
        }

        public final void n(int i2, int i3) {
            this.f2114a.c(i2, i3);
        }

        public final void o(int i2, int i3, Object obj) {
            this.f2114a.d(i2, i3, obj);
        }

        public final void p(int i2, int i3) {
            this.f2114a.e(i2, i3);
        }

        public final void q(int i2, int i3) {
            this.f2114a.f(i2, i3);
        }

        public void r(RecyclerView recyclerView) {
        }

        public abstract void s(VH vh, int i2);

        public void t(VH vh, int i2, List<Object> list) {
            s(vh, i2);
        }

        public abstract VH u(ViewGroup viewGroup, int i2);

        public void v(RecyclerView recyclerView) {
        }

        public boolean w(VH vh) {
            return false;
        }

        public void x(VH vh) {
        }

        public void y(VH vh) {
        }

        public void z(VH vh) {
        }
    }

    static class h extends Observable<i> {
        h() {
        }

        public boolean a() {
            return !((Observable) this).mObservers.isEmpty();
        }

        public void b() {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((i) ((Observable) this).mObservers.get(size)).a();
            }
        }

        public void c(int i2, int i3) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((i) ((Observable) this).mObservers.get(size)).e(i2, i3, 1);
            }
        }

        public void d(int i2, int i3, Object obj) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((i) ((Observable) this).mObservers.get(size)).c(i2, i3, obj);
            }
        }

        public void e(int i2, int i3) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((i) ((Observable) this).mObservers.get(size)).d(i2, i3);
            }
        }

        public void f(int i2, int i3) {
            for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
                ((i) ((Observable) this).mObservers.get(size)).f(i2, i3);
            }
        }
    }

    public static abstract class i {
        public void a() {
        }

        public void b(int i2, int i3) {
        }

        public void c(int i2, int i3, Object obj) {
            b(i2, i3);
        }

        public void d(int i2, int i3) {
        }

        public void e(int i2, int i3, int i4) {
        }

        public void f(int i2, int i3) {
        }
    }

    public interface j {
        int a(int i2, int i3);
    }

    public static class k {
        protected EdgeEffect a(RecyclerView recyclerView, int i2) {
            return new EdgeEffect(recyclerView.getContext());
        }
    }

    public static abstract class l {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private b f2116a = null;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private ArrayList<a> f2117b = new ArrayList<>();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private long f2118c = 120;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private long f2119d = 120;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private long f2120e = 250;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private long f2121f = 250;

        public interface a {
            void a();
        }

        interface b {
            void a(d0 d0Var);
        }

        public static class c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int f2122a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f2123b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int f2124c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int f2125d;

            public c a(d0 d0Var) {
                return b(d0Var, 0);
            }

            public c b(d0 d0Var, int i2) {
                View view = d0Var.f2104b;
                this.f2122a = view.getLeft();
                this.f2123b = view.getTop();
                this.f2124c = view.getRight();
                this.f2125d = view.getBottom();
                return this;
            }
        }

        static int e(d0 d0Var) {
            int i2 = d0Var.k & 14;
            if (d0Var.t()) {
                return 4;
            }
            if ((i2 & 4) != 0) {
                return i2;
            }
            int iN = d0Var.n();
            int iJ = d0Var.j();
            return (iN == -1 || iJ == -1 || iN == iJ) ? i2 : i2 | 2048;
        }

        public abstract boolean a(d0 d0Var, c cVar, c cVar2);

        public abstract boolean b(d0 d0Var, d0 d0Var2, c cVar, c cVar2);

        public abstract boolean c(d0 d0Var, c cVar, c cVar2);

        public abstract boolean d(d0 d0Var, c cVar, c cVar2);

        public abstract boolean f(d0 d0Var);

        public boolean g(d0 d0Var, List<Object> list) {
            return f(d0Var);
        }

        public final void h(d0 d0Var) {
            r(d0Var);
            b bVar = this.f2116a;
            if (bVar != null) {
                bVar.a(d0Var);
            }
        }

        public final void i() {
            int size = this.f2117b.size();
            for (int i2 = 0; i2 < size; i2++) {
                this.f2117b.get(i2).a();
            }
            this.f2117b.clear();
        }

        public abstract void j(d0 d0Var);

        public abstract void k();

        public long l() {
            return this.f2118c;
        }

        public long m() {
            return this.f2121f;
        }

        public long n() {
            return this.f2120e;
        }

        public long o() {
            return this.f2119d;
        }

        public abstract boolean p();

        public c q() {
            return new c();
        }

        public void r(d0 d0Var) {
        }

        public c s(a0 a0Var, d0 d0Var) {
            return q().a(d0Var);
        }

        public c t(a0 a0Var, d0 d0Var, int i2, List<Object> list) {
            return q().a(d0Var);
        }

        public abstract void u();

        void v(b bVar) {
            this.f2116a = bVar;
        }
    }

    private class m implements l.b {
        m() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.l.b
        public void a(d0 d0Var) {
            d0Var.G(true);
            if (d0Var.f2111i != null && d0Var.j == null) {
                d0Var.f2111i = null;
            }
            d0Var.j = null;
            if (d0Var.I() || RecyclerView.this.X0(d0Var.f2104b) || !d0Var.x()) {
                return;
            }
            RecyclerView.this.removeDetachedView(d0Var.f2104b, false);
        }
    }

    public static abstract class n {
        @Deprecated
        public void d(Rect rect, int i2, RecyclerView recyclerView) {
            rect.set(0, 0, 0, 0);
        }

        public void e(Rect rect, View view, RecyclerView recyclerView, a0 a0Var) {
            d(rect, ((p) view.getLayoutParams()).a(), recyclerView);
        }

        @Deprecated
        public void f(Canvas canvas, RecyclerView recyclerView) {
        }

        public void g(Canvas canvas, RecyclerView recyclerView, a0 a0Var) {
            f(canvas, recyclerView);
        }

        @Deprecated
        public void h(Canvas canvas, RecyclerView recyclerView) {
        }

        public void i(Canvas canvas, RecyclerView recyclerView, a0 a0Var) {
            h(canvas, recyclerView);
        }
    }

    public static abstract class o {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        androidx.recyclerview.widget.d f2127a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        RecyclerView f2128b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final androidx.recyclerview.widget.t.b f2129c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final androidx.recyclerview.widget.t.b f2130d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        androidx.recyclerview.widget.t f2131e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        androidx.recyclerview.widget.t f2132f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        z f2133g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        boolean f2134h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        boolean f2135i;
        boolean j;
        private boolean k;
        private boolean l;
        int m;
        boolean n;
        private int o;
        private int p;
        private int q;
        private int r;

        class a implements androidx.recyclerview.widget.t.b {
            a() {
            }

            @Override // androidx.recyclerview.widget.t.b
            public View a(int i2) {
                return o.this.I(i2);
            }

            @Override // androidx.recyclerview.widget.t.b
            public int b() {
                return o.this.o0() - o.this.f0();
            }

            @Override // androidx.recyclerview.widget.t.b
            public int c() {
                return o.this.e0();
            }

            @Override // androidx.recyclerview.widget.t.b
            public int d(View view) {
                return o.this.T(view) + ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).rightMargin;
            }

            @Override // androidx.recyclerview.widget.t.b
            public int e(View view) {
                return o.this.Q(view) - ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).leftMargin;
            }
        }

        class b implements androidx.recyclerview.widget.t.b {
            b() {
            }

            @Override // androidx.recyclerview.widget.t.b
            public View a(int i2) {
                return o.this.I(i2);
            }

            @Override // androidx.recyclerview.widget.t.b
            public int b() {
                return o.this.W() - o.this.d0();
            }

            @Override // androidx.recyclerview.widget.t.b
            public int c() {
                return o.this.g0();
            }

            @Override // androidx.recyclerview.widget.t.b
            public int d(View view) {
                return o.this.O(view) + ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).bottomMargin;
            }

            @Override // androidx.recyclerview.widget.t.b
            public int e(View view) {
                return o.this.U(view) - ((ViewGroup.MarginLayoutParams) ((p) view.getLayoutParams())).topMargin;
            }
        }

        public interface c {
            void a(int i2, int i3);
        }

        public static class d {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int f2138a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f2139b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public boolean f2140c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public boolean f2141d;
        }

        public o() {
            a aVar = new a();
            this.f2129c = aVar;
            b bVar = new b();
            this.f2130d = bVar;
            this.f2131e = new androidx.recyclerview.widget.t(aVar);
            this.f2132f = new androidx.recyclerview.widget.t(bVar);
            this.f2134h = false;
            this.f2135i = false;
            this.j = false;
            this.k = true;
            this.l = true;
        }

        /* JADX WARN: Code duplicated, block: B:12:0x001c  */
        /* JADX WARN: Code duplicated, block: B:21:0x002f  */
        public static int K(int i2, int i3, int i4, int i5, boolean z) {
            int iMax = Math.max(0, i2 - i4);
            if (z) {
                if (i5 >= 0) {
                    i3 = 1073741824;
                } else if (i5 != -1 || (i3 != Integer.MIN_VALUE && (i3 == 0 || i3 != 1073741824))) {
                    i3 = 0;
                    i5 = 0;
                } else {
                    i5 = iMax;
                }
            } else if (i5 >= 0) {
                i3 = 1073741824;
            } else {
                if (i5 != -1) {
                    if (i5 == -2) {
                        i3 = (i3 == Integer.MIN_VALUE || i3 == 1073741824) ? Integer.MIN_VALUE : 0;
                    } else {
                        i3 = 0;
                        i5 = 0;
                    }
                }
                i5 = iMax;
            }
            return View.MeasureSpec.makeMeasureSpec(i5, i3);
        }

        private int[] L(View view, Rect rect) {
            int[] iArr = new int[2];
            int iE0 = e0();
            int iG0 = g0();
            int iO0 = o0() - f0();
            int iW = W() - d0();
            int left = (view.getLeft() + rect.left) - view.getScrollX();
            int top = (view.getTop() + rect.top) - view.getScrollY();
            int iWidth = rect.width() + left;
            int iHeight = rect.height() + top;
            int i2 = left - iE0;
            int iMin = Math.min(0, i2);
            int i3 = top - iG0;
            int iMin2 = Math.min(0, i3);
            int i4 = iWidth - iO0;
            int iMax = Math.max(0, i4);
            int iMax2 = Math.max(0, iHeight - iW);
            if (Z() != 1) {
                if (iMin == 0) {
                    iMin = Math.min(i2, iMax);
                }
                iMax = iMin;
            } else if (iMax == 0) {
                iMax = Math.max(iMin, i4);
            }
            if (iMin2 == 0) {
                iMin2 = Math.min(i3, iMax2);
            }
            iArr[0] = iMax;
            iArr[1] = iMin2;
            return iArr;
        }

        private void f(View view, int i2, boolean z) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (z || d0VarG0.v()) {
                this.f2128b.p.b(d0VarG0);
            } else {
                this.f2128b.p.p(d0VarG0);
            }
            p pVar = (p) view.getLayoutParams();
            if (d0VarG0.L() || d0VarG0.w()) {
                if (d0VarG0.w()) {
                    d0VarG0.K();
                } else {
                    d0VarG0.e();
                }
                this.f2127a.c(view, i2, view.getLayoutParams(), false);
            } else if (view.getParent() == this.f2128b) {
                int iM = this.f2127a.m(view);
                if (i2 == -1) {
                    i2 = this.f2127a.g();
                }
                if (iM == -1) {
                    throw new IllegalStateException("Added View has RecyclerView as parent but view is not a real child. Unfiltered index:" + this.f2128b.indexOfChild(view) + this.f2128b.P());
                }
                if (iM != i2) {
                    this.f2128b.w.B0(iM, i2);
                }
            } else {
                this.f2127a.a(view, i2, false);
                pVar.f2144c = true;
                z zVar = this.f2133g;
                if (zVar != null && zVar.h()) {
                    this.f2133g.k(view);
                }
            }
            if (pVar.f2145d) {
                d0VarG0.f2104b.invalidate();
                pVar.f2145d = false;
            }
        }

        public static d i0(Context context, AttributeSet attributeSet, int i2, int i3) {
            d dVar = new d();
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.q.c.f3447f, i2, i3);
            dVar.f2138a = typedArrayObtainStyledAttributes.getInt(b.q.c.f3448g, 1);
            dVar.f2139b = typedArrayObtainStyledAttributes.getInt(b.q.c.q, 1);
            dVar.f2140c = typedArrayObtainStyledAttributes.getBoolean(b.q.c.p, false);
            dVar.f2141d = typedArrayObtainStyledAttributes.getBoolean(b.q.c.r, false);
            typedArrayObtainStyledAttributes.recycle();
            return dVar;
        }

        public static int n(int i2, int i3, int i4) {
            int mode = View.MeasureSpec.getMode(i2);
            int size = View.MeasureSpec.getSize(i2);
            if (mode != Integer.MIN_VALUE) {
                return mode != 1073741824 ? Math.max(i3, i4) : size;
            }
            return Math.min(size, Math.max(i3, i4));
        }

        private boolean t0(RecyclerView recyclerView, int i2, int i3) {
            View focusedChild = recyclerView.getFocusedChild();
            if (focusedChild == null) {
                return false;
            }
            int iE0 = e0();
            int iG0 = g0();
            int iO0 = o0() - f0();
            int iW = W() - d0();
            Rect rect = this.f2128b.s;
            P(focusedChild, rect);
            return rect.left - i2 < iO0 && rect.right - i2 > iE0 && rect.top - i3 < iW && rect.bottom - i3 > iG0;
        }

        private void v1(v vVar, int i2, View view) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (d0VarG0.J()) {
                return;
            }
            if (d0VarG0.t() && !d0VarG0.v() && !this.f2128b.v.k()) {
                q1(i2);
                vVar.C(d0VarG0);
            } else {
                x(i2);
                vVar.D(view);
                this.f2128b.p.k(d0VarG0);
            }
        }

        private static boolean w0(int i2, int i3, int i4) {
            int mode = View.MeasureSpec.getMode(i3);
            int size = View.MeasureSpec.getSize(i3);
            if (i4 > 0 && i2 != i4) {
                return false;
            }
            if (mode == Integer.MIN_VALUE) {
                return size >= i2;
            }
            if (mode != 0) {
                return mode == 1073741824 && size == i2;
            }
            return true;
        }

        private void y(int i2, View view) {
            this.f2127a.d(i2);
        }

        void A(RecyclerView recyclerView, v vVar) {
            this.f2135i = false;
            I0(recyclerView, vVar);
        }

        public void A0(View view, int i2, int i3) {
            p pVar = (p) view.getLayoutParams();
            Rect rectL0 = this.f2128b.l0(view);
            int i4 = i2 + rectL0.left + rectL0.right;
            int i5 = i3 + rectL0.top + rectL0.bottom;
            int iK = K(o0(), p0(), e0() + f0() + ((ViewGroup.MarginLayoutParams) pVar).leftMargin + ((ViewGroup.MarginLayoutParams) pVar).rightMargin + i4, ((ViewGroup.MarginLayoutParams) pVar).width, k());
            int iK2 = K(W(), X(), g0() + d0() + ((ViewGroup.MarginLayoutParams) pVar).topMargin + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin + i5, ((ViewGroup.MarginLayoutParams) pVar).height, l());
            if (F1(view, iK, iK2, pVar)) {
                view.measure(iK, iK2);
            }
        }

        void A1(int i2, int i3) {
            this.q = View.MeasureSpec.getSize(i2);
            int mode = View.MeasureSpec.getMode(i2);
            this.o = mode;
            if (mode == 0 && !RecyclerView.f2078d) {
                this.q = 0;
            }
            this.r = View.MeasureSpec.getSize(i3);
            int mode2 = View.MeasureSpec.getMode(i3);
            this.p = mode2;
            if (mode2 != 0 || RecyclerView.f2078d) {
                return;
            }
            this.r = 0;
        }

        public View B(View view) {
            View viewR;
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView == null || (viewR = recyclerView.R(view)) == null || this.f2127a.n(viewR)) {
                return null;
            }
            return viewR;
        }

        public void B0(int i2, int i3) {
            View viewI = I(i2);
            if (viewI != null) {
                x(i2);
                h(viewI, i3);
            } else {
                throw new IllegalArgumentException("Cannot move a child from non-existing index:" + i2 + this.f2128b.toString());
            }
        }

        public void B1(int i2, int i3) {
            this.f2128b.setMeasuredDimension(i2, i3);
        }

        public View C(int i2) {
            int iJ = J();
            for (int i3 = 0; i3 < iJ; i3++) {
                View viewI = I(i3);
                d0 d0VarG0 = RecyclerView.g0(viewI);
                if (d0VarG0 != null && d0VarG0.m() == i2 && !d0VarG0.J() && (this.f2128b.r0.e() || !d0VarG0.v())) {
                    return viewI;
                }
            }
            return null;
        }

        public void C0(int i2) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                recyclerView.B0(i2);
            }
        }

        public void C1(Rect rect, int i2, int i3) {
            B1(n(i2, rect.width() + e0() + f0(), c0()), n(i3, rect.height() + g0() + d0(), b0()));
        }

        public abstract p D();

        public void D0(int i2) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                recyclerView.C0(i2);
            }
        }

        void D1(int i2, int i3) {
            int iJ = J();
            if (iJ == 0) {
                this.f2128b.w(i2, i3);
                return;
            }
            int i4 = Integer.MIN_VALUE;
            int i5 = Integer.MIN_VALUE;
            int i6 = Integer.MAX_VALUE;
            int i7 = Integer.MAX_VALUE;
            for (int i8 = 0; i8 < iJ; i8++) {
                View viewI = I(i8);
                Rect rect = this.f2128b.s;
                P(viewI, rect);
                int i9 = rect.left;
                if (i9 < i6) {
                    i6 = i9;
                }
                int i10 = rect.right;
                if (i10 > i4) {
                    i4 = i10;
                }
                int i11 = rect.top;
                if (i11 < i7) {
                    i7 = i11;
                }
                int i12 = rect.bottom;
                if (i12 > i5) {
                    i5 = i12;
                }
            }
            this.f2128b.s.set(i6, i7, i4, i5);
            C1(this.f2128b.s, i2, i3);
        }

        public p E(Context context, AttributeSet attributeSet) {
            return new p(context, attributeSet);
        }

        public void E0(g gVar, g gVar2) {
        }

        void E1(RecyclerView recyclerView) {
            if (recyclerView == null) {
                this.f2128b = null;
                this.f2127a = null;
                this.q = 0;
                this.r = 0;
            } else {
                this.f2128b = recyclerView;
                this.f2127a = recyclerView.o;
                this.q = recyclerView.getWidth();
                this.r = recyclerView.getHeight();
            }
            this.o = 1073741824;
            this.p = 1073741824;
        }

        public p F(ViewGroup.LayoutParams layoutParams) {
            if (layoutParams instanceof p) {
                return new p((p) layoutParams);
            }
            return layoutParams instanceof ViewGroup.MarginLayoutParams ? new p((ViewGroup.MarginLayoutParams) layoutParams) : new p(layoutParams);
        }

        public boolean F0(RecyclerView recyclerView, ArrayList<View> arrayList, int i2, int i3) {
            return false;
        }

        boolean F1(View view, int i2, int i3, p pVar) {
            return (!view.isLayoutRequested() && this.k && w0(view.getWidth(), i2, ((ViewGroup.MarginLayoutParams) pVar).width) && w0(view.getHeight(), i3, ((ViewGroup.MarginLayoutParams) pVar).height)) ? false : true;
        }

        public int G() {
            return -1;
        }

        public void G0(RecyclerView recyclerView) {
        }

        boolean G1() {
            return false;
        }

        public int H(View view) {
            return ((p) view.getLayoutParams()).f2143b.bottom;
        }

        @Deprecated
        public void H0(RecyclerView recyclerView) {
        }

        boolean H1(View view, int i2, int i3, p pVar) {
            return (this.k && w0(view.getMeasuredWidth(), i2, ((ViewGroup.MarginLayoutParams) pVar).width) && w0(view.getMeasuredHeight(), i3, ((ViewGroup.MarginLayoutParams) pVar).height)) ? false : true;
        }

        public View I(int i2) {
            androidx.recyclerview.widget.d dVar = this.f2127a;
            if (dVar != null) {
                return dVar.f(i2);
            }
            return null;
        }

        public void I0(RecyclerView recyclerView, v vVar) {
            H0(recyclerView);
        }

        public void I1(RecyclerView recyclerView, a0 a0Var, int i2) {
            Log.e("RecyclerView", "You must override smoothScrollToPosition to support smooth scrolling");
        }

        public int J() {
            androidx.recyclerview.widget.d dVar = this.f2127a;
            if (dVar != null) {
                return dVar.g();
            }
            return 0;
        }

        public View J0(View view, int i2, v vVar, a0 a0Var) {
            return null;
        }

        public void J1(z zVar) {
            z zVar2 = this.f2133g;
            if (zVar2 != null && zVar != zVar2 && zVar2.h()) {
                this.f2133g.r();
            }
            this.f2133g = zVar;
            zVar.q(this.f2128b, this);
        }

        public void K0(AccessibilityEvent accessibilityEvent) {
            RecyclerView recyclerView = this.f2128b;
            L0(recyclerView.l, recyclerView.r0, accessibilityEvent);
        }

        void K1() {
            z zVar = this.f2133g;
            if (zVar != null) {
                zVar.r();
            }
        }

        public void L0(v vVar, a0 a0Var, AccessibilityEvent accessibilityEvent) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView == null || accessibilityEvent == null) {
                return;
            }
            boolean z = true;
            if (!recyclerView.canScrollVertically(1) && !this.f2128b.canScrollVertically(-1) && !this.f2128b.canScrollHorizontally(-1) && !this.f2128b.canScrollHorizontally(1)) {
                z = false;
            }
            accessibilityEvent.setScrollable(z);
            g gVar = this.f2128b.v;
            if (gVar != null) {
                accessibilityEvent.setItemCount(gVar.g());
            }
        }

        public boolean L1() {
            return false;
        }

        public boolean M() {
            RecyclerView recyclerView = this.f2128b;
            return recyclerView != null && recyclerView.q;
        }

        void M0(b.g.l.k0.c cVar) {
            RecyclerView recyclerView = this.f2128b;
            N0(recyclerView.l, recyclerView.r0, cVar);
        }

        public int N(v vVar, a0 a0Var) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView == null || recyclerView.v == null || !k()) {
                return 1;
            }
            return this.f2128b.v.g();
        }

        public void N0(v vVar, a0 a0Var, b.g.l.k0.c cVar) {
            if (this.f2128b.canScrollVertically(-1) || this.f2128b.canScrollHorizontally(-1)) {
                cVar.a(8192);
                cVar.t0(true);
            }
            if (this.f2128b.canScrollVertically(1) || this.f2128b.canScrollHorizontally(1)) {
                cVar.a(4096);
                cVar.t0(true);
            }
            cVar.d0(b.g.l.k0.c.b.b(k0(vVar, a0Var), N(vVar, a0Var), v0(vVar, a0Var), l0(vVar, a0Var)));
        }

        public int O(View view) {
            return view.getBottom() + H(view);
        }

        void O0(View view, b.g.l.k0.c cVar) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (d0VarG0 == null || d0VarG0.v() || this.f2127a.n(d0VarG0.f2104b)) {
                return;
            }
            RecyclerView recyclerView = this.f2128b;
            P0(recyclerView.l, recyclerView.r0, view, cVar);
        }

        public void P(View view, Rect rect) {
            RecyclerView.i0(view, rect);
        }

        public void P0(v vVar, a0 a0Var, View view, b.g.l.k0.c cVar) {
            cVar.e0(b.g.l.k0.c.C0056c.f(l() ? h0(view) : 0, 1, k() ? h0(view) : 0, 1, false, false));
        }

        public int Q(View view) {
            return view.getLeft() - a0(view);
        }

        public View Q0(View view, int i2) {
            return null;
        }

        public int R(View view) {
            Rect rect = ((p) view.getLayoutParams()).f2143b;
            return view.getMeasuredHeight() + rect.top + rect.bottom;
        }

        public void R0(RecyclerView recyclerView, int i2, int i3) {
        }

        public int S(View view) {
            Rect rect = ((p) view.getLayoutParams()).f2143b;
            return view.getMeasuredWidth() + rect.left + rect.right;
        }

        public void S0(RecyclerView recyclerView) {
        }

        public int T(View view) {
            return view.getRight() + j0(view);
        }

        public void T0(RecyclerView recyclerView, int i2, int i3, int i4) {
        }

        public int U(View view) {
            return view.getTop() - m0(view);
        }

        public void U0(RecyclerView recyclerView, int i2, int i3) {
        }

        public View V() {
            View focusedChild;
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView == null || (focusedChild = recyclerView.getFocusedChild()) == null || this.f2127a.n(focusedChild)) {
                return null;
            }
            return focusedChild;
        }

        public void V0(RecyclerView recyclerView, int i2, int i3) {
        }

        public int W() {
            return this.r;
        }

        public void W0(RecyclerView recyclerView, int i2, int i3, Object obj) {
            V0(recyclerView, i2, i3);
        }

        public int X() {
            return this.p;
        }

        public void X0(v vVar, a0 a0Var) {
            Log.e("RecyclerView", "You must override onLayoutChildren(Recycler recycler, State state) ");
        }

        public int Y() {
            RecyclerView recyclerView = this.f2128b;
            g adapter = recyclerView != null ? recyclerView.getAdapter() : null;
            if (adapter != null) {
                return adapter.g();
            }
            return 0;
        }

        public void Y0(a0 a0Var) {
        }

        public int Z() {
            return b.g.l.b0.D(this.f2128b);
        }

        public void Z0(v vVar, a0 a0Var, int i2, int i3) {
            this.f2128b.w(i2, i3);
        }

        public int a0(View view) {
            return ((p) view.getLayoutParams()).f2143b.left;
        }

        @Deprecated
        public boolean a1(RecyclerView recyclerView, View view, View view2) {
            return x0() || recyclerView.w0();
        }

        public void b(View view) {
            c(view, -1);
        }

        public int b0() {
            return b.g.l.b0.E(this.f2128b);
        }

        public boolean b1(RecyclerView recyclerView, a0 a0Var, View view, View view2) {
            return a1(recyclerView, view, view2);
        }

        public void c(View view, int i2) {
            f(view, i2, true);
        }

        public int c0() {
            return b.g.l.b0.F(this.f2128b);
        }

        public void c1(Parcelable parcelable) {
        }

        public void d(View view) {
            e(view, -1);
        }

        public int d0() {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                return recyclerView.getPaddingBottom();
            }
            return 0;
        }

        public Parcelable d1() {
            return null;
        }

        public void e(View view, int i2) {
            f(view, i2, false);
        }

        public int e0() {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                return recyclerView.getPaddingLeft();
            }
            return 0;
        }

        public void e1(int i2) {
        }

        public int f0() {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                return recyclerView.getPaddingRight();
            }
            return 0;
        }

        void f1(z zVar) {
            if (this.f2133g == zVar) {
                this.f2133g = null;
            }
        }

        public void g(String str) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                recyclerView.o(str);
            }
        }

        public int g0() {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                return recyclerView.getPaddingTop();
            }
            return 0;
        }

        boolean g1(int i2, Bundle bundle) {
            RecyclerView recyclerView = this.f2128b;
            return h1(recyclerView.l, recyclerView.r0, i2, bundle);
        }

        public void h(View view, int i2) {
            i(view, i2, (p) view.getLayoutParams());
        }

        public int h0(View view) {
            return ((p) view.getLayoutParams()).a();
        }

        /* JADX WARN: Code duplicated, block: B:25:0x0071 A[PHI: r8
  0x0071: PHI (r8v8 int) = (r8v4 int), (r8v12 int) binds: [B:22:0x005e, B:15:0x0030] A[DONT_GENERATE, DONT_INLINE]] */
        public boolean h1(v vVar, a0 a0Var, int i2, Bundle bundle) {
            int iW;
            int iO0;
            int i3;
            int i4;
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView == null) {
                return false;
            }
            if (i2 == 4096) {
                iW = recyclerView.canScrollVertically(1) ? (W() - g0()) - d0() : 0;
                if (this.f2128b.canScrollHorizontally(1)) {
                    iO0 = (o0() - e0()) - f0();
                    i3 = iW;
                    i4 = iO0;
                } else {
                    i3 = iW;
                    i4 = 0;
                }
            } else if (i2 != 8192) {
                i4 = 0;
                i3 = 0;
            } else {
                iW = recyclerView.canScrollVertically(-1) ? -((W() - g0()) - d0()) : 0;
                if (this.f2128b.canScrollHorizontally(-1)) {
                    iO0 = -((o0() - e0()) - f0());
                    i3 = iW;
                    i4 = iO0;
                } else {
                    i3 = iW;
                    i4 = 0;
                }
            }
            if (i3 == 0 && i4 == 0) {
                return false;
            }
            this.f2128b.q1(i4, i3, null, Integer.MIN_VALUE, true);
            return true;
        }

        public void i(View view, int i2, p pVar) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (d0VarG0.v()) {
                this.f2128b.p.b(d0VarG0);
            } else {
                this.f2128b.p.p(d0VarG0);
            }
            this.f2127a.c(view, i2, pVar, d0VarG0.v());
        }

        boolean i1(View view, int i2, Bundle bundle) {
            RecyclerView recyclerView = this.f2128b;
            return j1(recyclerView.l, recyclerView.r0, view, i2, bundle);
        }

        public void j(View view, Rect rect) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView == null) {
                rect.set(0, 0, 0, 0);
            } else {
                rect.set(recyclerView.l0(view));
            }
        }

        public int j0(View view) {
            return ((p) view.getLayoutParams()).f2143b.right;
        }

        public boolean j1(v vVar, a0 a0Var, View view, int i2, Bundle bundle) {
            return false;
        }

        public boolean k() {
            return false;
        }

        public int k0(v vVar, a0 a0Var) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView == null || recyclerView.v == null || !l()) {
                return 1;
            }
            return this.f2128b.v.g();
        }

        public void k1(v vVar) {
            for (int iJ = J() - 1; iJ >= 0; iJ--) {
                if (!RecyclerView.g0(I(iJ)).J()) {
                    n1(iJ, vVar);
                }
            }
        }

        public boolean l() {
            return false;
        }

        public int l0(v vVar, a0 a0Var) {
            return 0;
        }

        void l1(v vVar) {
            int iJ = vVar.j();
            for (int i2 = iJ - 1; i2 >= 0; i2--) {
                View viewN = vVar.n(i2);
                d0 d0VarG0 = RecyclerView.g0(viewN);
                if (!d0VarG0.J()) {
                    d0VarG0.G(false);
                    if (d0VarG0.x()) {
                        this.f2128b.removeDetachedView(viewN, false);
                    }
                    l lVar = this.f2128b.W;
                    if (lVar != null) {
                        lVar.j(d0VarG0);
                    }
                    d0VarG0.G(true);
                    vVar.y(viewN);
                }
            }
            vVar.e();
            if (iJ > 0) {
                this.f2128b.invalidate();
            }
        }

        public boolean m(p pVar) {
            return pVar != null;
        }

        public int m0(View view) {
            return ((p) view.getLayoutParams()).f2143b.top;
        }

        public void m1(View view, v vVar) {
            p1(view);
            vVar.B(view);
        }

        public void n0(View view, boolean z, Rect rect) {
            Matrix matrix;
            if (z) {
                Rect rect2 = ((p) view.getLayoutParams()).f2143b;
                rect.set(-rect2.left, -rect2.top, view.getWidth() + rect2.right, view.getHeight() + rect2.bottom);
            } else {
                rect.set(0, 0, view.getWidth(), view.getHeight());
            }
            if (this.f2128b != null && (matrix = view.getMatrix()) != null && !matrix.isIdentity()) {
                RectF rectF = this.f2128b.u;
                rectF.set(rect);
                matrix.mapRect(rectF);
                rect.set((int) Math.floor(rectF.left), (int) Math.floor(rectF.top), (int) Math.ceil(rectF.right), (int) Math.ceil(rectF.bottom));
            }
            rect.offset(view.getLeft(), view.getTop());
        }

        public void n1(int i2, v vVar) {
            View viewI = I(i2);
            q1(i2);
            vVar.B(viewI);
        }

        public void o(int i2, int i3, a0 a0Var, c cVar) {
        }

        public int o0() {
            return this.q;
        }

        public boolean o1(Runnable runnable) {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                return recyclerView.removeCallbacks(runnable);
            }
            return false;
        }

        public void p(int i2, c cVar) {
        }

        public int p0() {
            return this.o;
        }

        public void p1(View view) {
            this.f2127a.p(view);
        }

        public int q(a0 a0Var) {
            return 0;
        }

        boolean q0() {
            int iJ = J();
            for (int i2 = 0; i2 < iJ; i2++) {
                ViewGroup.LayoutParams layoutParams = I(i2).getLayoutParams();
                if (layoutParams.width < 0 && layoutParams.height < 0) {
                    return true;
                }
            }
            return false;
        }

        public void q1(int i2) {
            if (I(i2) != null) {
                this.f2127a.q(i2);
            }
        }

        public int r(a0 a0Var) {
            return 0;
        }

        public boolean r0() {
            return this.f2135i;
        }

        public boolean r1(RecyclerView recyclerView, View view, Rect rect, boolean z) {
            return s1(recyclerView, view, rect, z, false);
        }

        public int s(a0 a0Var) {
            return 0;
        }

        public boolean s0() {
            return this.j;
        }

        public boolean s1(RecyclerView recyclerView, View view, Rect rect, boolean z, boolean z2) {
            int[] iArrL = L(view, rect);
            int i2 = iArrL[0];
            int i3 = iArrL[1];
            if ((z2 && !t0(recyclerView, i2, i3)) || (i2 == 0 && i3 == 0)) {
                return false;
            }
            if (z) {
                recyclerView.scrollBy(i2, i3);
            } else {
                recyclerView.n1(i2, i3);
            }
            return true;
        }

        public int t(a0 a0Var) {
            return 0;
        }

        public void t1() {
            RecyclerView recyclerView = this.f2128b;
            if (recyclerView != null) {
                recyclerView.requestLayout();
            }
        }

        public int u(a0 a0Var) {
            return 0;
        }

        public final boolean u0() {
            return this.l;
        }

        public void u1() {
            this.f2134h = true;
        }

        public int v(a0 a0Var) {
            return 0;
        }

        public boolean v0(v vVar, a0 a0Var) {
            return false;
        }

        public void w(v vVar) {
            for (int iJ = J() - 1; iJ >= 0; iJ--) {
                v1(vVar, iJ, I(iJ));
            }
        }

        public int w1(int i2, v vVar, a0 a0Var) {
            return 0;
        }

        public void x(int i2) {
            y(i2, I(i2));
        }

        public boolean x0() {
            z zVar = this.f2133g;
            return zVar != null && zVar.h();
        }

        public void x1(int i2) {
        }

        public boolean y0(View view, boolean z, boolean z2) {
            boolean z3 = this.f2131e.b(view, 24579) && this.f2132f.b(view, 24579);
            return z ? z3 : !z3;
        }

        public int y1(int i2, v vVar, a0 a0Var) {
            return 0;
        }

        void z(RecyclerView recyclerView) {
            this.f2135i = true;
            G0(recyclerView);
        }

        public void z0(View view, int i2, int i3, int i4, int i5) {
            p pVar = (p) view.getLayoutParams();
            Rect rect = pVar.f2143b;
            view.layout(i2 + rect.left + ((ViewGroup.MarginLayoutParams) pVar).leftMargin, i3 + rect.top + ((ViewGroup.MarginLayoutParams) pVar).topMargin, (i4 - rect.right) - ((ViewGroup.MarginLayoutParams) pVar).rightMargin, (i5 - rect.bottom) - ((ViewGroup.MarginLayoutParams) pVar).bottomMargin);
        }

        void z1(RecyclerView recyclerView) {
            A1(View.MeasureSpec.makeMeasureSpec(recyclerView.getWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(recyclerView.getHeight(), 1073741824));
        }
    }

    public interface q {
        void a(View view);

        void b(View view);
    }

    public static abstract class r {
        public abstract boolean a(int i2, int i3);
    }

    public interface s {
        boolean a(RecyclerView recyclerView, MotionEvent motionEvent);

        void b(RecyclerView recyclerView, MotionEvent motionEvent);

        void c(boolean z);
    }

    public static abstract class t {
        public void a(RecyclerView recyclerView, int i2) {
        }

        public void b(RecyclerView recyclerView, int i2, int i3) {
        }
    }

    public static class u {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        SparseArray<a> f2146a = new SparseArray<>();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f2147b = 0;

        static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final ArrayList<d0> f2148a = new ArrayList<>();

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            int f2149b = 5;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            long f2150c = 0;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            long f2151d = 0;

            a() {
            }
        }

        private a g(int i2) {
            a aVar = this.f2146a.get(i2);
            if (aVar != null) {
                return aVar;
            }
            a aVar2 = new a();
            this.f2146a.put(i2, aVar2);
            return aVar2;
        }

        void a() {
            this.f2147b++;
        }

        public void b() {
            for (int i2 = 0; i2 < this.f2146a.size(); i2++) {
                this.f2146a.valueAt(i2).f2148a.clear();
            }
        }

        void c() {
            this.f2147b--;
        }

        void d(int i2, long j) {
            a aVarG = g(i2);
            aVarG.f2151d = j(aVarG.f2151d, j);
        }

        void e(int i2, long j) {
            a aVarG = g(i2);
            aVarG.f2150c = j(aVarG.f2150c, j);
        }

        public d0 f(int i2) {
            a aVar = this.f2146a.get(i2);
            if (aVar == null || aVar.f2148a.isEmpty()) {
                return null;
            }
            ArrayList<d0> arrayList = aVar.f2148a;
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                if (!arrayList.get(size).r()) {
                    return arrayList.remove(size);
                }
            }
            return null;
        }

        void h(g gVar, g gVar2, boolean z) {
            if (gVar != null) {
                c();
            }
            if (!z && this.f2147b == 0) {
                b();
            }
            if (gVar2 != null) {
                a();
            }
        }

        public void i(d0 d0Var) {
            int iL = d0Var.l();
            ArrayList<d0> arrayList = g(iL).f2148a;
            if (this.f2146a.get(iL).f2149b <= arrayList.size()) {
                return;
            }
            d0Var.D();
            arrayList.add(d0Var);
        }

        long j(long j, long j2) {
            return j == 0 ? j2 : ((j / 4) * 3) + (j2 / 4);
        }

        boolean k(int i2, long j, long j2) {
            long j3 = g(i2).f2151d;
            return j3 == 0 || j + j3 < j2;
        }

        boolean l(int i2, long j, long j2) {
            long j3 = g(i2).f2150c;
            return j3 == 0 || j + j3 < j2;
        }
    }

    public final class v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final ArrayList<d0> f2152a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        ArrayList<d0> f2153b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final ArrayList<d0> f2154c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final List<d0> f2155d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f2156e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f2157f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        u f2158g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private b0 f2159h;

        public v() {
            ArrayList<d0> arrayList = new ArrayList<>();
            this.f2152a = arrayList;
            this.f2153b = null;
            this.f2154c = new ArrayList<>();
            this.f2155d = Collections.unmodifiableList(arrayList);
            this.f2156e = 2;
            this.f2157f = 2;
        }

        private boolean H(d0 d0Var, int i2, int i3, long j) {
            d0Var.s = RecyclerView.this;
            int iL = d0Var.l();
            long nanoTime = RecyclerView.this.getNanoTime();
            if (j != Long.MAX_VALUE && !this.f2158g.k(iL, nanoTime, j)) {
                return false;
            }
            RecyclerView.this.v.e(d0Var, i2);
            this.f2158g.d(d0Var.l(), RecyclerView.this.getNanoTime() - nanoTime);
            b(d0Var);
            if (!RecyclerView.this.r0.e()) {
                return true;
            }
            d0Var.f2110h = i3;
            return true;
        }

        private void b(d0 d0Var) {
            if (RecyclerView.this.v0()) {
                View view = d0Var.f2104b;
                if (b.g.l.b0.B(view) == 0) {
                    b.g.l.b0.A0(view, 1);
                }
                androidx.recyclerview.widget.p pVar = RecyclerView.this.y0;
                if (pVar == null) {
                    return;
                }
                b.g.l.d dVarN = pVar.n();
                if (dVarN instanceof androidx.recyclerview.widget.p.a) {
                    ((androidx.recyclerview.widget.p.a) dVarN).o(view);
                }
                b.g.l.b0.q0(view, dVarN);
            }
        }

        private void q(ViewGroup viewGroup, boolean z) {
            for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                View childAt = viewGroup.getChildAt(childCount);
                if (childAt instanceof ViewGroup) {
                    q((ViewGroup) childAt, true);
                }
            }
            if (z) {
                if (viewGroup.getVisibility() == 4) {
                    viewGroup.setVisibility(0);
                    viewGroup.setVisibility(4);
                } else {
                    int visibility = viewGroup.getVisibility();
                    viewGroup.setVisibility(4);
                    viewGroup.setVisibility(visibility);
                }
            }
        }

        private void r(d0 d0Var) {
            View view = d0Var.f2104b;
            if (view instanceof ViewGroup) {
                q((ViewGroup) view, false);
            }
        }

        void A(int i2) {
            a(this.f2154c.get(i2), true);
            this.f2154c.remove(i2);
        }

        public void B(View view) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (d0VarG0.x()) {
                RecyclerView.this.removeDetachedView(view, false);
            }
            if (d0VarG0.w()) {
                d0VarG0.K();
            } else if (d0VarG0.L()) {
                d0VarG0.e();
            }
            C(d0VarG0);
            if (RecyclerView.this.W == null || d0VarG0.u()) {
                return;
            }
            RecyclerView.this.W.j(d0VarG0);
        }

        void C(d0 d0Var) {
            boolean z;
            boolean z2 = false;
            boolean z3 = true;
            if (d0Var.w() || d0Var.f2104b.getParent() != null) {
                StringBuilder sb = new StringBuilder();
                sb.append("Scrapped or attached views may not be recycled. isScrap:");
                sb.append(d0Var.w());
                sb.append(" isAttached:");
                sb.append(d0Var.f2104b.getParent() != null);
                sb.append(RecyclerView.this.P());
                throw new IllegalArgumentException(sb.toString());
            }
            if (d0Var.x()) {
                throw new IllegalArgumentException("Tmp detached view should be removed from RecyclerView before it can be recycled: " + d0Var + RecyclerView.this.P());
            }
            if (d0Var.J()) {
                throw new IllegalArgumentException("Trying to recycle an ignored view holder. You should first call stopIgnoringView(view) before calling recycle." + RecyclerView.this.P());
            }
            boolean zH = d0Var.h();
            g gVar = RecyclerView.this.v;
            if ((gVar != null && zH && gVar.w(d0Var)) || d0Var.u()) {
                if (this.f2157f <= 0 || d0Var.p(526)) {
                    z = false;
                } else {
                    int size = this.f2154c.size();
                    if (size >= this.f2157f && size > 0) {
                        A(0);
                        size--;
                    }
                    if (RecyclerView.f2080f && size > 0 && !RecyclerView.this.q0.d(d0Var.f2106d)) {
                        int i2 = size - 1;
                        while (i2 >= 0) {
                            if (!RecyclerView.this.q0.d(this.f2154c.get(i2).f2106d)) {
                                break;
                            } else {
                                i2--;
                            }
                        }
                        size = i2 + 1;
                    }
                    this.f2154c.add(size, d0Var);
                    z = true;
                }
                if (z) {
                    z2 = z;
                    z3 = false;
                } else {
                    a(d0Var, true);
                    z2 = z;
                }
            } else {
                z3 = false;
            }
            RecyclerView.this.p.q(d0Var);
            if (z2 || z3 || !zH) {
                return;
            }
            d0Var.s = null;
        }

        void D(View view) {
            d0 d0VarG0 = RecyclerView.g0(view);
            if (!d0VarG0.p(12) && d0VarG0.y() && !RecyclerView.this.p(d0VarG0)) {
                if (this.f2153b == null) {
                    this.f2153b = new ArrayList<>();
                }
                d0VarG0.H(this, true);
                this.f2153b.add(d0VarG0);
                return;
            }
            if (!d0VarG0.t() || d0VarG0.v() || RecyclerView.this.v.k()) {
                d0VarG0.H(this, false);
                this.f2152a.add(d0VarG0);
            } else {
                throw new IllegalArgumentException("Called scrap view with an invalid view. Invalid views cannot be reused from scrap, they should rebound from recycler pool." + RecyclerView.this.P());
            }
        }

        void E(u uVar) {
            u uVar2 = this.f2158g;
            if (uVar2 != null) {
                uVar2.c();
            }
            this.f2158g = uVar;
            if (uVar == null || RecyclerView.this.getAdapter() == null) {
                return;
            }
            this.f2158g.a();
        }

        void F(b0 b0Var) {
        }

        public void G(int i2) {
            this.f2156e = i2;
            K();
        }

        /* JADX WARN: Code duplicated, block: B:18:0x0037 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:19:0x0039  */
        /* JADX WARN: Code duplicated, block: B:21:0x0043  */
        /* JADX WARN: Code duplicated, block: B:22:0x004e  */
        /* JADX WARN: Code duplicated, block: B:24:0x0054  */
        /* JADX WARN: Code duplicated, block: B:27:0x005c  */
        /* JADX WARN: Code duplicated, block: B:29:0x005f  */
        /* JADX WARN: Code duplicated, block: B:64:0x0134 A[PHI: r1 r4
  0x0134: PHI (r1v12 androidx.recyclerview.widget.RecyclerView$d0) = (r1v11 androidx.recyclerview.widget.RecyclerView$d0), (r1v30 androidx.recyclerview.widget.RecyclerView$d0) binds: [B:28:0x005d, B:50:0x00b5] A[DONT_GENERATE, DONT_INLINE]
  0x0134: PHI (r4v3 boolean) = (r4v2 boolean), (r4v7 boolean) binds: [B:28:0x005d, B:50:0x00b5] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:73:0x0155  */
        /* JADX WARN: Code duplicated, block: B:79:0x0181  */
        /* JADX WARN: Code duplicated, block: B:81:0x0187  */
        /* JADX WARN: Code duplicated, block: B:90:0x01b1  */
        /* JADX WARN: Code duplicated, block: B:91:0x01bf  */
        /* JADX WARN: Code duplicated, block: B:93:0x01c7  */
        /* JADX WARN: Code duplicated, block: B:94:0x01d5  */
        /* JADX WARN: Code duplicated, block: B:97:0x01db A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:99:0x01de  */
        d0 I(int i2, boolean z, long j) {
            d0 d0VarL;
            boolean z2;
            d0 d0Var;
            boolean z3;
            ViewGroup.LayoutParams layoutParams;
            p pVar;
            int iM;
            RecyclerView recyclerViewV;
            if (i2 < 0 || i2 >= RecyclerView.this.r0.b()) {
                throw new IndexOutOfBoundsException("Invalid item position " + i2 + "(" + i2 + "). Item count:" + RecyclerView.this.r0.b() + RecyclerView.this.P());
            }
            if (RecyclerView.this.r0.e()) {
                d0VarL = h(i2);
                z2 = d0VarL != null;
                if (d0VarL == null && (d0VarL = m(i2, z)) != null) {
                    if (L(d0VarL)) {
                        z2 = true;
                    } else {
                        if (!z) {
                            d0VarL.b(4);
                            if (d0VarL.w()) {
                                RecyclerView.this.removeDetachedView(d0VarL.f2104b, false);
                                d0VarL.K();
                            } else if (d0VarL.L()) {
                                d0VarL.e();
                            }
                            C(d0VarL);
                        }
                        d0VarL = null;
                    }
                }
                if (d0VarL == null) {
                    d0Var = d0VarL;
                } else {
                    iM = RecyclerView.this.n.m(i2);
                    if (iM >= 0 || iM >= RecyclerView.this.v.g()) {
                        throw new IndexOutOfBoundsException("Inconsistency detected. Invalid item position " + i2 + "(offset:" + iM + ").state:" + RecyclerView.this.r0.b() + RecyclerView.this.P());
                    }
                    int i3 = RecyclerView.this.v.i(iM);
                    if (RecyclerView.this.v.k() && (d0VarL = l(RecyclerView.this.v.h(iM), i3, z)) != null) {
                        d0VarL.f2106d = iM;
                        z2 = true;
                    }
                    if (d0VarL == null && this.f2159h != null) {
                        throw null;
                    }
                    if (d0VarL == null) {
                        d0 d0VarF = i().f(i3);
                        if (d0VarF != null) {
                            d0VarF.D();
                            if (RecyclerView.f2077c) {
                                r(d0VarF);
                            }
                        }
                        d0VarL = d0VarF;
                    }
                    if (d0VarL == null) {
                        long nanoTime = RecyclerView.this.getNanoTime();
                        if (j != Long.MAX_VALUE && !this.f2158g.l(i3, nanoTime, j)) {
                            return null;
                        }
                        RecyclerView recyclerView = RecyclerView.this;
                        d0 d0VarF2 = recyclerView.v.f(recyclerView, i3);
                        if (RecyclerView.f2080f && (recyclerViewV = RecyclerView.V(d0VarF2.f2104b)) != null) {
                            d0VarF2.f2105c = new WeakReference<>(recyclerViewV);
                        }
                        this.f2158g.e(i3, RecyclerView.this.getNanoTime() - nanoTime);
                        d0Var = d0VarF2;
                    } else {
                        d0Var = d0VarL;
                    }
                }
                z3 = z2;
                if (z3 && !RecyclerView.this.r0.e() && d0Var.p(8192)) {
                    d0Var.F(0, 8192);
                    if (RecyclerView.this.r0.k) {
                        int iE = l.e(d0Var) | 4096;
                        RecyclerView recyclerView2 = RecyclerView.this;
                        RecyclerView.this.T0(d0Var, recyclerView2.W.t(recyclerView2.r0, d0Var, iE, d0Var.o()));
                    }
                }
                if (RecyclerView.this.r0.e() || !d0Var.s()) {
                    boolean zH = (d0Var.s() || d0Var.z() || d0Var.t()) ? H(d0Var, RecyclerView.this.n.m(i2), i2, j) : false;
                    layoutParams = d0Var.f2104b.getLayoutParams();
                    if (layoutParams == null) {
                        pVar = (p) RecyclerView.this.generateDefaultLayoutParams();
                        d0Var.f2104b.setLayoutParams(pVar);
                    } else if (RecyclerView.this.checkLayoutParams(layoutParams)) {
                        pVar = (p) layoutParams;
                    } else {
                        pVar = (p) RecyclerView.this.generateLayoutParams(layoutParams);
                        d0Var.f2104b.setLayoutParams(pVar);
                    }
                    pVar.f2142a = d0Var;
                    pVar.f2145d = !z3 && zH;
                    return d0Var;
                }
                d0Var.f2110h = i2;
                layoutParams = d0Var.f2104b.getLayoutParams();
                if (layoutParams == null) {
                    pVar = (p) RecyclerView.this.generateDefaultLayoutParams();
                    d0Var.f2104b.setLayoutParams(pVar);
                } else if (RecyclerView.this.checkLayoutParams(layoutParams)) {
                    pVar = (p) RecyclerView.this.generateLayoutParams(layoutParams);
                    d0Var.f2104b.setLayoutParams(pVar);
                } else {
                    pVar = (p) layoutParams;
                }
                pVar.f2142a = d0Var;
                pVar.f2145d = !z3 && zH;
                return d0Var;
            }
            d0VarL = null;
            if (d0VarL == null) {
                if (L(d0VarL)) {
                    if (!z) {
                        d0VarL.b(4);
                        if (d0VarL.w()) {
                            RecyclerView.this.removeDetachedView(d0VarL.f2104b, false);
                            d0VarL.K();
                        } else if (d0VarL.L()) {
                            d0VarL.e();
                        }
                        C(d0VarL);
                    }
                    d0VarL = null;
                } else {
                    z2 = true;
                }
            }
            if (d0VarL == null) {
                iM = RecyclerView.this.n.m(i2);
                if (iM >= 0) {
                }
                throw new IndexOutOfBoundsException("Inconsistency detected. Invalid item position " + i2 + "(offset:" + iM + ").state:" + RecyclerView.this.r0.b() + RecyclerView.this.P());
            }
            d0Var = d0VarL;
            z3 = z2;
            if (z3) {
                d0Var.F(0, 8192);
                if (RecyclerView.this.r0.k) {
                    int iE2 = l.e(d0Var) | 4096;
                    RecyclerView recyclerView3 = RecyclerView.this;
                    RecyclerView.this.T0(d0Var, recyclerView3.W.t(recyclerView3.r0, d0Var, iE2, d0Var.o()));
                }
            }
            if (RecyclerView.this.r0.e()) {
                if (d0Var.s()) {
                }
            } else {
                if (d0Var.s()) {
                }
            }
            layoutParams = d0Var.f2104b.getLayoutParams();
            if (layoutParams == null) {
                pVar = (p) RecyclerView.this.generateDefaultLayoutParams();
                d0Var.f2104b.setLayoutParams(pVar);
            } else if (RecyclerView.this.checkLayoutParams(layoutParams)) {
                pVar = (p) RecyclerView.this.generateLayoutParams(layoutParams);
                d0Var.f2104b.setLayoutParams(pVar);
            } else {
                pVar = (p) layoutParams;
            }
            pVar.f2142a = d0Var;
            pVar.f2145d = !z3 && zH;
            return d0Var;
        }

        void J(d0 d0Var) {
            if (d0Var.p) {
                this.f2153b.remove(d0Var);
            } else {
                this.f2152a.remove(d0Var);
            }
            d0Var.o = null;
            d0Var.p = false;
            d0Var.e();
        }

        void K() {
            o oVar = RecyclerView.this.w;
            this.f2157f = this.f2156e + (oVar != null ? oVar.m : 0);
            for (int size = this.f2154c.size() - 1; size >= 0 && this.f2154c.size() > this.f2157f; size--) {
                A(size);
            }
        }

        boolean L(d0 d0Var) {
            if (d0Var.v()) {
                return RecyclerView.this.r0.e();
            }
            int i2 = d0Var.f2106d;
            if (i2 >= 0 && i2 < RecyclerView.this.v.g()) {
                if (RecyclerView.this.r0.e() || RecyclerView.this.v.i(d0Var.f2106d) == d0Var.l()) {
                    return !RecyclerView.this.v.k() || d0Var.k() == RecyclerView.this.v.h(d0Var.f2106d);
                }
                return false;
            }
            throw new IndexOutOfBoundsException("Inconsistency detected. Invalid view holder adapter position" + d0Var + RecyclerView.this.P());
        }

        void M(int i2, int i3) {
            int i4;
            int i5 = i3 + i2;
            for (int size = this.f2154c.size() - 1; size >= 0; size--) {
                d0 d0Var = this.f2154c.get(size);
                if (d0Var != null && (i4 = d0Var.f2106d) >= i2 && i4 < i5) {
                    d0Var.b(2);
                    A(size);
                }
            }
        }

        void a(d0 d0Var, boolean z) {
            RecyclerView.r(d0Var);
            View view = d0Var.f2104b;
            androidx.recyclerview.widget.p pVar = RecyclerView.this.y0;
            if (pVar != null) {
                b.g.l.d dVarN = pVar.n();
                b.g.l.b0.q0(view, dVarN instanceof androidx.recyclerview.widget.p.a ? ((androidx.recyclerview.widget.p.a) dVarN).n(view) : null);
            }
            if (z) {
                g(d0Var);
            }
            d0Var.s = null;
            i().i(d0Var);
        }

        public void c() {
            this.f2152a.clear();
            z();
        }

        void d() {
            int size = this.f2154c.size();
            for (int i2 = 0; i2 < size; i2++) {
                this.f2154c.get(i2).c();
            }
            int size2 = this.f2152a.size();
            for (int i3 = 0; i3 < size2; i3++) {
                this.f2152a.get(i3).c();
            }
            ArrayList<d0> arrayList = this.f2153b;
            if (arrayList != null) {
                int size3 = arrayList.size();
                for (int i4 = 0; i4 < size3; i4++) {
                    this.f2153b.get(i4).c();
                }
            }
        }

        void e() {
            this.f2152a.clear();
            ArrayList<d0> arrayList = this.f2153b;
            if (arrayList != null) {
                arrayList.clear();
            }
        }

        public int f(int i2) {
            if (i2 >= 0 && i2 < RecyclerView.this.r0.b()) {
                return !RecyclerView.this.r0.e() ? i2 : RecyclerView.this.n.m(i2);
            }
            throw new IndexOutOfBoundsException("invalid position " + i2 + ". State item count is " + RecyclerView.this.r0.b() + RecyclerView.this.P());
        }

        void g(d0 d0Var) {
            w wVar = RecyclerView.this.x;
            if (wVar != null) {
                wVar.a(d0Var);
            }
            g gVar = RecyclerView.this.v;
            if (gVar != null) {
                gVar.z(d0Var);
            }
            RecyclerView recyclerView = RecyclerView.this;
            if (recyclerView.r0 != null) {
                recyclerView.p.q(d0Var);
            }
        }

        d0 h(int i2) {
            int size;
            int iM;
            ArrayList<d0> arrayList = this.f2153b;
            if (arrayList != null && (size = arrayList.size()) != 0) {
                for (int i3 = 0; i3 < size; i3++) {
                    d0 d0Var = this.f2153b.get(i3);
                    if (!d0Var.L() && d0Var.m() == i2) {
                        d0Var.b(32);
                        return d0Var;
                    }
                }
                if (RecyclerView.this.v.k() && (iM = RecyclerView.this.n.m(i2)) > 0 && iM < RecyclerView.this.v.g()) {
                    long jH = RecyclerView.this.v.h(iM);
                    for (int i4 = 0; i4 < size; i4++) {
                        d0 d0Var2 = this.f2153b.get(i4);
                        if (!d0Var2.L() && d0Var2.k() == jH) {
                            d0Var2.b(32);
                            return d0Var2;
                        }
                    }
                }
            }
            return null;
        }

        u i() {
            if (this.f2158g == null) {
                this.f2158g = new u();
            }
            return this.f2158g;
        }

        int j() {
            return this.f2152a.size();
        }

        public List<d0> k() {
            return this.f2155d;
        }

        d0 l(long j, int i2, boolean z) {
            for (int size = this.f2152a.size() - 1; size >= 0; size--) {
                d0 d0Var = this.f2152a.get(size);
                if (d0Var.k() == j && !d0Var.L()) {
                    if (i2 == d0Var.l()) {
                        d0Var.b(32);
                        if (d0Var.v() && !RecyclerView.this.r0.e()) {
                            d0Var.F(2, 14);
                        }
                        return d0Var;
                    }
                    if (!z) {
                        this.f2152a.remove(size);
                        RecyclerView.this.removeDetachedView(d0Var.f2104b, false);
                        y(d0Var.f2104b);
                    }
                }
            }
            int size2 = this.f2154c.size();
            while (true) {
                size2--;
                if (size2 < 0) {
                    return null;
                }
                d0 d0Var2 = this.f2154c.get(size2);
                if (d0Var2.k() == j && !d0Var2.r()) {
                    if (i2 == d0Var2.l()) {
                        if (!z) {
                            this.f2154c.remove(size2);
                        }
                        return d0Var2;
                    }
                    if (!z) {
                        A(size2);
                        return null;
                    }
                }
            }
        }

        d0 m(int i2, boolean z) {
            View viewE;
            int size = this.f2152a.size();
            for (int i3 = 0; i3 < size; i3++) {
                d0 d0Var = this.f2152a.get(i3);
                if (!d0Var.L() && d0Var.m() == i2 && !d0Var.t() && (RecyclerView.this.r0.f2092h || !d0Var.v())) {
                    d0Var.b(32);
                    return d0Var;
                }
            }
            if (z || (viewE = RecyclerView.this.o.e(i2)) == null) {
                int size2 = this.f2154c.size();
                for (int i4 = 0; i4 < size2; i4++) {
                    d0 d0Var2 = this.f2154c.get(i4);
                    if (!d0Var2.t() && d0Var2.m() == i2 && !d0Var2.r()) {
                        if (!z) {
                            this.f2154c.remove(i4);
                        }
                        return d0Var2;
                    }
                }
                return null;
            }
            d0 d0VarG0 = RecyclerView.g0(viewE);
            RecyclerView.this.o.s(viewE);
            int iM = RecyclerView.this.o.m(viewE);
            if (iM != -1) {
                RecyclerView.this.o.d(iM);
                D(viewE);
                d0VarG0.b(8224);
                return d0VarG0;
            }
            throw new IllegalStateException("layout index should not be -1 after unhiding a view:" + d0VarG0 + RecyclerView.this.P());
        }

        View n(int i2) {
            return this.f2152a.get(i2).f2104b;
        }

        public View o(int i2) {
            return p(i2, false);
        }

        View p(int i2, boolean z) {
            return I(i2, z, Long.MAX_VALUE).f2104b;
        }

        void s() {
            int size = this.f2154c.size();
            for (int i2 = 0; i2 < size; i2++) {
                p pVar = (p) this.f2154c.get(i2).f2104b.getLayoutParams();
                if (pVar != null) {
                    pVar.f2144c = true;
                }
            }
        }

        void t() {
            int size = this.f2154c.size();
            for (int i2 = 0; i2 < size; i2++) {
                d0 d0Var = this.f2154c.get(i2);
                if (d0Var != null) {
                    d0Var.b(6);
                    d0Var.a(null);
                }
            }
            g gVar = RecyclerView.this.v;
            if (gVar == null || !gVar.k()) {
                z();
            }
        }

        void u(int i2, int i3) {
            int size = this.f2154c.size();
            for (int i4 = 0; i4 < size; i4++) {
                d0 d0Var = this.f2154c.get(i4);
                if (d0Var != null && d0Var.f2106d >= i2) {
                    d0Var.A(i3, true);
                }
            }
        }

        void v(int i2, int i3) {
            int i4;
            int i5;
            int i6;
            int i7;
            if (i2 < i3) {
                i4 = -1;
                i6 = i2;
                i5 = i3;
            } else {
                i4 = 1;
                i5 = i2;
                i6 = i3;
            }
            int size = this.f2154c.size();
            for (int i8 = 0; i8 < size; i8++) {
                d0 d0Var = this.f2154c.get(i8);
                if (d0Var != null && (i7 = d0Var.f2106d) >= i6 && i7 <= i5) {
                    if (i7 == i2) {
                        d0Var.A(i3 - i2, false);
                    } else {
                        d0Var.A(i4, false);
                    }
                }
            }
        }

        void w(int i2, int i3, boolean z) {
            int i4 = i2 + i3;
            for (int size = this.f2154c.size() - 1; size >= 0; size--) {
                d0 d0Var = this.f2154c.get(size);
                if (d0Var != null) {
                    int i5 = d0Var.f2106d;
                    if (i5 >= i4) {
                        d0Var.A(-i3, z);
                    } else if (i5 >= i2) {
                        d0Var.b(8);
                        A(size);
                    }
                }
            }
        }

        void x(g gVar, g gVar2, boolean z) {
            c();
            i().h(gVar, gVar2, z);
        }

        void y(View view) {
            d0 d0VarG0 = RecyclerView.g0(view);
            d0VarG0.o = null;
            d0VarG0.p = false;
            d0VarG0.e();
            C(d0VarG0);
        }

        void z() {
            for (int size = this.f2154c.size() - 1; size >= 0; size--) {
                A(size);
            }
            this.f2154c.clear();
            if (RecyclerView.f2080f) {
                RecyclerView.this.q0.b();
            }
        }
    }

    public interface w {
        void a(d0 d0Var);
    }

    private class x extends i {
        x() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void a() {
            RecyclerView.this.o(null);
            RecyclerView recyclerView = RecyclerView.this;
            recyclerView.r0.f2091g = true;
            recyclerView.R0(true);
            if (RecyclerView.this.n.p()) {
                return;
            }
            RecyclerView.this.requestLayout();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void c(int i2, int i3, Object obj) {
            RecyclerView.this.o(null);
            if (RecyclerView.this.n.r(i2, i3, obj)) {
                g();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void d(int i2, int i3) {
            RecyclerView.this.o(null);
            if (RecyclerView.this.n.s(i2, i3)) {
                g();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void e(int i2, int i3, int i4) {
            RecyclerView.this.o(null);
            if (RecyclerView.this.n.t(i2, i3, i4)) {
                g();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void f(int i2, int i3) {
            RecyclerView.this.o(null);
            if (RecyclerView.this.n.u(i2, i3)) {
                g();
            }
        }

        void g() {
            if (RecyclerView.f2079e) {
                RecyclerView recyclerView = RecyclerView.this;
                if (recyclerView.C && recyclerView.B) {
                    b.g.l.b0.i0(recyclerView, recyclerView.r);
                    return;
                }
            }
            RecyclerView recyclerView2 = RecyclerView.this;
            recyclerView2.K = true;
            recyclerView2.requestLayout();
        }
    }

    public static abstract class z {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private RecyclerView f2164b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private o f2165c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private boolean f2166d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private boolean f2167e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private View f2168f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private boolean f2170h;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f2163a = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final a f2169g = new a(0, 0);

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private int f2171a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private int f2172b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            private int f2173c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            private int f2174d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            private Interpolator f2175e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            private boolean f2176f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            private int f2177g;

            public a(int i2, int i3) {
                this(i2, i3, Integer.MIN_VALUE, null);
            }

            private void e() {
                if (this.f2175e != null && this.f2173c < 1) {
                    throw new IllegalStateException("If you provide an interpolator, you must set a positive duration");
                }
                if (this.f2173c < 1) {
                    throw new IllegalStateException("Scroll duration must be a positive number");
                }
            }

            boolean a() {
                return this.f2174d >= 0;
            }

            public void b(int i2) {
                this.f2174d = i2;
            }

            void c(RecyclerView recyclerView) {
                int i2 = this.f2174d;
                if (i2 >= 0) {
                    this.f2174d = -1;
                    recyclerView.y0(i2);
                    this.f2176f = false;
                } else {
                    if (!this.f2176f) {
                        this.f2177g = 0;
                        return;
                    }
                    e();
                    recyclerView.o0.f(this.f2171a, this.f2172b, this.f2173c, this.f2175e);
                    int i3 = this.f2177g + 1;
                    this.f2177g = i3;
                    if (i3 > 10) {
                        Log.e("RecyclerView", "Smooth Scroll action is being updated too frequently. Make sure you are not changing it unless necessary");
                    }
                    this.f2176f = false;
                }
            }

            public void d(int i2, int i3, int i4, Interpolator interpolator) {
                this.f2171a = i2;
                this.f2172b = i3;
                this.f2173c = i4;
                this.f2175e = interpolator;
                this.f2176f = true;
            }

            public a(int i2, int i3, int i4, Interpolator interpolator) {
                this.f2174d = -1;
                this.f2176f = false;
                this.f2177g = 0;
                this.f2171a = i2;
                this.f2172b = i3;
                this.f2173c = i4;
                this.f2175e = interpolator;
            }
        }

        public interface b {
            PointF a(int i2);
        }

        public PointF a(int i2) {
            Object objE = e();
            if (objE instanceof b) {
                return ((b) objE).a(i2);
            }
            Log.w("RecyclerView", "You should override computeScrollVectorForPosition when the LayoutManager does not implement " + b.class.getCanonicalName());
            return null;
        }

        public View b(int i2) {
            return this.f2164b.w.C(i2);
        }

        public int c() {
            return this.f2164b.w.J();
        }

        public int d(View view) {
            return this.f2164b.e0(view);
        }

        public o e() {
            return this.f2165c;
        }

        public int f() {
            return this.f2163a;
        }

        public boolean g() {
            return this.f2166d;
        }

        public boolean h() {
            return this.f2167e;
        }

        protected void i(PointF pointF) {
            float f2 = pointF.x;
            float f3 = pointF.y;
            float fSqrt = (float) Math.sqrt((f2 * f2) + (f3 * f3));
            pointF.x /= fSqrt;
            pointF.y /= fSqrt;
        }

        void j(int i2, int i3) {
            PointF pointFA;
            RecyclerView recyclerView = this.f2164b;
            if (this.f2163a == -1 || recyclerView == null) {
                r();
            }
            if (this.f2166d && this.f2168f == null && this.f2165c != null && (pointFA = a(this.f2163a)) != null) {
                float f2 = pointFA.x;
                if (f2 != 0.0f || pointFA.y != 0.0f) {
                    recyclerView.i1((int) Math.signum(f2), (int) Math.signum(pointFA.y), null);
                }
            }
            this.f2166d = false;
            View view = this.f2168f;
            if (view != null) {
                if (d(view) == this.f2163a) {
                    o(this.f2168f, recyclerView.r0, this.f2169g);
                    this.f2169g.c(recyclerView);
                    r();
                } else {
                    Log.e("RecyclerView", "Passed over target position while smooth scrolling.");
                    this.f2168f = null;
                }
            }
            if (this.f2167e) {
                l(i2, i3, recyclerView.r0, this.f2169g);
                boolean zA = this.f2169g.a();
                this.f2169g.c(recyclerView);
                if (zA && this.f2167e) {
                    this.f2166d = true;
                    recyclerView.o0.e();
                }
            }
        }

        protected void k(View view) {
            if (d(view) == f()) {
                this.f2168f = view;
            }
        }

        protected abstract void l(int i2, int i3, a0 a0Var, a aVar);

        protected abstract void m();

        protected abstract void n();

        protected abstract void o(View view, a0 a0Var, a aVar);

        public void p(int i2) {
            this.f2163a = i2;
        }

        void q(RecyclerView recyclerView, o oVar) {
            recyclerView.o0.g();
            if (this.f2170h) {
                Log.w("RecyclerView", "An instance of " + getClass().getSimpleName() + " was started more than once. Each instance of" + getClass().getSimpleName() + " is intended to only be used once. You should create a new instance for each use.");
            }
            this.f2164b = recyclerView;
            this.f2165c = oVar;
            int i2 = this.f2163a;
            if (i2 == -1) {
                throw new IllegalArgumentException("Invalid target position");
            }
            recyclerView.r0.f2085a = i2;
            this.f2167e = true;
            this.f2166d = true;
            this.f2168f = b(f());
            m();
            this.f2164b.o0.e();
            this.f2170h = true;
        }

        protected final void r() {
            if (this.f2167e) {
                this.f2167e = false;
                n();
                this.f2164b.r0.f2085a = -1;
                this.f2168f = null;
                this.f2163a = -1;
                this.f2166d = false;
                this.f2165c.f1(this);
                this.f2165c = null;
                this.f2164b = null;
            }
        }
    }

    static {
        int i2 = Build.VERSION.SDK_INT;
        f2077c = i2 == 18 || i2 == 19 || i2 == 20;
        f2078d = i2 >= 23;
        f2079e = i2 >= 16;
        f2080f = i2 >= 21;
        f2081g = i2 <= 15;
        f2082h = i2 <= 15;
        Class<?> cls = Integer.TYPE;
        f2083i = new Class[]{Context.class, AttributeSet.class, cls, cls};
        j = new c();
    }

    public RecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.q.a.f3438a);
    }

    private void A() {
        int i2 = this.J;
        this.J = 0;
        if (i2 == 0 || !v0()) {
            return;
        }
        AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain();
        accessibilityEventObtain.setEventType(2048);
        b.g.l.k0.b.b(accessibilityEventObtain, i2);
        sendAccessibilityEventUnchecked(accessibilityEventObtain);
    }

    private void C() {
        this.r0.a(1);
        Q(this.r0);
        this.r0.j = false;
        s1();
        this.p.f();
        I0();
        Q0();
        f1();
        a0 a0Var = this.r0;
        a0Var.f2093i = a0Var.k && this.v0;
        this.v0 = false;
        this.u0 = false;
        a0Var.f2092h = a0Var.l;
        a0Var.f2090f = this.v.g();
        U(this.A0);
        if (this.r0.k) {
            int iG = this.o.g();
            for (int i2 = 0; i2 < iG; i2++) {
                d0 d0VarG0 = g0(this.o.f(i2));
                if (!d0VarG0.J() && (!d0VarG0.t() || this.v.k())) {
                    this.p.e(d0VarG0, this.W.t(this.r0, d0VarG0, l.e(d0VarG0), d0VarG0.o()));
                    if (this.r0.f2093i && d0VarG0.y() && !d0VarG0.v() && !d0VarG0.J() && !d0VarG0.t()) {
                        this.p.c(c0(d0VarG0), d0VarG0);
                    }
                }
            }
        }
        if (this.r0.l) {
            g1();
            a0 a0Var2 = this.r0;
            boolean z2 = a0Var2.f2091g;
            a0Var2.f2091g = false;
            this.w.X0(this.l, a0Var2);
            this.r0.f2091g = z2;
            for (int i3 = 0; i3 < this.o.g(); i3++) {
                d0 d0VarG1 = g0(this.o.f(i3));
                if (!d0VarG1.J() && !this.p.i(d0VarG1)) {
                    int iE = l.e(d0VarG1);
                    boolean zP = d0VarG1.p(8192);
                    if (!zP) {
                        iE |= 4096;
                    }
                    l.c cVarT = this.W.t(this.r0, d0VarG1, iE, d0VarG1.o());
                    if (zP) {
                        T0(d0VarG1, cVarT);
                    } else {
                        this.p.a(d0VarG1, cVarT);
                    }
                }
            }
            s();
        } else {
            s();
        }
        J0();
        u1(false);
        this.r0.f2089e = 2;
    }

    private void D() {
        s1();
        I0();
        this.r0.a(6);
        this.n.j();
        this.r0.f2090f = this.v.g();
        a0 a0Var = this.r0;
        a0Var.f2088d = 0;
        a0Var.f2092h = false;
        this.w.X0(this.l, a0Var);
        a0 a0Var2 = this.r0;
        a0Var2.f2091g = false;
        this.m = null;
        a0Var2.k = a0Var2.k && this.W != null;
        a0Var2.f2089e = 4;
        J0();
        u1(false);
    }

    private void E() {
        this.r0.a(4);
        s1();
        I0();
        a0 a0Var = this.r0;
        a0Var.f2089e = 1;
        if (a0Var.k) {
            for (int iG = this.o.g() - 1; iG >= 0; iG--) {
                d0 d0VarG0 = g0(this.o.f(iG));
                if (!d0VarG0.J()) {
                    long jC0 = c0(d0VarG0);
                    l.c cVarS = this.W.s(this.r0, d0VarG0);
                    d0 d0VarG = this.p.g(jC0);
                    if (d0VarG == null || d0VarG.J()) {
                        this.p.d(d0VarG0, cVarS);
                    } else {
                        boolean zH = this.p.h(d0VarG);
                        boolean zH2 = this.p.h(d0VarG0);
                        if (zH && d0VarG == d0VarG0) {
                            this.p.d(d0VarG0, cVarS);
                        } else {
                            l.c cVarN = this.p.n(d0VarG);
                            this.p.d(d0VarG0, cVarS);
                            l.c cVarM = this.p.m(d0VarG0);
                            if (cVarN == null) {
                                m0(jC0, d0VarG0, d0VarG);
                            } else {
                                m(d0VarG, d0VarG0, cVarN, cVarM, zH, zH2);
                            }
                        }
                    }
                }
            }
            this.p.o(this.H0);
        }
        this.w.l1(this.l);
        a0 a0Var2 = this.r0;
        a0Var2.f2087c = a0Var2.f2090f;
        this.N = false;
        this.O = false;
        a0Var2.k = false;
        a0Var2.l = false;
        this.w.f2134h = false;
        ArrayList<d0> arrayList = this.l.f2153b;
        if (arrayList != null) {
            arrayList.clear();
        }
        o oVar = this.w;
        if (oVar.n) {
            oVar.m = 0;
            oVar.n = false;
            this.l.K();
        }
        this.w.Y0(this.r0);
        J0();
        u1(false);
        this.p.f();
        int[] iArr = this.A0;
        if (x(iArr[0], iArr[1])) {
            I(0, 0);
        }
        U0();
        d1();
    }

    private boolean K(MotionEvent motionEvent) {
        s sVar = this.A;
        if (sVar == null) {
            if (motionEvent.getAction() == 0) {
                return false;
            }
            return T(motionEvent);
        }
        sVar.b(this, motionEvent);
        int action = motionEvent.getAction();
        if (action == 3 || action == 1) {
            this.A = null;
        }
        return true;
    }

    private void L0(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.b0) {
            int i2 = actionIndex == 0 ? 1 : 0;
            this.b0 = motionEvent.getPointerId(i2);
            int x2 = (int) (motionEvent.getX(i2) + 0.5f);
            this.f0 = x2;
            this.d0 = x2;
            int y2 = (int) (motionEvent.getY(i2) + 0.5f);
            this.g0 = y2;
            this.e0 = y2;
        }
    }

    private boolean P0() {
        return this.W != null && this.w.L1();
    }

    private void Q0() {
        boolean z2;
        if (this.N) {
            this.n.y();
            if (this.O) {
                this.w.S0(this);
            }
        }
        if (P0()) {
            this.n.w();
        } else {
            this.n.j();
        }
        boolean z3 = false;
        boolean z4 = this.u0 || this.v0;
        this.r0.k = this.E && this.W != null && ((z2 = this.N) || z4 || this.w.f2134h) && (!z2 || this.v.k());
        a0 a0Var = this.r0;
        if (a0Var.k && z4 && !this.N && P0()) {
            z3 = true;
        }
        a0Var.l = z3;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0040  */
    /* JADX WARN: Code duplicated, block: B:13:0x0056  */
    /* JADX WARN: Code duplicated, block: B:15:0x005a  */
    /* JADX WARN: Code duplicated, block: B:16:0x0071  */
    private void S0(float f2, float f3, float f4, float f5) {
        boolean z2;
        boolean z3 = true;
        if (f3 >= 0.0f) {
            if (f3 > 0.0f) {
                N();
                androidx.core.widget.e.c(this.U, f3 / getWidth(), f4 / getHeight());
            } else {
                z2 = false;
            }
            if (f5 < 0.0f) {
                O();
                androidx.core.widget.e.c(this.T, (-f5) / getHeight(), f2 / getWidth());
            } else if (f5 > 0.0f) {
                L();
                androidx.core.widget.e.c(this.V, f5 / getHeight(), 1.0f - (f2 / getWidth()));
            } else {
                z3 = z2;
            }
            if (z3 && f3 == 0.0f && f5 == 0.0f) {
                return;
            }
            b.g.l.b0.h0(this);
        }
        M();
        androidx.core.widget.e.c(this.S, (-f3) / getWidth(), 1.0f - (f4 / getHeight()));
        z2 = true;
        if (f5 < 0.0f) {
            O();
            androidx.core.widget.e.c(this.T, (-f5) / getHeight(), f2 / getWidth());
        } else if (f5 > 0.0f) {
            L();
            androidx.core.widget.e.c(this.V, f5 / getHeight(), 1.0f - (f2 / getWidth()));
        } else {
            z3 = z2;
        }
        if (z3) {
        }
        b.g.l.b0.h0(this);
    }

    private boolean T(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        int size = this.z.size();
        for (int i2 = 0; i2 < size; i2++) {
            s sVar = this.z.get(i2);
            if (sVar.a(this, motionEvent) && action != 3) {
                this.A = sVar;
                return true;
            }
        }
        return false;
    }

    private void U(int[] iArr) {
        int iG = this.o.g();
        if (iG == 0) {
            iArr[0] = -1;
            iArr[1] = -1;
            return;
        }
        int i2 = Integer.MAX_VALUE;
        int i3 = Integer.MIN_VALUE;
        for (int i4 = 0; i4 < iG; i4++) {
            d0 d0VarG0 = g0(this.o.f(i4));
            if (!d0VarG0.J()) {
                int iM = d0VarG0.m();
                if (iM < i2) {
                    i2 = iM;
                }
                if (iM > i3) {
                    i3 = iM;
                }
            }
        }
        iArr[0] = i2;
        iArr[1] = i3;
    }

    private void U0() {
        View viewFindViewById;
        if (!this.n0 || this.v == null || !hasFocus() || getDescendantFocusability() == 393216) {
            return;
        }
        if (getDescendantFocusability() == 131072 && isFocused()) {
            return;
        }
        if (!isFocused()) {
            View focusedChild = getFocusedChild();
            if (!f2082h || (focusedChild.getParent() != null && focusedChild.hasFocus())) {
                if (!this.o.n(focusedChild)) {
                    return;
                }
            } else if (this.o.g() == 0) {
                requestFocus();
                return;
            }
        }
        View viewW = null;
        d0 d0VarY = (this.r0.n == -1 || !this.v.k()) ? null : Y(this.r0.n);
        if (d0VarY != null && !this.o.n(d0VarY.f2104b) && d0VarY.f2104b.hasFocusable()) {
            viewW = d0VarY.f2104b;
        } else if (this.o.g() > 0) {
            viewW = W();
        }
        if (viewW != null) {
            int i2 = this.r0.o;
            if (i2 != -1 && (viewFindViewById = viewW.findViewById(i2)) != null && viewFindViewById.isFocusable()) {
                viewW = viewFindViewById;
            }
            viewW.requestFocus();
        }
    }

    static RecyclerView V(View view) {
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        if (view instanceof RecyclerView) {
            return (RecyclerView) view;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            RecyclerView recyclerViewV = V(viewGroup.getChildAt(i2));
            if (recyclerViewV != null) {
                return recyclerViewV;
            }
        }
        return null;
    }

    private void V0() {
        boolean zIsFinished;
        EdgeEffect edgeEffect = this.S;
        if (edgeEffect != null) {
            edgeEffect.onRelease();
            zIsFinished = this.S.isFinished();
        } else {
            zIsFinished = false;
        }
        EdgeEffect edgeEffect2 = this.T;
        if (edgeEffect2 != null) {
            edgeEffect2.onRelease();
            zIsFinished |= this.T.isFinished();
        }
        EdgeEffect edgeEffect3 = this.U;
        if (edgeEffect3 != null) {
            edgeEffect3.onRelease();
            zIsFinished |= this.U.isFinished();
        }
        EdgeEffect edgeEffect4 = this.V;
        if (edgeEffect4 != null) {
            edgeEffect4.onRelease();
            zIsFinished |= this.V.isFinished();
        }
        if (zIsFinished) {
            b.g.l.b0.h0(this);
        }
    }

    private View W() {
        d0 d0VarX;
        a0 a0Var = this.r0;
        int i2 = a0Var.m;
        if (i2 == -1) {
            i2 = 0;
        }
        int iB = a0Var.b();
        for (int i3 = i2; i3 < iB; i3++) {
            d0 d0VarX2 = X(i3);
            if (d0VarX2 == null) {
                break;
            }
            if (d0VarX2.f2104b.hasFocusable()) {
                return d0VarX2.f2104b;
            }
        }
        int iMin = Math.min(iB, i2);
        do {
            iMin--;
            if (iMin < 0 || (d0VarX = X(iMin)) == null) {
                return null;
            }
        } while (!d0VarX.f2104b.hasFocusable());
        return d0VarX.f2104b;
    }

    private void c1(View view, View view2) {
        View view3 = view2 != null ? view2 : view;
        this.s.set(0, 0, view3.getWidth(), view3.getHeight());
        ViewGroup.LayoutParams layoutParams = view3.getLayoutParams();
        if (layoutParams instanceof p) {
            p pVar = (p) layoutParams;
            if (!pVar.f2144c) {
                Rect rect = pVar.f2143b;
                Rect rect2 = this.s;
                rect2.left -= rect.left;
                rect2.right += rect.right;
                rect2.top -= rect.top;
                rect2.bottom += rect.bottom;
            }
        }
        if (view2 != null) {
            offsetDescendantRectToMyCoords(view2, this.s);
            offsetRectIntoDescendantCoords(view, this.s);
        }
        this.w.s1(this, view, this.s, !this.E, view2 == null);
    }

    private void d1() {
        a0 a0Var = this.r0;
        a0Var.n = -1L;
        a0Var.m = -1;
        a0Var.o = -1;
    }

    private void e1() {
        VelocityTracker velocityTracker = this.c0;
        if (velocityTracker != null) {
            velocityTracker.clear();
        }
        v1(0);
        V0();
    }

    private void f1() {
        int iJ;
        View focusedChild = (this.n0 && hasFocus() && this.v != null) ? getFocusedChild() : null;
        d0 d0VarS = focusedChild != null ? S(focusedChild) : null;
        if (d0VarS == null) {
            d1();
            return;
        }
        this.r0.n = this.v.k() ? d0VarS.k() : -1L;
        a0 a0Var = this.r0;
        if (this.N) {
            iJ = -1;
        } else {
            iJ = d0VarS.v() ? d0VarS.f2107e : d0VarS.j();
        }
        a0Var.m = iJ;
        this.r0.o = j0(d0VarS.f2104b);
    }

    private void g(d0 d0Var) {
        View view = d0Var.f2104b;
        boolean z2 = view.getParent() == this;
        this.l.J(f0(view));
        if (d0Var.x()) {
            this.o.c(view, -1, view.getLayoutParams(), true);
        } else if (z2) {
            this.o.k(view);
        } else {
            this.o.b(view, true);
        }
    }

    static d0 g0(View view) {
        if (view == null) {
            return null;
        }
        return ((p) view.getLayoutParams()).f2142a;
    }

    private b.g.l.q getScrollingChildHelper() {
        if (this.B0 == null) {
            this.B0 = new b.g.l.q(this);
        }
        return this.B0;
    }

    static void i0(View view, Rect rect) {
        p pVar = (p) view.getLayoutParams();
        Rect rect2 = pVar.f2143b;
        rect.set((view.getLeft() - rect2.left) - ((ViewGroup.MarginLayoutParams) pVar).leftMargin, (view.getTop() - rect2.top) - ((ViewGroup.MarginLayoutParams) pVar).topMargin, view.getRight() + rect2.right + ((ViewGroup.MarginLayoutParams) pVar).rightMargin, view.getBottom() + rect2.bottom + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin);
    }

    private int j0(View view) {
        int id = view.getId();
        while (!view.isFocused() && (view instanceof ViewGroup) && view.hasFocus()) {
            view = ((ViewGroup) view).getFocusedChild();
            if (view.getId() != -1) {
                id = view.getId();
            }
        }
        return id;
    }

    private String k0(Context context, String str) {
        if (str.charAt(0) == '.') {
            return context.getPackageName() + str;
        }
        if (str.contains(".")) {
            return str;
        }
        return RecyclerView.class.getPackage().getName() + '.' + str;
    }

    private void k1(g gVar, boolean z2, boolean z3) {
        g gVar2 = this.v;
        if (gVar2 != null) {
            gVar2.C(this.k);
            this.v.v(this);
        }
        if (!z2 || z3) {
            W0();
        }
        this.n.y();
        g gVar3 = this.v;
        this.v = gVar;
        if (gVar != null) {
            gVar.A(this.k);
            gVar.r(this);
        }
        o oVar = this.w;
        if (oVar != null) {
            oVar.E0(gVar3, this.v);
        }
        this.l.x(gVar3, this.v, z2);
        this.r0.f2091g = true;
    }

    private void m(d0 d0Var, d0 d0Var2, l.c cVar, l.c cVar2, boolean z2, boolean z3) {
        d0Var.G(false);
        if (z2) {
            g(d0Var);
        }
        if (d0Var != d0Var2) {
            if (z3) {
                g(d0Var2);
            }
            d0Var.f2111i = d0Var2;
            g(d0Var);
            this.l.J(d0Var);
            d0Var2.G(false);
            d0Var2.j = d0Var;
        }
        if (this.W.b(d0Var, d0Var2, cVar, cVar2)) {
            O0();
        }
    }

    private void m0(long j2, d0 d0Var, d0 d0Var2) {
        int iG = this.o.g();
        for (int i2 = 0; i2 < iG; i2++) {
            d0 d0VarG0 = g0(this.o.f(i2));
            if (d0VarG0 != d0Var && c0(d0VarG0) == j2) {
                g gVar = this.v;
                if (gVar == null || !gVar.k()) {
                    throw new IllegalStateException("Two different ViewHolders have the same change ID. This might happen due to inconsistent Adapter update events or if the LayoutManager lays out the same View multiple times.\n ViewHolder 1:" + d0VarG0 + " \n View Holder 2:" + d0Var + P());
                }
                throw new IllegalStateException("Two different ViewHolders have the same stable ID. Stable IDs in your adapter MUST BE unique and SHOULD NOT change.\n ViewHolder 1:" + d0VarG0 + " \n View Holder 2:" + d0Var + P());
            }
        }
        Log.e("RecyclerView", "Problem while matching changed view holders with the newones. The pre-layout information for the change holder " + d0Var2 + " cannot be found but it is necessary for " + d0Var + P());
    }

    private boolean o0() {
        int iG = this.o.g();
        for (int i2 = 0; i2 < iG; i2++) {
            d0 d0VarG0 = g0(this.o.f(i2));
            if (d0VarG0 != null && !d0VarG0.J() && d0VarG0.y()) {
                return true;
            }
        }
        return false;
    }

    private void q() {
        e1();
        setScrollState(0);
    }

    @SuppressLint({"InlinedApi"})
    private void q0() {
        if (b.g.l.b0.C(this) == 0) {
            b.g.l.b0.B0(this, 8);
        }
    }

    static void r(d0 d0Var) {
        WeakReference<RecyclerView> weakReference = d0Var.f2105c;
        if (weakReference != null) {
            RecyclerView recyclerView = weakReference.get();
            while (recyclerView != null) {
                if (recyclerView == d0Var.f2104b) {
                    return;
                }
                Object parent = recyclerView.getParent();
                recyclerView = parent instanceof View ? (View) parent : null;
            }
            d0Var.f2105c = null;
        }
    }

    private void r0() {
        this.o = new androidx.recyclerview.widget.d(new e());
    }

    private void v(Context context, String str, AttributeSet attributeSet, int i2, int i3) {
        Constructor constructor;
        if (str != null) {
            String strTrim = str.trim();
            if (strTrim.isEmpty()) {
                return;
            }
            String strK0 = k0(context, strTrim);
            try {
                Class<? extends U> clsAsSubclass = Class.forName(strK0, false, isInEditMode() ? getClass().getClassLoader() : context.getClassLoader()).asSubclass(o.class);
                Object[] objArr = null;
                try {
                    constructor = clsAsSubclass.getConstructor(f2083i);
                    objArr = new Object[]{context, attributeSet, Integer.valueOf(i2), Integer.valueOf(i3)};
                } catch (NoSuchMethodException e2) {
                    try {
                        constructor = clsAsSubclass.getConstructor(new Class[0]);
                    } catch (NoSuchMethodException e3) {
                        e3.initCause(e2);
                        throw new IllegalStateException(attributeSet.getPositionDescription() + ": Error creating LayoutManager " + strK0, e3);
                    }
                }
                constructor.setAccessible(true);
                setLayoutManager((o) constructor.newInstance(objArr));
            } catch (ClassCastException e4) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Class is not a LayoutManager " + strK0, e4);
            } catch (ClassNotFoundException e5) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Unable to find LayoutManager " + strK0, e5);
            } catch (IllegalAccessException e6) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Cannot access non-public constructor " + strK0, e6);
            } catch (InstantiationException e7) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Could not instantiate the LayoutManager: " + strK0, e7);
            } catch (InvocationTargetException e8) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Could not instantiate the LayoutManager: " + strK0, e8);
            }
        }
    }

    private boolean x(int i2, int i3) {
        U(this.A0);
        int[] iArr = this.A0;
        return (iArr[0] == i2 && iArr[1] == i3) ? false : true;
    }

    private boolean x0(View view, View view2, int i2) {
        int i3;
        if (view2 == null || view2 == this || R(view2) == null) {
            return false;
        }
        if (view == null || R(view) == null) {
            return true;
        }
        this.s.set(0, 0, view.getWidth(), view.getHeight());
        this.t.set(0, 0, view2.getWidth(), view2.getHeight());
        offsetDescendantRectToMyCoords(view, this.s);
        offsetDescendantRectToMyCoords(view2, this.t);
        byte b2 = -1;
        int i4 = this.w.Z() == 1 ? -1 : 1;
        Rect rect = this.s;
        int i5 = rect.left;
        Rect rect2 = this.t;
        int i6 = rect2.left;
        if ((i5 < i6 || rect.right <= i6) && rect.right < rect2.right) {
            i3 = 1;
        } else {
            int i7 = rect.right;
            int i8 = rect2.right;
            i3 = ((i7 > i8 || i5 >= i8) && i5 > i6) ? -1 : 0;
        }
        int i9 = rect.top;
        int i10 = rect2.top;
        if ((i9 < i10 || rect.bottom <= i10) && rect.bottom < rect2.bottom) {
            b2 = 1;
        } else {
            int i11 = rect.bottom;
            int i12 = rect2.bottom;
            if ((i11 <= i12 && i9 < i12) || i9 <= i10) {
                b2 = 0;
            }
        }
        if (i2 == 1) {
            return b2 < 0 || (b2 == 0 && i3 * i4 <= 0);
        }
        if (i2 == 2) {
            return b2 > 0 || (b2 == 0 && i3 * i4 >= 0);
        }
        if (i2 == 17) {
            return i3 < 0;
        }
        if (i2 == 33) {
            return b2 < 0;
        }
        if (i2 == 66) {
            return i3 > 0;
        }
        if (i2 == 130) {
            return b2 > 0;
        }
        throw new IllegalArgumentException("Invalid direction: " + i2 + P());
    }

    private void x1() {
        this.o0.g();
        o oVar = this.w;
        if (oVar != null) {
            oVar.K1();
        }
    }

    void A0() {
        int iJ = this.o.j();
        for (int i2 = 0; i2 < iJ; i2++) {
            d0 d0VarG0 = g0(this.o.i(i2));
            if (d0VarG0 != null && !d0VarG0.J()) {
                d0VarG0.b(6);
            }
        }
        z0();
        this.l.t();
    }

    void B() {
        if (this.v == null) {
            Log.e("RecyclerView", "No adapter attached; skipping layout");
            return;
        }
        if (this.w == null) {
            Log.e("RecyclerView", "No layout manager attached; skipping layout");
            return;
        }
        a0 a0Var = this.r0;
        a0Var.j = false;
        if (a0Var.f2089e == 1) {
            C();
            this.w.z1(this);
            D();
        } else if (!this.n.q() && this.w.o0() == getWidth() && this.w.W() == getHeight()) {
            this.w.z1(this);
        } else {
            this.w.z1(this);
            D();
        }
        E();
    }

    public void B0(int i2) {
        int iG = this.o.g();
        for (int i3 = 0; i3 < iG; i3++) {
            this.o.f(i3).offsetLeftAndRight(i2);
        }
    }

    public void C0(int i2) {
        int iG = this.o.g();
        for (int i3 = 0; i3 < iG; i3++) {
            this.o.f(i3).offsetTopAndBottom(i2);
        }
    }

    void D0(int i2, int i3) {
        int iJ = this.o.j();
        for (int i4 = 0; i4 < iJ; i4++) {
            d0 d0VarG0 = g0(this.o.i(i4));
            if (d0VarG0 != null && !d0VarG0.J() && d0VarG0.f2106d >= i2) {
                d0VarG0.A(i3, false);
                this.r0.f2091g = true;
            }
        }
        this.l.u(i2, i3);
        requestLayout();
    }

    void E0(int i2, int i3) {
        int i4;
        int i5;
        int i6;
        int i7;
        int iJ = this.o.j();
        if (i2 < i3) {
            i6 = -1;
            i5 = i2;
            i4 = i3;
        } else {
            i4 = i2;
            i5 = i3;
            i6 = 1;
        }
        for (int i8 = 0; i8 < iJ; i8++) {
            d0 d0VarG0 = g0(this.o.i(i8));
            if (d0VarG0 != null && (i7 = d0VarG0.f2106d) >= i5 && i7 <= i4) {
                if (i7 == i2) {
                    d0VarG0.A(i3 - i2, false);
                } else {
                    d0VarG0.A(i6, false);
                }
                this.r0.f2091g = true;
            }
        }
        this.l.v(i2, i3);
        requestLayout();
    }

    public boolean F(int i2, int i3, int[] iArr, int[] iArr2, int i4) {
        return getScrollingChildHelper().d(i2, i3, iArr, iArr2, i4);
    }

    void F0(int i2, int i3, boolean z2) {
        int i4 = i2 + i3;
        int iJ = this.o.j();
        for (int i5 = 0; i5 < iJ; i5++) {
            d0 d0VarG0 = g0(this.o.i(i5));
            if (d0VarG0 != null && !d0VarG0.J()) {
                int i6 = d0VarG0.f2106d;
                if (i6 >= i4) {
                    d0VarG0.A(-i3, z2);
                    this.r0.f2091g = true;
                } else if (i6 >= i2) {
                    d0VarG0.i(i2 - 1, -i3, z2);
                    this.r0.f2091g = true;
                }
            }
        }
        this.l.w(i2, i3, z2);
        requestLayout();
    }

    public final void G(int i2, int i3, int i4, int i5, int[] iArr, int i6, int[] iArr2) {
        getScrollingChildHelper().e(i2, i3, i4, i5, iArr, i6, iArr2);
    }

    public void G0(View view) {
    }

    void H(int i2) {
        o oVar = this.w;
        if (oVar != null) {
            oVar.e1(i2);
        }
        M0(i2);
        t tVar = this.s0;
        if (tVar != null) {
            tVar.a(this, i2);
        }
        List<t> list = this.t0;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.t0.get(size).a(this, i2);
            }
        }
    }

    public void H0(View view) {
    }

    void I(int i2, int i3) {
        this.Q++;
        int scrollX = getScrollX();
        int scrollY = getScrollY();
        onScrollChanged(scrollX, scrollY, scrollX - i2, scrollY - i3);
        N0(i2, i3);
        t tVar = this.s0;
        if (tVar != null) {
            tVar.b(this, i2, i3);
        }
        List<t> list = this.t0;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.t0.get(size).b(this, i2, i3);
            }
        }
        this.Q--;
    }

    void I0() {
        this.P++;
    }

    void J() {
        int i2;
        for (int size = this.F0.size() - 1; size >= 0; size--) {
            d0 d0Var = this.F0.get(size);
            if (d0Var.f2104b.getParent() == this && !d0Var.J() && (i2 = d0Var.r) != -1) {
                b.g.l.b0.A0(d0Var.f2104b, i2);
                d0Var.r = -1;
            }
        }
        this.F0.clear();
    }

    void J0() {
        K0(true);
    }

    void K0(boolean z2) {
        int i2 = this.P - 1;
        this.P = i2;
        if (i2 < 1) {
            this.P = 0;
            if (z2) {
                A();
                J();
            }
        }
    }

    void L() {
        if (this.V != null) {
            return;
        }
        EdgeEffect edgeEffectA = this.R.a(this, 3);
        this.V = edgeEffectA;
        if (this.q) {
            edgeEffectA.setSize((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight(), (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom());
        } else {
            edgeEffectA.setSize(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    void M() {
        if (this.S != null) {
            return;
        }
        EdgeEffect edgeEffectA = this.R.a(this, 0);
        this.S = edgeEffectA;
        if (this.q) {
            edgeEffectA.setSize((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom(), (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight());
        } else {
            edgeEffectA.setSize(getMeasuredHeight(), getMeasuredWidth());
        }
    }

    public void M0(int i2) {
    }

    void N() {
        if (this.U != null) {
            return;
        }
        EdgeEffect edgeEffectA = this.R.a(this, 2);
        this.U = edgeEffectA;
        if (this.q) {
            edgeEffectA.setSize((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom(), (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight());
        } else {
            edgeEffectA.setSize(getMeasuredHeight(), getMeasuredWidth());
        }
    }

    public void N0(int i2, int i3) {
    }

    void O() {
        if (this.T != null) {
            return;
        }
        EdgeEffect edgeEffectA = this.R.a(this, 1);
        this.T = edgeEffectA;
        if (this.q) {
            edgeEffectA.setSize((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight(), (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom());
        } else {
            edgeEffectA.setSize(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    void O0() {
        if (this.x0 || !this.B) {
            return;
        }
        b.g.l.b0.i0(this, this.G0);
        this.x0 = true;
    }

    String P() {
        return " " + super.toString() + ", adapter:" + this.v + ", layout:" + this.w + ", context:" + getContext();
    }

    final void Q(a0 a0Var) {
        if (getScrollState() != 2) {
            a0Var.p = 0;
            a0Var.q = 0;
        } else {
            OverScroller overScroller = this.o0.f2097d;
            a0Var.p = overScroller.getFinalX() - overScroller.getCurrX();
            a0Var.q = overScroller.getFinalY() - overScroller.getCurrY();
        }
    }

    public View R(View view) {
        ViewParent parent = view.getParent();
        while (parent != null && parent != this && (parent instanceof View)) {
            view = parent;
            parent = view.getParent();
        }
        if (parent == this) {
            return view;
        }
        return null;
    }

    void R0(boolean z2) {
        this.O = z2 | this.O;
        this.N = true;
        A0();
    }

    public d0 S(View view) {
        View viewR = R(view);
        if (viewR == null) {
            return null;
        }
        return f0(viewR);
    }

    void T0(d0 d0Var, l.c cVar) {
        d0Var.F(0, 8192);
        if (this.r0.f2093i && d0Var.y() && !d0Var.v() && !d0Var.J()) {
            this.p.c(c0(d0Var), d0Var);
        }
        this.p.e(d0Var, cVar);
    }

    void W0() {
        l lVar = this.W;
        if (lVar != null) {
            lVar.k();
        }
        o oVar = this.w;
        if (oVar != null) {
            oVar.k1(this.l);
            this.w.l1(this.l);
        }
        this.l.c();
    }

    public d0 X(int i2) {
        d0 d0Var = null;
        if (this.N) {
            return null;
        }
        int iJ = this.o.j();
        for (int i3 = 0; i3 < iJ; i3++) {
            d0 d0VarG0 = g0(this.o.i(i3));
            if (d0VarG0 != null && !d0VarG0.v() && b0(d0VarG0) == i2) {
                if (!this.o.n(d0VarG0.f2104b)) {
                    return d0VarG0;
                }
                d0Var = d0VarG0;
            }
        }
        return d0Var;
    }

    boolean X0(View view) {
        s1();
        boolean zR = this.o.r(view);
        if (zR) {
            d0 d0VarG0 = g0(view);
            this.l.J(d0VarG0);
            this.l.C(d0VarG0);
        }
        u1(!zR);
        return zR;
    }

    public d0 Y(long j2) {
        g gVar = this.v;
        d0 d0Var = null;
        if (gVar != null && gVar.k()) {
            int iJ = this.o.j();
            for (int i2 = 0; i2 < iJ; i2++) {
                d0 d0VarG0 = g0(this.o.i(i2));
                if (d0VarG0 != null && !d0VarG0.v() && d0VarG0.k() == j2) {
                    if (!this.o.n(d0VarG0.f2104b)) {
                        return d0VarG0;
                    }
                    d0Var = d0VarG0;
                }
            }
        }
        return d0Var;
    }

    public void Y0(n nVar) {
        o oVar = this.w;
        if (oVar != null) {
            oVar.g("Cannot remove item decoration during a scroll  or layout");
        }
        this.y.remove(nVar);
        if (this.y.isEmpty()) {
            setWillNotDraw(getOverScrollMode() == 2);
        }
        z0();
        requestLayout();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002a  */
    /* JADX WARN: Code duplicated, block: B:17:0x0034  */
    /* JADX WARN: Code duplicated, block: B:22:0x0036 A[SYNTHETIC] */
    d0 Z(int i2, boolean z2) {
        int iJ = this.o.j();
        d0 d0Var = null;
        for (int i3 = 0; i3 < iJ; i3++) {
            d0 d0VarG0 = g0(this.o.i(i3));
            if (d0VarG0 != null && !d0VarG0.v()) {
                if (z2) {
                    if (d0VarG0.f2106d != i2) {
                        continue;
                    } else {
                        if (this.o.n(d0VarG0.f2104b)) {
                            return d0VarG0;
                        }
                        d0Var = d0VarG0;
                    }
                } else if (d0VarG0.m() != i2) {
                    continue;
                } else {
                    if (this.o.n(d0VarG0.f2104b)) {
                        return d0VarG0;
                    }
                    d0Var = d0VarG0;
                }
            }
        }
        return d0Var;
    }

    public void Z0(s sVar) {
        this.z.remove(sVar);
        if (this.A == sVar) {
            this.A = null;
        }
    }

    void a(int i2, int i3) {
        if (i2 < 0) {
            M();
            if (this.S.isFinished()) {
                this.S.onAbsorb(-i2);
            }
        } else if (i2 > 0) {
            N();
            if (this.U.isFinished()) {
                this.U.onAbsorb(i2);
            }
        }
        if (i3 < 0) {
            O();
            if (this.T.isFinished()) {
                this.T.onAbsorb(-i3);
            }
        } else if (i3 > 0) {
            L();
            if (this.V.isFinished()) {
                this.V.onAbsorb(i3);
            }
        }
        if (i2 == 0 && i3 == 0) {
            return;
        }
        b.g.l.b0.h0(this);
    }

    public boolean a0(int i2, int i3) {
        o oVar = this.w;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot fling without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return false;
        }
        if (this.H) {
            return false;
        }
        boolean zK = oVar.k();
        boolean zL = this.w.l();
        if (!zK || Math.abs(i2) < this.j0) {
            i2 = 0;
        }
        if (!zL || Math.abs(i3) < this.j0) {
            i3 = 0;
        }
        if (i2 == 0 && i3 == 0) {
            return false;
        }
        float f2 = i2;
        float f3 = i3;
        if (!dispatchNestedPreFling(f2, f3)) {
            boolean z2 = zK || zL;
            dispatchNestedFling(f2, f3, z2);
            r rVar = this.i0;
            if (rVar != null && rVar.a(i2, i3)) {
                return true;
            }
            if (z2) {
                int i4 = zK ? 1 : 0;
                if (zL) {
                    i4 |= 2;
                }
                t1(i4, 1);
                int i5 = this.k0;
                int iMax = Math.max(-i5, Math.min(i2, i5));
                int i6 = this.k0;
                this.o0.c(iMax, Math.max(-i6, Math.min(i3, i6)));
                return true;
            }
        }
        return false;
    }

    public void a1(t tVar) {
        List<t> list = this.t0;
        if (list != null) {
            list.remove(tVar);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void addFocusables(ArrayList<View> arrayList, int i2, int i3) {
        o oVar = this.w;
        if (oVar == null || !oVar.F0(this, arrayList, i2, i3)) {
            super.addFocusables(arrayList, i2, i3);
        }
    }

    int b0(d0 d0Var) {
        if (d0Var.p(524) || !d0Var.s()) {
            return -1;
        }
        return this.n.e(d0Var.f2106d);
    }

    void b1() {
        d0 d0Var;
        int iG = this.o.g();
        for (int i2 = 0; i2 < iG; i2++) {
            View viewF = this.o.f(i2);
            d0 d0VarF0 = f0(viewF);
            if (d0VarF0 != null && (d0Var = d0VarF0.j) != null) {
                View view = d0Var.f2104b;
                int left = viewF.getLeft();
                int top = viewF.getTop();
                if (left != view.getLeft() || top != view.getTop()) {
                    view.layout(left, top, view.getWidth() + left, view.getHeight() + top);
                }
            }
        }
    }

    long c0(d0 d0Var) {
        return this.v.k() ? d0Var.k() : d0Var.f2106d;
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof p) && this.w.m((p) layoutParams);
    }

    @Override // android.view.View
    public int computeHorizontalScrollExtent() {
        o oVar = this.w;
        if (oVar != null && oVar.k()) {
            return this.w.q(this.r0);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeHorizontalScrollOffset() {
        o oVar = this.w;
        if (oVar != null && oVar.k()) {
            return this.w.r(this.r0);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeHorizontalScrollRange() {
        o oVar = this.w;
        if (oVar != null && oVar.k()) {
            return this.w.s(this.r0);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeVerticalScrollExtent() {
        o oVar = this.w;
        if (oVar != null && oVar.l()) {
            return this.w.t(this.r0);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeVerticalScrollOffset() {
        o oVar = this.w;
        if (oVar != null && oVar.l()) {
            return this.w.u(this.r0);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeVerticalScrollRange() {
        o oVar = this.w;
        if (oVar != null && oVar.l()) {
            return this.w.v(this.r0);
        }
        return 0;
    }

    public int d0(View view) {
        d0 d0VarG0 = g0(view);
        if (d0VarG0 != null) {
            return d0VarG0.j();
        }
        return -1;
    }

    @Override // android.view.View
    public boolean dispatchNestedFling(float f2, float f3, boolean z2) {
        return getScrollingChildHelper().a(f2, f3, z2);
    }

    @Override // android.view.View
    public boolean dispatchNestedPreFling(float f2, float f3) {
        return getScrollingChildHelper().b(f2, f3);
    }

    @Override // android.view.View
    public boolean dispatchNestedPreScroll(int i2, int i3, int[] iArr, int[] iArr2) {
        return getScrollingChildHelper().c(i2, i3, iArr, iArr2);
    }

    @Override // android.view.View
    public boolean dispatchNestedScroll(int i2, int i3, int i4, int i5, int[] iArr) {
        return getScrollingChildHelper().f(i2, i3, i4, i5, iArr);
    }

    @Override // android.view.View
    public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        onPopulateAccessibilityEvent(accessibilityEvent);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchRestoreInstanceState(SparseArray<Parcelable> sparseArray) {
        dispatchThawSelfOnly(sparseArray);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchSaveInstanceState(SparseArray<Parcelable> sparseArray) {
        dispatchFreezeSelfOnly(sparseArray);
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        boolean z2;
        super.draw(canvas);
        int size = this.y.size();
        boolean z3 = false;
        for (int i2 = 0; i2 < size; i2++) {
            this.y.get(i2).i(canvas, this, this.r0);
        }
        EdgeEffect edgeEffect = this.S;
        if (edgeEffect == null || edgeEffect.isFinished()) {
            z2 = false;
        } else {
            int iSave = canvas.save();
            int paddingBottom = this.q ? getPaddingBottom() : 0;
            canvas.rotate(270.0f);
            canvas.translate((-getHeight()) + paddingBottom, 0.0f);
            EdgeEffect edgeEffect2 = this.S;
            z2 = edgeEffect2 != null && edgeEffect2.draw(canvas);
            canvas.restoreToCount(iSave);
        }
        EdgeEffect edgeEffect3 = this.T;
        if (edgeEffect3 != null && !edgeEffect3.isFinished()) {
            int iSave2 = canvas.save();
            if (this.q) {
                canvas.translate(getPaddingLeft(), getPaddingTop());
            }
            EdgeEffect edgeEffect4 = this.T;
            z2 |= edgeEffect4 != null && edgeEffect4.draw(canvas);
            canvas.restoreToCount(iSave2);
        }
        EdgeEffect edgeEffect5 = this.U;
        if (edgeEffect5 != null && !edgeEffect5.isFinished()) {
            int iSave3 = canvas.save();
            int width = getWidth();
            int paddingTop = this.q ? getPaddingTop() : 0;
            canvas.rotate(90.0f);
            canvas.translate(-paddingTop, -width);
            EdgeEffect edgeEffect6 = this.U;
            z2 |= edgeEffect6 != null && edgeEffect6.draw(canvas);
            canvas.restoreToCount(iSave3);
        }
        EdgeEffect edgeEffect7 = this.V;
        if (edgeEffect7 != null && !edgeEffect7.isFinished()) {
            int iSave4 = canvas.save();
            canvas.rotate(180.0f);
            if (this.q) {
                canvas.translate((-getWidth()) + getPaddingRight(), (-getHeight()) + getPaddingBottom());
            } else {
                canvas.translate(-getWidth(), -getHeight());
            }
            EdgeEffect edgeEffect8 = this.V;
            if (edgeEffect8 != null && edgeEffect8.draw(canvas)) {
                z3 = true;
            }
            z2 |= z3;
            canvas.restoreToCount(iSave4);
        }
        if ((z2 || this.W == null || this.y.size() <= 0 || !this.W.p()) ? z2 : true) {
            b.g.l.b0.h0(this);
        }
    }

    @Override // android.view.ViewGroup
    public boolean drawChild(Canvas canvas, View view, long j2) {
        return super.drawChild(canvas, view, j2);
    }

    public int e0(View view) {
        d0 d0VarG0 = g0(view);
        if (d0VarG0 != null) {
            return d0VarG0.m();
        }
        return -1;
    }

    public d0 f0(View view) {
        ViewParent parent = view.getParent();
        if (parent == null || parent == this) {
            return g0(view);
        }
        throw new IllegalArgumentException("View " + view + " is not a direct child of " + this);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public View focusSearch(View view, int i2) {
        View viewJ0;
        boolean z2;
        View viewQ0 = this.w.Q0(view, i2);
        if (viewQ0 != null) {
            return viewQ0;
        }
        boolean z3 = (this.v == null || this.w == null || w0() || this.H) ? false : true;
        FocusFinder focusFinder = FocusFinder.getInstance();
        if (z3 && (i2 == 2 || i2 == 1)) {
            if (this.w.l()) {
                int i3 = i2 == 2 ? 130 : 33;
                z2 = focusFinder.findNextFocus(this, view, i3) == null;
                if (f2081g) {
                    i2 = i3;
                }
            } else {
                z2 = false;
            }
            if (!z2 && this.w.k()) {
                int i4 = (this.w.Z() == 1) ^ (i2 == 2) ? 66 : 17;
                boolean z4 = focusFinder.findNextFocus(this, view, i4) == null;
                if (f2081g) {
                    i2 = i4;
                }
                z2 = z4;
            }
            if (z2) {
                u();
                if (R(view) == null) {
                    return null;
                }
                s1();
                this.w.J0(view, i2, this.l, this.r0);
                u1(false);
            }
            viewJ0 = focusFinder.findNextFocus(this, view, i2);
        } else {
            View viewFindNextFocus = focusFinder.findNextFocus(this, view, i2);
            if (viewFindNextFocus == null && z3) {
                u();
                if (R(view) == null) {
                    return null;
                }
                s1();
                viewJ0 = this.w.J0(view, i2, this.l, this.r0);
                u1(false);
            } else {
                viewJ0 = viewFindNextFocus;
            }
        }
        if (viewJ0 == null || viewJ0.hasFocusable()) {
            return x0(view, viewJ0, i2) ? viewJ0 : super.focusSearch(view, i2);
        }
        if (getFocusedChild() == null) {
            return super.focusSearch(view, i2);
        }
        c1(viewJ0, null);
        return view;
    }

    void g1() {
        int iJ = this.o.j();
        for (int i2 = 0; i2 < iJ; i2++) {
            d0 d0VarG0 = g0(this.o.i(i2));
            if (!d0VarG0.J()) {
                d0VarG0.E();
            }
        }
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateDefaultLayoutParams() {
        o oVar = this.w;
        if (oVar != null) {
            return oVar.D();
        }
        throw new IllegalStateException("RecyclerView has no LayoutManager" + P());
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        o oVar = this.w;
        if (oVar != null) {
            return oVar.E(getContext(), attributeSet);
        }
        throw new IllegalStateException("RecyclerView has no LayoutManager" + P());
    }

    @Override // android.view.ViewGroup, android.view.View
    public CharSequence getAccessibilityClassName() {
        return "androidx.recyclerview.widget.RecyclerView";
    }

    public g getAdapter() {
        return this.v;
    }

    @Override // android.view.View
    public int getBaseline() {
        o oVar = this.w;
        return oVar != null ? oVar.G() : super.getBaseline();
    }

    @Override // android.view.ViewGroup
    protected int getChildDrawingOrder(int i2, int i3) {
        j jVar = this.z0;
        return jVar == null ? super.getChildDrawingOrder(i2, i3) : jVar.a(i2, i3);
    }

    @Override // android.view.ViewGroup
    public boolean getClipToPadding() {
        return this.q;
    }

    public androidx.recyclerview.widget.p getCompatAccessibilityDelegate() {
        return this.y0;
    }

    public k getEdgeEffectFactory() {
        return this.R;
    }

    public l getItemAnimator() {
        return this.W;
    }

    public int getItemDecorationCount() {
        return this.y.size();
    }

    public o getLayoutManager() {
        return this.w;
    }

    public int getMaxFlingVelocity() {
        return this.k0;
    }

    public int getMinFlingVelocity() {
        return this.j0;
    }

    long getNanoTime() {
        if (f2080f) {
            return System.nanoTime();
        }
        return 0L;
    }

    public r getOnFlingListener() {
        return this.i0;
    }

    public boolean getPreserveFocusAfterLayout() {
        return this.n0;
    }

    public u getRecycledViewPool() {
        return this.l.i();
    }

    public int getScrollState() {
        return this.a0;
    }

    public void h(n nVar) {
        i(nVar, -1);
    }

    public void h0(View view, Rect rect) {
        i0(view, rect);
    }

    boolean h1(int i2, int i3, MotionEvent motionEvent) {
        int i4;
        int i5;
        int i6;
        int i7;
        u();
        if (this.v != null) {
            int[] iArr = this.E0;
            iArr[0] = 0;
            iArr[1] = 0;
            i1(i2, i3, iArr);
            int[] iArr2 = this.E0;
            int i8 = iArr2[0];
            int i9 = iArr2[1];
            i4 = i9;
            i5 = i8;
            i6 = i2 - i8;
            i7 = i3 - i9;
        } else {
            i4 = 0;
            i5 = 0;
            i6 = 0;
            i7 = 0;
        }
        if (!this.y.isEmpty()) {
            invalidate();
        }
        int[] iArr3 = this.E0;
        iArr3[0] = 0;
        iArr3[1] = 0;
        G(i5, i4, i6, i7, this.C0, 0, iArr3);
        int[] iArr4 = this.E0;
        int i10 = i6 - iArr4[0];
        int i11 = i7 - iArr4[1];
        boolean z2 = (iArr4[0] == 0 && iArr4[1] == 0) ? false : true;
        int i12 = this.f0;
        int[] iArr5 = this.C0;
        this.f0 = i12 - iArr5[0];
        this.g0 -= iArr5[1];
        int[] iArr6 = this.D0;
        iArr6[0] = iArr6[0] + iArr5[0];
        iArr6[1] = iArr6[1] + iArr5[1];
        if (getOverScrollMode() != 2) {
            if (motionEvent != null && !b.g.l.o.a(motionEvent, 8194)) {
                S0(motionEvent.getX(), i10, motionEvent.getY(), i11);
            }
            t(i2, i3);
        }
        if (i5 != 0 || i4 != 0) {
            I(i5, i4);
        }
        if (!awakenScrollBars()) {
            invalidate();
        }
        return (!z2 && i5 == 0 && i4 == 0) ? false : true;
    }

    @Override // android.view.View
    public boolean hasNestedScrollingParent() {
        return getScrollingChildHelper().j();
    }

    public void i(n nVar, int i2) {
        o oVar = this.w;
        if (oVar != null) {
            oVar.g("Cannot add item decoration during a scroll  or layout");
        }
        if (this.y.isEmpty()) {
            setWillNotDraw(false);
        }
        if (i2 < 0) {
            this.y.add(nVar);
        } else {
            this.y.add(i2, nVar);
        }
        z0();
        requestLayout();
    }

    void i1(int i2, int i3, int[] iArr) {
        s1();
        I0();
        b.g.h.e.a("RV Scroll");
        Q(this.r0);
        int iW1 = i2 != 0 ? this.w.w1(i2, this.l, this.r0) : 0;
        int iY1 = i3 != 0 ? this.w.y1(i3, this.l, this.r0) : 0;
        b.g.h.e.b();
        b1();
        J0();
        u1(false);
        if (iArr != null) {
            iArr[0] = iW1;
            iArr[1] = iY1;
        }
    }

    @Override // android.view.View
    public boolean isAttachedToWindow() {
        return this.B;
    }

    @Override // android.view.ViewGroup
    public final boolean isLayoutSuppressed() {
        return this.H;
    }

    @Override // android.view.View, b.g.l.p
    public boolean isNestedScrollingEnabled() {
        return getScrollingChildHelper().l();
    }

    public void j(s sVar) {
        this.z.add(sVar);
    }

    public void j1(int i2) {
        if (this.H) {
            return;
        }
        w1();
        o oVar = this.w;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot scroll to position a LayoutManager set. Call setLayoutManager with a non-null argument.");
        } else {
            oVar.x1(i2);
            awakenScrollBars();
        }
    }

    public void k(t tVar) {
        if (this.t0 == null) {
            this.t0 = new ArrayList();
        }
        this.t0.add(tVar);
    }

    void l(d0 d0Var, l.c cVar, l.c cVar2) {
        d0Var.G(false);
        if (this.W.a(d0Var, cVar, cVar2)) {
            O0();
        }
    }

    Rect l0(View view) {
        p pVar = (p) view.getLayoutParams();
        if (!pVar.f2144c) {
            return pVar.f2143b;
        }
        if (this.r0.e() && (pVar.b() || pVar.d())) {
            return pVar.f2143b;
        }
        Rect rect = pVar.f2143b;
        rect.set(0, 0, 0, 0);
        int size = this.y.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.s.set(0, 0, 0, 0);
            this.y.get(i2).e(this.s, view, this, this.r0);
            int i3 = rect.left;
            Rect rect2 = this.s;
            rect.left = i3 + rect2.left;
            rect.top += rect2.top;
            rect.right += rect2.right;
            rect.bottom += rect2.bottom;
        }
        pVar.f2144c = false;
        return rect;
    }

    boolean l1(d0 d0Var, int i2) {
        if (!w0()) {
            b.g.l.b0.A0(d0Var.f2104b, i2);
            return true;
        }
        d0Var.r = i2;
        this.F0.add(d0Var);
        return false;
    }

    boolean m1(AccessibilityEvent accessibilityEvent) {
        if (!w0()) {
            return false;
        }
        int iA = accessibilityEvent != null ? b.g.l.k0.b.a(accessibilityEvent) : 0;
        this.J |= iA != 0 ? iA : 0;
        return true;
    }

    void n(d0 d0Var, l.c cVar, l.c cVar2) {
        g(d0Var);
        d0Var.G(false);
        if (this.W.c(d0Var, cVar, cVar2)) {
            O0();
        }
    }

    public boolean n0() {
        return !this.E || this.N || this.n.p();
    }

    public void n1(int i2, int i3) {
        o1(i2, i3, null);
    }

    void o(String str) {
        if (w0()) {
            if (str != null) {
                throw new IllegalStateException(str);
            }
            throw new IllegalStateException("Cannot call this method while RecyclerView is computing a layout or scrolling" + P());
        }
        if (this.Q > 0) {
            Log.w("RecyclerView", "Cannot call this method in a scroll callback. Scroll callbacks mightbe run during a measure & layout pass where you cannot change theRecyclerView data. Any method call that might change the structureof the RecyclerView or the adapter contents should be postponed tothe next frame.", new IllegalStateException("" + P()));
        }
    }

    public void o1(int i2, int i3, Interpolator interpolator) {
        p1(i2, i3, interpolator, Integer.MIN_VALUE);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.P = 0;
        this.B = true;
        this.E = this.E && !isLayoutRequested();
        o oVar = this.w;
        if (oVar != null) {
            oVar.z(this);
        }
        this.x0 = false;
        if (f2080f) {
            ThreadLocal<androidx.recyclerview.widget.i> threadLocal = androidx.recyclerview.widget.i.f2310b;
            androidx.recyclerview.widget.i iVar = threadLocal.get();
            this.p0 = iVar;
            if (iVar == null) {
                this.p0 = new androidx.recyclerview.widget.i();
                Display displayW = b.g.l.b0.w(this);
                float f2 = 60.0f;
                if (!isInEditMode() && displayW != null) {
                    float refreshRate = displayW.getRefreshRate();
                    if (refreshRate >= 30.0f) {
                        f2 = refreshRate;
                    }
                }
                androidx.recyclerview.widget.i iVar2 = this.p0;
                iVar2.f2314f = (long) (1.0E9f / f2);
                threadLocal.set(iVar2);
            }
            this.p0.a(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        androidx.recyclerview.widget.i iVar;
        super.onDetachedFromWindow();
        l lVar = this.W;
        if (lVar != null) {
            lVar.k();
        }
        w1();
        this.B = false;
        o oVar = this.w;
        if (oVar != null) {
            oVar.A(this, this.l);
        }
        this.F0.clear();
        removeCallbacks(this.G0);
        this.p.j();
        if (!f2080f || (iVar = this.p0) == null) {
            return;
        }
        iVar.j(this);
        this.p0 = null;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int size = this.y.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.y.get(i2).g(canvas, this, this.r0);
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0060  */
    @Override // android.view.View
    public boolean onGenericMotionEvent(MotionEvent motionEvent) {
        float f2;
        float axisValue;
        if (this.w != null && !this.H && motionEvent.getAction() == 8) {
            if ((motionEvent.getSource() & 2) != 0) {
                f2 = this.w.l() ? -motionEvent.getAxisValue(9) : 0.0f;
                axisValue = this.w.k() ? motionEvent.getAxisValue(10) : 0.0f;
            } else if ((motionEvent.getSource() & 4194304) != 0) {
                float axisValue2 = motionEvent.getAxisValue(26);
                if (this.w.l()) {
                    f2 = -axisValue2;
                } else if (this.w.k()) {
                    axisValue = axisValue2;
                    f2 = 0.0f;
                } else {
                    f2 = 0.0f;
                }
            } else {
                f2 = 0.0f;
            }
            if (f2 != 0.0f || axisValue != 0.0f) {
                h1((int) (axisValue * this.l0), (int) (f2 * this.m0), motionEvent);
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        if (this.H) {
            return false;
        }
        this.A = null;
        if (T(motionEvent)) {
            q();
            return true;
        }
        o oVar = this.w;
        if (oVar == null) {
            return false;
        }
        boolean zK = oVar.k();
        boolean zL = this.w.l();
        if (this.c0 == null) {
            this.c0 = VelocityTracker.obtain();
        }
        this.c0.addMovement(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            if (this.I) {
                this.I = false;
            }
            this.b0 = motionEvent.getPointerId(0);
            int x2 = (int) (motionEvent.getX() + 0.5f);
            this.f0 = x2;
            this.d0 = x2;
            int y2 = (int) (motionEvent.getY() + 0.5f);
            this.g0 = y2;
            this.e0 = y2;
            if (this.a0 == 2) {
                getParent().requestDisallowInterceptTouchEvent(true);
                setScrollState(1);
                v1(1);
            }
            int[] iArr = this.D0;
            iArr[1] = 0;
            iArr[0] = 0;
            int i2 = zK;
            if (zL) {
                i2 = (zK ? 1 : 0) | 2;
            }
            t1(i2, 0);
        } else if (actionMasked == 1) {
            this.c0.clear();
            v1(0);
        } else if (actionMasked == 2) {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.b0);
            if (iFindPointerIndex < 0) {
                Log.e("RecyclerView", "Error processing scroll; pointer index for id " + this.b0 + " not found. Did any MotionEvents get skipped?");
                return false;
            }
            int x3 = (int) (motionEvent.getX(iFindPointerIndex) + 0.5f);
            int y3 = (int) (motionEvent.getY(iFindPointerIndex) + 0.5f);
            if (this.a0 != 1) {
                int i3 = x3 - this.d0;
                int i4 = y3 - this.e0;
                if (!zK || Math.abs(i3) <= this.h0) {
                    z2 = false;
                } else {
                    this.f0 = x3;
                    z2 = true;
                }
                if (zL && Math.abs(i4) > this.h0) {
                    this.g0 = y3;
                    z2 = true;
                }
                if (z2) {
                    setScrollState(1);
                }
            }
        } else if (actionMasked == 3) {
            q();
        } else if (actionMasked == 5) {
            this.b0 = motionEvent.getPointerId(actionIndex);
            int x4 = (int) (motionEvent.getX(actionIndex) + 0.5f);
            this.f0 = x4;
            this.d0 = x4;
            int y4 = (int) (motionEvent.getY(actionIndex) + 0.5f);
            this.g0 = y4;
            this.e0 = y4;
        } else if (actionMasked == 6) {
            L0(motionEvent);
        }
        return this.a0 == 1;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z2, int i2, int i3, int i4, int i5) {
        b.g.h.e.a("RV OnLayout");
        B();
        b.g.h.e.b();
        this.E = true;
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        o oVar = this.w;
        if (oVar == null) {
            w(i2, i3);
            return;
        }
        boolean z2 = false;
        if (oVar.s0()) {
            int mode = View.MeasureSpec.getMode(i2);
            int mode2 = View.MeasureSpec.getMode(i3);
            this.w.Z0(this.l, this.r0, i2, i3);
            if (mode == 1073741824 && mode2 == 1073741824) {
                z2 = true;
            }
            if (z2 || this.v == null) {
                return;
            }
            if (this.r0.f2089e == 1) {
                C();
            }
            this.w.A1(i2, i3);
            this.r0.j = true;
            D();
            this.w.D1(i2, i3);
            if (this.w.G1()) {
                this.w.A1(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824));
                this.r0.j = true;
                D();
                this.w.D1(i2, i3);
                return;
            }
            return;
        }
        if (this.C) {
            this.w.Z0(this.l, this.r0, i2, i3);
            return;
        }
        if (this.K) {
            s1();
            I0();
            Q0();
            J0();
            a0 a0Var = this.r0;
            if (a0Var.l) {
                a0Var.f2092h = true;
            } else {
                this.n.j();
                this.r0.f2092h = false;
            }
            this.K = false;
            u1(false);
        } else if (this.r0.l) {
            setMeasuredDimension(getMeasuredWidth(), getMeasuredHeight());
            return;
        }
        g gVar = this.v;
        if (gVar != null) {
            this.r0.f2090f = gVar.g();
        } else {
            this.r0.f2090f = 0;
        }
        s1();
        this.w.Z0(this.l, this.r0, i2, i3);
        u1(false);
        this.r0.f2092h = false;
    }

    @Override // android.view.ViewGroup
    protected boolean onRequestFocusInDescendants(int i2, Rect rect) {
        if (w0()) {
            return false;
        }
        return super.onRequestFocusInDescendants(i2, rect);
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        Parcelable parcelable2;
        if (!(parcelable instanceof y)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        y yVar = (y) parcelable;
        this.m = yVar;
        super.onRestoreInstanceState(yVar.j());
        o oVar = this.w;
        if (oVar == null || (parcelable2 = this.m.f2162d) == null) {
            return;
        }
        oVar.c1(parcelable2);
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        y yVar = new y(super.onSaveInstanceState());
        y yVar2 = this.m;
        if (yVar2 != null) {
            yVar.k(yVar2);
        } else {
            o oVar = this.w;
            if (oVar != null) {
                yVar.f2162d = oVar.d1();
            } else {
                yVar.f2162d = null;
            }
        }
        return yVar;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        super.onSizeChanged(i2, i3, i4, i5);
        if (i2 == i4 && i3 == i5) {
            return;
        }
        t0();
    }

    /* JADX WARN: Code duplicated, block: B:47:0x00df A[PHI: r0
  0x00df: PHI (r0v36 int) = (r0v26 int), (r0v40 int) binds: [B:41:0x00c8, B:45:0x00db] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int i2;
        boolean z2;
        boolean z3 = false;
        if (this.H || this.I) {
            return false;
        }
        if (K(motionEvent)) {
            q();
            return true;
        }
        o oVar = this.w;
        if (oVar == null) {
            return false;
        }
        boolean zK = oVar.k();
        boolean zL = this.w.l();
        if (this.c0 == null) {
            this.c0 = VelocityTracker.obtain();
        }
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            int[] iArr = this.D0;
            iArr[1] = 0;
            iArr[0] = 0;
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        int[] iArr2 = this.D0;
        motionEventObtain.offsetLocation(iArr2[0], iArr2[1]);
        if (actionMasked == 0) {
            this.b0 = motionEvent.getPointerId(0);
            int x2 = (int) (motionEvent.getX() + 0.5f);
            this.f0 = x2;
            this.d0 = x2;
            int y2 = (int) (motionEvent.getY() + 0.5f);
            this.g0 = y2;
            this.e0 = y2;
            if (zL) {
                i2 = zK;
                i2 = (zK ? 1 : 0) | 2;
            }
            i2 = zK;
            t1(i2, 0);
        } else if (actionMasked == 1) {
            this.c0.addMovement(motionEventObtain);
            this.c0.computeCurrentVelocity(1000, this.k0);
            float f2 = zK ? -this.c0.getXVelocity(this.b0) : 0.0f;
            float f3 = zL ? -this.c0.getYVelocity(this.b0) : 0.0f;
            if ((f2 == 0.0f && f3 == 0.0f) || !a0((int) f2, (int) f3)) {
                setScrollState(0);
            }
            e1();
            z3 = true;
        } else if (actionMasked == 2) {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.b0);
            if (iFindPointerIndex < 0) {
                Log.e("RecyclerView", "Error processing scroll; pointer index for id " + this.b0 + " not found. Did any MotionEvents get skipped?");
                return false;
            }
            int x3 = (int) (motionEvent.getX(iFindPointerIndex) + 0.5f);
            int y3 = (int) (motionEvent.getY(iFindPointerIndex) + 0.5f);
            int iMax = this.f0 - x3;
            int iMax2 = this.g0 - y3;
            if (this.a0 != 1) {
                if (zK) {
                    iMax = iMax > 0 ? Math.max(0, iMax - this.h0) : Math.min(0, iMax + this.h0);
                    if (iMax != 0) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
                if (zL) {
                    iMax2 = iMax2 > 0 ? Math.max(0, iMax2 - this.h0) : Math.min(0, iMax2 + this.h0);
                    if (iMax2 != 0) {
                        z2 = true;
                    }
                }
                if (z2) {
                    setScrollState(1);
                }
            }
            int i3 = iMax;
            int i4 = iMax2;
            if (this.a0 == 1) {
                int[] iArr3 = this.E0;
                iArr3[0] = 0;
                iArr3[1] = 0;
                if (F(zK ? i3 : 0, zL ? i4 : 0, iArr3, this.C0, 0)) {
                    int[] iArr4 = this.E0;
                    i3 -= iArr4[0];
                    i4 -= iArr4[1];
                    int[] iArr5 = this.D0;
                    int i5 = iArr5[0];
                    int[] iArr6 = this.C0;
                    iArr5[0] = i5 + iArr6[0];
                    iArr5[1] = iArr5[1] + iArr6[1];
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                int i6 = i4;
                int[] iArr7 = this.C0;
                this.f0 = x3 - iArr7[0];
                this.g0 = y3 - iArr7[1];
                if (h1(zK ? i3 : 0, zL ? i6 : 0, motionEvent)) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                androidx.recyclerview.widget.i iVar = this.p0;
                if (iVar != null && (i3 != 0 || i6 != 0)) {
                    iVar.f(this, i3, i6);
                }
            }
        } else if (actionMasked == 3) {
            q();
        } else if (actionMasked == 5) {
            this.b0 = motionEvent.getPointerId(actionIndex);
            int x4 = (int) (motionEvent.getX(actionIndex) + 0.5f);
            this.f0 = x4;
            this.d0 = x4;
            int y4 = (int) (motionEvent.getY(actionIndex) + 0.5f);
            this.g0 = y4;
            this.e0 = y4;
        } else if (actionMasked == 6) {
            L0(motionEvent);
        }
        if (!z3) {
            this.c0.addMovement(motionEventObtain);
        }
        motionEventObtain.recycle();
        return true;
    }

    boolean p(d0 d0Var) {
        l lVar = this.W;
        return lVar == null || lVar.g(d0Var, d0Var.o());
    }

    void p0() {
        this.n = new androidx.recyclerview.widget.a(new f());
    }

    public void p1(int i2, int i3, Interpolator interpolator, int i4) {
        q1(i2, i3, interpolator, i4, false);
    }

    void q1(int i2, int i3, Interpolator interpolator, int i4, boolean z2) {
        o oVar = this.w;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        if (this.H) {
            return;
        }
        if (!oVar.k()) {
            i2 = 0;
        }
        if (!this.w.l()) {
            i3 = 0;
        }
        if (i2 == 0 && i3 == 0) {
            return;
        }
        if (!(i4 == Integer.MIN_VALUE || i4 > 0)) {
            scrollBy(i2, i3);
            return;
        }
        if (z2) {
            int i5 = i2 != 0 ? 1 : 0;
            if (i3 != 0) {
                i5 |= 2;
            }
            t1(i5, 1);
        }
        this.o0.f(i2, i3, i4, interpolator);
    }

    public void r1(int i2) {
        if (this.H) {
            return;
        }
        o oVar = this.w;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
        } else {
            oVar.I1(this, this.r0, i2);
        }
    }

    @Override // android.view.ViewGroup
    protected void removeDetachedView(View view, boolean z2) {
        d0 d0VarG0 = g0(view);
        if (d0VarG0 != null) {
            if (d0VarG0.x()) {
                d0VarG0.f();
            } else if (!d0VarG0.J()) {
                throw new IllegalArgumentException("Called removeDetachedView with a view which is not flagged as tmp detached." + d0VarG0 + P());
            }
        }
        view.clearAnimation();
        z(view);
        super.removeDetachedView(view, z2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        if (!this.w.b1(this, this.r0, view, view2) && view2 != null) {
            c1(view, view2);
        }
        super.requestChildFocus(view, view2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean requestChildRectangleOnScreen(View view, Rect rect, boolean z2) {
        return this.w.r1(this, view, rect, z2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestDisallowInterceptTouchEvent(boolean z2) {
        int size = this.z.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.z.get(i2).c(z2);
        }
        super.requestDisallowInterceptTouchEvent(z2);
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        if (this.F != 0 || this.H) {
            this.G = true;
        } else {
            super.requestLayout();
        }
    }

    void s() {
        int iJ = this.o.j();
        for (int i2 = 0; i2 < iJ; i2++) {
            d0 d0VarG0 = g0(this.o.i(i2));
            if (!d0VarG0.J()) {
                d0VarG0.c();
            }
        }
        this.l.d();
    }

    void s0(StateListDrawable stateListDrawable, Drawable drawable, StateListDrawable stateListDrawable2, Drawable drawable2) {
        if (stateListDrawable != null && drawable != null && stateListDrawable2 != null && drawable2 != null) {
            Resources resources = getContext().getResources();
            new androidx.recyclerview.widget.h(this, stateListDrawable, drawable, stateListDrawable2, drawable2, resources.getDimensionPixelSize(b.q.b.f3439a), resources.getDimensionPixelSize(b.q.b.f3441c), resources.getDimensionPixelOffset(b.q.b.f3440b));
        } else {
            throw new IllegalArgumentException("Trying to set fast scroller without both required drawables." + P());
        }
    }

    void s1() {
        int i2 = this.F + 1;
        this.F = i2;
        if (i2 != 1 || this.H) {
            return;
        }
        this.G = false;
    }

    @Override // android.view.View
    public void scrollBy(int i2, int i3) {
        o oVar = this.w;
        if (oVar == null) {
            Log.e("RecyclerView", "Cannot scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        if (this.H) {
            return;
        }
        boolean zK = oVar.k();
        boolean zL = this.w.l();
        if (zK || zL) {
            if (!zK) {
                i2 = 0;
            }
            if (!zL) {
                i3 = 0;
            }
            h1(i2, i3, null);
        }
    }

    @Override // android.view.View
    public void scrollTo(int i2, int i3) {
        Log.w("RecyclerView", "RecyclerView does not support scrolling to an absolute position. Use scrollToPosition instead");
    }

    @Override // android.view.View, android.view.accessibility.AccessibilityEventSource
    public void sendAccessibilityEventUnchecked(AccessibilityEvent accessibilityEvent) {
        if (m1(accessibilityEvent)) {
            return;
        }
        super.sendAccessibilityEventUnchecked(accessibilityEvent);
    }

    public void setAccessibilityDelegateCompat(androidx.recyclerview.widget.p pVar) {
        this.y0 = pVar;
        b.g.l.b0.q0(this, pVar);
    }

    public void setAdapter(g gVar) {
        setLayoutFrozen(false);
        k1(gVar, false, true);
        R0(false);
        requestLayout();
    }

    public void setChildDrawingOrderCallback(j jVar) {
        if (jVar == this.z0) {
            return;
        }
        this.z0 = jVar;
        setChildrenDrawingOrderEnabled(jVar != null);
    }

    @Override // android.view.ViewGroup
    public void setClipToPadding(boolean z2) {
        if (z2 != this.q) {
            t0();
        }
        this.q = z2;
        super.setClipToPadding(z2);
        if (this.E) {
            requestLayout();
        }
    }

    public void setEdgeEffectFactory(k kVar) {
        b.g.k.h.f(kVar);
        this.R = kVar;
        t0();
    }

    public void setHasFixedSize(boolean z2) {
        this.C = z2;
    }

    public void setItemAnimator(l lVar) {
        l lVar2 = this.W;
        if (lVar2 != null) {
            lVar2.k();
            this.W.v(null);
        }
        this.W = lVar;
        if (lVar != null) {
            lVar.v(this.w0);
        }
    }

    public void setItemViewCacheSize(int i2) {
        this.l.G(i2);
    }

    @Deprecated
    public void setLayoutFrozen(boolean z2) {
        suppressLayout(z2);
    }

    public void setLayoutManager(o oVar) {
        if (oVar == this.w) {
            return;
        }
        w1();
        if (this.w != null) {
            l lVar = this.W;
            if (lVar != null) {
                lVar.k();
            }
            this.w.k1(this.l);
            this.w.l1(this.l);
            this.l.c();
            if (this.B) {
                this.w.A(this, this.l);
            }
            this.w.E1(null);
            this.w = null;
        } else {
            this.l.c();
        }
        this.o.o();
        this.w = oVar;
        if (oVar != null) {
            if (oVar.f2128b != null) {
                throw new IllegalArgumentException("LayoutManager " + oVar + " is already attached to a RecyclerView:" + oVar.f2128b.P());
            }
            oVar.E1(this);
            if (this.B) {
                this.w.z(this);
            }
        }
        this.l.K();
        requestLayout();
    }

    @Override // android.view.ViewGroup
    @Deprecated
    public void setLayoutTransition(LayoutTransition layoutTransition) {
        if (Build.VERSION.SDK_INT < 18) {
            if (layoutTransition == null) {
                suppressLayout(false);
                return;
            } else if (layoutTransition.getAnimator(0) == null && layoutTransition.getAnimator(1) == null && layoutTransition.getAnimator(2) == null && layoutTransition.getAnimator(3) == null && layoutTransition.getAnimator(4) == null) {
                suppressLayout(true);
                return;
            }
        }
        if (layoutTransition != null) {
            throw new IllegalArgumentException("Providing a LayoutTransition into RecyclerView is not supported. Please use setItemAnimator() instead for animating changes to the items in this RecyclerView");
        }
        super.setLayoutTransition(null);
    }

    @Override // android.view.View
    public void setNestedScrollingEnabled(boolean z2) {
        getScrollingChildHelper().m(z2);
    }

    public void setOnFlingListener(r rVar) {
        this.i0 = rVar;
    }

    @Deprecated
    public void setOnScrollListener(t tVar) {
        this.s0 = tVar;
    }

    public void setPreserveFocusAfterLayout(boolean z2) {
        this.n0 = z2;
    }

    public void setRecycledViewPool(u uVar) {
        this.l.E(uVar);
    }

    public void setRecyclerListener(w wVar) {
        this.x = wVar;
    }

    void setScrollState(int i2) {
        if (i2 == this.a0) {
            return;
        }
        this.a0 = i2;
        if (i2 != 2) {
            x1();
        }
        H(i2);
    }

    public void setScrollingTouchSlop(int i2) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
        if (i2 != 0) {
            if (i2 == 1) {
                this.h0 = viewConfiguration.getScaledPagingTouchSlop();
                return;
            }
            Log.w("RecyclerView", "setScrollingTouchSlop(): bad argument constant " + i2 + "; using default value");
        }
        this.h0 = viewConfiguration.getScaledTouchSlop();
    }

    public void setViewCacheExtension(b0 b0Var) {
        this.l.F(b0Var);
    }

    @Override // android.view.View
    public boolean startNestedScroll(int i2) {
        return getScrollingChildHelper().o(i2);
    }

    @Override // android.view.View, b.g.l.p
    public void stopNestedScroll() {
        getScrollingChildHelper().q();
    }

    @Override // android.view.ViewGroup
    public final void suppressLayout(boolean z2) {
        if (z2 != this.H) {
            o("Do not suppressLayout in layout or scroll");
            if (z2) {
                long jUptimeMillis = SystemClock.uptimeMillis();
                onTouchEvent(MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0));
                this.H = true;
                this.I = true;
                w1();
                return;
            }
            this.H = false;
            if (this.G && this.w != null && this.v != null) {
                requestLayout();
            }
            this.G = false;
        }
    }

    void t(int i2, int i3) {
        boolean zIsFinished;
        EdgeEffect edgeEffect = this.S;
        if (edgeEffect == null || edgeEffect.isFinished() || i2 <= 0) {
            zIsFinished = false;
        } else {
            this.S.onRelease();
            zIsFinished = this.S.isFinished();
        }
        EdgeEffect edgeEffect2 = this.U;
        if (edgeEffect2 != null && !edgeEffect2.isFinished() && i2 < 0) {
            this.U.onRelease();
            zIsFinished |= this.U.isFinished();
        }
        EdgeEffect edgeEffect3 = this.T;
        if (edgeEffect3 != null && !edgeEffect3.isFinished() && i3 > 0) {
            this.T.onRelease();
            zIsFinished |= this.T.isFinished();
        }
        EdgeEffect edgeEffect4 = this.V;
        if (edgeEffect4 != null && !edgeEffect4.isFinished() && i3 < 0) {
            this.V.onRelease();
            zIsFinished |= this.V.isFinished();
        }
        if (zIsFinished) {
            b.g.l.b0.h0(this);
        }
    }

    void t0() {
        this.V = null;
        this.T = null;
        this.U = null;
        this.S = null;
    }

    public boolean t1(int i2, int i3) {
        return getScrollingChildHelper().p(i2, i3);
    }

    void u() {
        if (!this.E || this.N) {
            b.g.h.e.a("RV FullInvalidate");
            B();
            b.g.h.e.b();
            return;
        }
        if (this.n.p()) {
            if (!this.n.o(4) || this.n.o(11)) {
                if (this.n.p()) {
                    b.g.h.e.a("RV FullInvalidate");
                    B();
                    b.g.h.e.b();
                    return;
                }
                return;
            }
            b.g.h.e.a("RV PartialInvalidate");
            s1();
            I0();
            this.n.w();
            if (!this.G) {
                if (o0()) {
                    B();
                } else {
                    this.n.i();
                }
            }
            u1(true);
            J0();
            b.g.h.e.b();
        }
    }

    public void u0() {
        if (this.y.size() == 0) {
            return;
        }
        o oVar = this.w;
        if (oVar != null) {
            oVar.g("Cannot invalidate item decorations during a scroll or layout");
        }
        z0();
        requestLayout();
    }

    void u1(boolean z2) {
        if (this.F < 1) {
            this.F = 1;
        }
        if (!z2 && !this.H) {
            this.G = false;
        }
        if (this.F == 1) {
            if (z2 && this.G && !this.H && this.w != null && this.v != null) {
                B();
            }
            if (!this.H) {
                this.G = false;
            }
        }
        this.F--;
    }

    boolean v0() {
        AccessibilityManager accessibilityManager = this.L;
        return accessibilityManager != null && accessibilityManager.isEnabled();
    }

    public void v1(int i2) {
        getScrollingChildHelper().r(i2);
    }

    void w(int i2, int i3) {
        setMeasuredDimension(o.n(i2, getPaddingLeft() + getPaddingRight(), b.g.l.b0.F(this)), o.n(i3, getPaddingTop() + getPaddingBottom(), b.g.l.b0.E(this)));
    }

    public boolean w0() {
        return this.P > 0;
    }

    public void w1() {
        setScrollState(0);
        x1();
    }

    void y(View view) {
        d0 d0VarG0 = g0(view);
        G0(view);
        g gVar = this.v;
        if (gVar != null && d0VarG0 != null) {
            gVar.x(d0VarG0);
        }
        List<q> list = this.M;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.M.get(size).a(view);
            }
        }
    }

    void y0(int i2) {
        if (this.w == null) {
            return;
        }
        setScrollState(2);
        this.w.x1(i2);
        awakenScrollBars();
    }

    void y1(int i2, int i3, Object obj) {
        int i4;
        int iJ = this.o.j();
        int i5 = i2 + i3;
        for (int i6 = 0; i6 < iJ; i6++) {
            View viewI = this.o.i(i6);
            d0 d0VarG0 = g0(viewI);
            if (d0VarG0 != null && !d0VarG0.J() && (i4 = d0VarG0.f2106d) >= i2 && i4 < i5) {
                d0VarG0.b(2);
                d0VarG0.a(obj);
                ((p) viewI.getLayoutParams()).f2144c = true;
            }
        }
        this.l.M(i2, i3);
    }

    void z(View view) {
        d0 d0VarG0 = g0(view);
        H0(view);
        g gVar = this.v;
        if (gVar != null && d0VarG0 != null) {
            gVar.y(d0VarG0);
        }
        List<q> list = this.M;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.M.get(size).b(view);
            }
        }
    }

    void z0() {
        int iJ = this.o.j();
        for (int i2 = 0; i2 < iJ; i2++) {
            ((p) this.o.i(i2).getLayoutParams()).f2144c = true;
        }
        this.l.s();
    }

    public RecyclerView(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.k = new x();
        this.l = new v();
        this.p = new androidx.recyclerview.widget.u();
        this.r = new a();
        this.s = new Rect();
        this.t = new Rect();
        this.u = new RectF();
        this.y = new ArrayList<>();
        this.z = new ArrayList<>();
        this.F = 0;
        this.N = false;
        this.O = false;
        this.P = 0;
        this.Q = 0;
        this.R = new k();
        this.W = new androidx.recyclerview.widget.e();
        this.a0 = 0;
        this.b0 = -1;
        this.l0 = Float.MIN_VALUE;
        this.m0 = Float.MIN_VALUE;
        boolean z2 = true;
        this.n0 = true;
        this.o0 = new c0();
        this.q0 = f2080f ? new androidx.recyclerview.widget.i.b() : null;
        this.r0 = new a0();
        this.u0 = false;
        this.v0 = false;
        this.w0 = new m();
        this.x0 = false;
        this.A0 = new int[2];
        this.C0 = new int[2];
        this.D0 = new int[2];
        this.E0 = new int[2];
        this.F0 = new ArrayList();
        this.G0 = new b();
        this.H0 = new d();
        setScrollContainer(true);
        setFocusableInTouchMode(true);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.h0 = viewConfiguration.getScaledTouchSlop();
        this.l0 = b.g.l.c0.b(viewConfiguration, context);
        this.m0 = b.g.l.c0.d(viewConfiguration, context);
        this.j0 = viewConfiguration.getScaledMinimumFlingVelocity();
        this.k0 = viewConfiguration.getScaledMaximumFlingVelocity();
        setWillNotDraw(getOverScrollMode() == 2);
        this.W.v(this.w0);
        p0();
        r0();
        q0();
        if (b.g.l.b0.B(this) == 0) {
            b.g.l.b0.A0(this, 1);
        }
        this.L = (AccessibilityManager) getContext().getSystemService("accessibility");
        setAccessibilityDelegateCompat(new androidx.recyclerview.widget.p(this));
        int[] iArr = b.q.c.f3447f;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, i2, 0);
        int i3 = Build.VERSION.SDK_INT;
        if (i3 >= 29) {
            saveAttributeDataForStyleable(context, iArr, attributeSet, typedArrayObtainStyledAttributes, i2, 0);
        }
        String string = typedArrayObtainStyledAttributes.getString(b.q.c.o);
        if (typedArrayObtainStyledAttributes.getInt(b.q.c.f3450i, -1) == -1) {
            setDescendantFocusability(262144);
        }
        this.q = typedArrayObtainStyledAttributes.getBoolean(b.q.c.f3449h, true);
        boolean z3 = typedArrayObtainStyledAttributes.getBoolean(b.q.c.j, false);
        this.D = z3;
        if (z3) {
            s0((StateListDrawable) typedArrayObtainStyledAttributes.getDrawable(b.q.c.m), typedArrayObtainStyledAttributes.getDrawable(b.q.c.n), (StateListDrawable) typedArrayObtainStyledAttributes.getDrawable(b.q.c.k), typedArrayObtainStyledAttributes.getDrawable(b.q.c.l));
        }
        typedArrayObtainStyledAttributes.recycle();
        v(context, string, attributeSet, i2, 0);
        if (i3 >= 21) {
            int[] iArr2 = f2076b;
            TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr2, i2, 0);
            if (i3 >= 29) {
                saveAttributeDataForStyleable(context, iArr2, attributeSet, typedArrayObtainStyledAttributes2, i2, 0);
            }
            z2 = typedArrayObtainStyledAttributes2.getBoolean(0, true);
            typedArrayObtainStyledAttributes2.recycle();
        }
        setNestedScrollingEnabled(z2);
    }

    public static class p extends ViewGroup.MarginLayoutParams {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        d0 f2142a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final Rect f2143b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f2144c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        boolean f2145d;

        public p(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2143b = new Rect();
            this.f2144c = true;
            this.f2145d = false;
        }

        public int a() {
            return this.f2142a.m();
        }

        public boolean b() {
            return this.f2142a.y();
        }

        public boolean c() {
            return this.f2142a.v();
        }

        public boolean d() {
            return this.f2142a.t();
        }

        public p(int i2, int i3) {
            super(i2, i3);
            this.f2143b = new Rect();
            this.f2144c = true;
            this.f2145d = false;
        }

        public p(ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f2143b = new Rect();
            this.f2144c = true;
            this.f2145d = false;
        }

        public p(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f2143b = new Rect();
            this.f2144c = true;
            this.f2145d = false;
        }

        public p(p pVar) {
            super((ViewGroup.LayoutParams) pVar);
            this.f2143b = new Rect();
            this.f2144c = true;
            this.f2145d = false;
        }
    }

    public static class y extends b.i.a.a {
        public static final Parcelable.Creator<y> CREATOR = new a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        Parcelable f2162d;

        static class a implements Parcelable.ClassLoaderCreator<y> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public y createFromParcel(Parcel parcel) {
                return new y(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public y createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new y(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
            public y[] newArray(int i2) {
                return new y[i2];
            }
        }

        y(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f2162d = parcel.readParcelable(classLoader == null ? o.class.getClassLoader() : classLoader);
        }

        void k(y yVar) {
            this.f2162d = yVar.f2162d;
        }

        @Override // b.i.a.a, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeParcelable(this.f2162d, 0);
        }

        y(Parcelable parcelable) {
            super(parcelable);
        }
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        o oVar = this.w;
        if (oVar != null) {
            return oVar.F(layoutParams);
        }
        throw new IllegalStateException("RecyclerView has no LayoutManager" + P());
    }
}
