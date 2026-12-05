package com.google.android.material.bottomsheet;

import android.R;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import b.g.l.b0;
import b.g.l.j0;
import c.b.a.b.j;
import c.b.a.b.k;
import c.b.a.b.l;
import com.google.android.material.internal.r;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class BottomSheetBehavior<V extends View> extends CoordinatorLayout.c<V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f6555a = k.f4082f;
    int A;
    float B;
    int C;
    float D;
    boolean E;
    private boolean F;
    private boolean G;
    int H;
    b.i.b.c I;
    private boolean J;
    private int K;
    private boolean L;
    private int M;
    int N;
    int O;
    WeakReference<V> P;
    WeakReference<View> Q;
    private final ArrayList<g> R;
    private VelocityTracker S;
    int T;
    private int U;
    boolean V;
    private Map<View, Integer> W;
    private int X;
    private final b.i.b.c.AbstractC0063c Y;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f6556b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f6557c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f6558d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f6559e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f6560f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f6561g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f6562h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6563i;
    private boolean j;
    private c.b.a.b.c0.g k;
    private int l;
    private int m;
    private boolean n;
    private boolean o;
    private boolean p;
    private boolean q;
    private boolean r;
    private int s;
    private int t;
    private c.b.a.b.c0.k u;
    private boolean v;
    private BottomSheetBehavior<V>.i w;
    private ValueAnimator x;
    int y;
    int z;

    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f6564b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ ViewGroup.LayoutParams f6565c;

        a(View view, ViewGroup.LayoutParams layoutParams) {
            this.f6564b = view;
            this.f6565c = layoutParams;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f6564b.setLayoutParams(this.f6565c);
        }
    }

    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f6567b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f6568c;

        b(View view, int i2) {
            this.f6567b = view;
            this.f6568c = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            BottomSheetBehavior.this.v0(this.f6567b, this.f6568c);
        }
    }

    class c implements ValueAnimator.AnimatorUpdateListener {
        c() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            if (BottomSheetBehavior.this.k != null) {
                BottomSheetBehavior.this.k.Y(fFloatValue);
            }
        }
    }

    class d implements r.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ boolean f6571a;

        d(boolean z) {
            this.f6571a = z;
        }

        @Override // com.google.android.material.internal.r.c
        public j0 a(View view, j0 j0Var, r.d dVar) {
            BottomSheetBehavior.this.t = j0Var.m();
            boolean zD = r.d(view);
            int paddingBottom = view.getPaddingBottom();
            int paddingLeft = view.getPaddingLeft();
            int paddingRight = view.getPaddingRight();
            if (BottomSheetBehavior.this.o) {
                BottomSheetBehavior.this.s = j0Var.j();
                paddingBottom = dVar.f6855d + BottomSheetBehavior.this.s;
            }
            if (BottomSheetBehavior.this.p) {
                paddingLeft = (zD ? dVar.f6854c : dVar.f6852a) + j0Var.k();
            }
            if (BottomSheetBehavior.this.q) {
                paddingRight = (zD ? dVar.f6852a : dVar.f6854c) + j0Var.l();
            }
            view.setPadding(paddingLeft, view.getPaddingTop(), paddingRight, paddingBottom);
            if (this.f6571a) {
                BottomSheetBehavior.this.m = j0Var.g().f3009e;
            }
            if (BottomSheetBehavior.this.o || this.f6571a) {
                BottomSheetBehavior.this.C0(false);
            }
            return j0Var;
        }
    }

    class e extends b.i.b.c.AbstractC0063c {
        e() {
        }

        private boolean n(View view) {
            int top = view.getTop();
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            return top > (bottomSheetBehavior.O + bottomSheetBehavior.b0()) / 2;
        }

        @Override // b.i.b.c.AbstractC0063c
        public int a(View view, int i2, int i3) {
            return view.getLeft();
        }

        @Override // b.i.b.c.AbstractC0063c
        public int b(View view, int i2, int i3) {
            int iB0 = BottomSheetBehavior.this.b0();
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            return b.g.g.a.b(i2, iB0, bottomSheetBehavior.E ? bottomSheetBehavior.O : bottomSheetBehavior.C);
        }

        @Override // b.i.b.c.AbstractC0063c
        public int e(View view) {
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            return bottomSheetBehavior.E ? bottomSheetBehavior.O : bottomSheetBehavior.C;
        }

        @Override // b.i.b.c.AbstractC0063c
        public void j(int i2) {
            if (i2 == 1 && BottomSheetBehavior.this.G) {
                BottomSheetBehavior.this.t0(1);
            }
        }

        @Override // b.i.b.c.AbstractC0063c
        public void k(View view, int i2, int i3, int i4, int i5) {
            BottomSheetBehavior.this.Z(i3);
        }

        @Override // b.i.b.c.AbstractC0063c
        public void l(View view, float f2, float f3) {
            int iB0;
            int i2 = 4;
            if (f3 < 0.0f) {
                if (BottomSheetBehavior.this.f6557c) {
                    iB0 = BottomSheetBehavior.this.z;
                } else {
                    int top = view.getTop();
                    BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
                    int i3 = bottomSheetBehavior.A;
                    if (top > i3) {
                        iB0 = i3;
                        i2 = 6;
                    } else {
                        iB0 = bottomSheetBehavior.b0();
                    }
                }
                i2 = 3;
            } else {
                BottomSheetBehavior bottomSheetBehavior2 = BottomSheetBehavior.this;
                if (bottomSheetBehavior2.E && bottomSheetBehavior2.x0(view, f3)) {
                    if ((Math.abs(f2) >= Math.abs(f3) || f3 <= 500.0f) && !n(view)) {
                        if (BottomSheetBehavior.this.f6557c) {
                            iB0 = BottomSheetBehavior.this.z;
                        } else if (Math.abs(view.getTop() - BottomSheetBehavior.this.b0()) < Math.abs(view.getTop() - BottomSheetBehavior.this.A)) {
                            iB0 = BottomSheetBehavior.this.b0();
                        } else {
                            iB0 = BottomSheetBehavior.this.A;
                            i2 = 6;
                        }
                        i2 = 3;
                    } else {
                        iB0 = BottomSheetBehavior.this.O;
                        i2 = 5;
                    }
                } else if (f3 == 0.0f || Math.abs(f2) > Math.abs(f3)) {
                    int top2 = view.getTop();
                    if (!BottomSheetBehavior.this.f6557c) {
                        BottomSheetBehavior bottomSheetBehavior3 = BottomSheetBehavior.this;
                        int i4 = bottomSheetBehavior3.A;
                        if (top2 < i4) {
                            if (top2 < Math.abs(top2 - bottomSheetBehavior3.C)) {
                                iB0 = BottomSheetBehavior.this.b0();
                                i2 = 3;
                            } else {
                                iB0 = BottomSheetBehavior.this.A;
                            }
                        } else if (Math.abs(top2 - i4) < Math.abs(top2 - BottomSheetBehavior.this.C)) {
                            iB0 = BottomSheetBehavior.this.A;
                        } else {
                            iB0 = BottomSheetBehavior.this.C;
                        }
                        i2 = 6;
                    } else if (Math.abs(top2 - BottomSheetBehavior.this.z) < Math.abs(top2 - BottomSheetBehavior.this.C)) {
                        iB0 = BottomSheetBehavior.this.z;
                        i2 = 3;
                    } else {
                        iB0 = BottomSheetBehavior.this.C;
                    }
                } else if (BottomSheetBehavior.this.f6557c) {
                    iB0 = BottomSheetBehavior.this.C;
                } else {
                    int top3 = view.getTop();
                    if (Math.abs(top3 - BottomSheetBehavior.this.A) < Math.abs(top3 - BottomSheetBehavior.this.C)) {
                        iB0 = BottomSheetBehavior.this.A;
                        i2 = 6;
                    } else {
                        iB0 = BottomSheetBehavior.this.C;
                    }
                }
            }
            BottomSheetBehavior.this.y0(view, i2, iB0, true);
        }

        @Override // b.i.b.c.AbstractC0063c
        public boolean m(View view, int i2) {
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            int i3 = bottomSheetBehavior.H;
            if (i3 == 1 || bottomSheetBehavior.V) {
                return false;
            }
            if (i3 == 3 && bottomSheetBehavior.T == i2) {
                WeakReference<View> weakReference = bottomSheetBehavior.Q;
                View view2 = weakReference != null ? weakReference.get() : null;
                if (view2 != null && view2.canScrollVertically(-1)) {
                    return false;
                }
            }
            WeakReference<V> weakReference2 = BottomSheetBehavior.this.P;
            return weakReference2 != null && weakReference2.get() == view;
        }
    }

    class f implements b.g.l.k0.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ int f6574a;

        f(int i2) {
            this.f6574a = i2;
        }

        @Override // b.g.l.k0.f
        public boolean a(View view, b.g.l.k0.f.a aVar) {
            BottomSheetBehavior.this.s0(this.f6574a);
            return true;
        }
    }

    public static abstract class g {
        public abstract void a(View view, float f2);

        public abstract void b(View view, int i2);
    }

    private class i implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final View f6581b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f6582c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f6583d;

        i(View view, int i2) {
            this.f6581b = view;
            this.f6583d = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            b.i.b.c cVar = BottomSheetBehavior.this.I;
            if (cVar == null || !cVar.m(true)) {
                BottomSheetBehavior.this.t0(this.f6583d);
            } else {
                b0.i0(this.f6581b, this);
            }
            this.f6582c = false;
        }
    }

    public BottomSheetBehavior() {
        this.f6556b = 0;
        this.f6557c = true;
        this.f6558d = false;
        this.l = -1;
        this.w = null;
        this.B = 0.5f;
        this.D = -1.0f;
        this.G = true;
        this.H = 4;
        this.R = new ArrayList<>();
        this.X = -1;
        this.Y = new e();
    }

    private void A0(int i2) {
        ValueAnimator valueAnimator;
        if (i2 == 2) {
            return;
        }
        boolean z = i2 == 3;
        if (this.v != z) {
            this.v = z;
            if (this.k == null || (valueAnimator = this.x) == null) {
                return;
            }
            if (valueAnimator.isRunning()) {
                this.x.reverse();
                return;
            }
            float f2 = z ? 0.0f : 1.0f;
            this.x.setFloatValues(1.0f - f2, f2);
            this.x.start();
        }
    }

    private void B0(boolean z) {
        Map<View, Integer> map;
        WeakReference<V> weakReference = this.P;
        if (weakReference == null) {
            return;
        }
        ViewParent parent = weakReference.get().getParent();
        if (parent instanceof CoordinatorLayout) {
            CoordinatorLayout coordinatorLayout = (CoordinatorLayout) parent;
            int childCount = coordinatorLayout.getChildCount();
            if (Build.VERSION.SDK_INT >= 16 && z) {
                if (this.W != null) {
                    return;
                } else {
                    this.W = new HashMap(childCount);
                }
            }
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = coordinatorLayout.getChildAt(i2);
                if (childAt != this.P.get()) {
                    if (z) {
                        if (Build.VERSION.SDK_INT >= 16) {
                            this.W.put(childAt, Integer.valueOf(childAt.getImportantForAccessibility()));
                        }
                        if (this.f6558d) {
                            b0.A0(childAt, 4);
                        }
                    } else if (this.f6558d && (map = this.W) != null && map.containsKey(childAt)) {
                        b0.A0(childAt, this.W.get(childAt).intValue());
                    }
                }
            }
            if (!z) {
                this.W = null;
            } else if (this.f6558d) {
                this.P.get().sendAccessibilityEvent(8);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C0(boolean z) {
        V v;
        if (this.P != null) {
            S();
            if (this.H != 4 || (v = this.P.get()) == null) {
                return;
            }
            if (z) {
                w0(this.H);
            } else {
                v.requestLayout();
            }
        }
    }

    private int R(V v, int i2, int i3) {
        return b0.b(v, v.getResources().getString(i2), V(i3));
    }

    private void S() {
        int iU = U();
        if (this.f6557c) {
            this.C = Math.max(this.O - iU, this.z);
        } else {
            this.C = this.O - iU;
        }
    }

    private void T() {
        this.A = (int) (this.O * (1.0f - this.B));
    }

    private int U() {
        int i2;
        if (this.f6561g) {
            return Math.min(Math.max(this.f6562h, this.O - ((this.N * 9) / 16)), this.M) + this.s;
        }
        return (this.n || this.o || (i2 = this.m) <= 0) ? this.f6560f + this.s : Math.max(this.f6560f, i2 + this.f6563i);
    }

    private b.g.l.k0.f V(int i2) {
        return new f(i2);
    }

    private void W(Context context, AttributeSet attributeSet, boolean z) {
        X(context, attributeSet, z, null);
    }

    private void X(Context context, AttributeSet attributeSet, boolean z, ColorStateList colorStateList) {
        if (this.j) {
            this.u = c.b.a.b.c0.k.e(context, attributeSet, c.b.a.b.b.f3920d, f6555a).m();
            c.b.a.b.c0.g gVar = new c.b.a.b.c0.g(this.u);
            this.k = gVar;
            gVar.M(context);
            if (z && colorStateList != null) {
                this.k.X(colorStateList);
                return;
            }
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.colorBackground, typedValue, true);
            this.k.setTint(typedValue.data);
        }
    }

    private void Y() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.x = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(500L);
        this.x.addUpdateListener(new c());
    }

    private float c0() {
        VelocityTracker velocityTracker = this.S;
        if (velocityTracker == null) {
            return 0.0f;
        }
        velocityTracker.computeCurrentVelocity(1000, this.f6559e);
        return this.S.getYVelocity(this.T);
    }

    private void e0(V v, b.g.l.k0.c.a aVar, int i2) {
        b0.m0(v, aVar, null, V(i2));
    }

    private void f0() {
        this.T = -1;
        VelocityTracker velocityTracker = this.S;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.S = null;
        }
    }

    private void g0(h hVar) {
        int i2 = this.f6556b;
        if (i2 == 0) {
            return;
        }
        if (i2 == -1 || (i2 & 1) == 1) {
            this.f6560f = hVar.f6577e;
        }
        if (i2 == -1 || (i2 & 2) == 2) {
            this.f6557c = hVar.f6578f;
        }
        if (i2 == -1 || (i2 & 4) == 4) {
            this.E = hVar.f6579g;
        }
        if (i2 == -1 || (i2 & 8) == 8) {
            this.F = hVar.f6580h;
        }
    }

    private void u0(View view) {
        boolean z = (Build.VERSION.SDK_INT < 29 || d0() || this.f6561g) ? false : true;
        if (this.o || this.p || this.q || z) {
            r.a(view, new d(z));
        }
    }

    private void w0(int i2) {
        V v = this.P.get();
        if (v == null) {
            return;
        }
        ViewParent parent = v.getParent();
        if (parent != null && parent.isLayoutRequested() && b0.T(v)) {
            v.post(new b(v, i2));
        } else {
            v0(v, i2);
        }
    }

    private void z0() {
        V v;
        WeakReference<V> weakReference = this.P;
        if (weakReference == null || (v = weakReference.get()) == null) {
            return;
        }
        b0.k0(v, 524288);
        b0.k0(v, 262144);
        b0.k0(v, 1048576);
        int i2 = this.X;
        if (i2 != -1) {
            b0.k0(v, i2);
        }
        if (!this.f6557c && this.H != 6) {
            this.X = R(v, j.f4068a, 6);
        }
        if (this.E && this.H != 5) {
            e0(v, b.g.l.k0.c.a.u, 5);
        }
        int i3 = this.H;
        if (i3 == 3) {
            e0(v, b.g.l.k0.c.a.t, this.f6557c ? 4 : 6);
            return;
        }
        if (i3 == 4) {
            e0(v, b.g.l.k0.c.a.s, this.f6557c ? 3 : 6);
        } else {
            if (i3 != 6) {
                return;
            }
            e0(v, b.g.l.k0.c.a.t, 4);
            e0(v, b.g.l.k0.c.a.s, 3);
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean A(CoordinatorLayout coordinatorLayout, V v, View view, View view2, int i2, int i3) {
        this.K = 0;
        this.L = false;
        return (i2 & 2) != 0;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public void C(CoordinatorLayout coordinatorLayout, V v, View view, int i2) {
        int iB0;
        int i3 = 3;
        if (v.getTop() == b0()) {
            t0(3);
            return;
        }
        WeakReference<View> weakReference = this.Q;
        if (weakReference != null && view == weakReference.get() && this.L) {
            if (this.K > 0) {
                if (this.f6557c) {
                    iB0 = this.z;
                } else {
                    int top = v.getTop();
                    int i4 = this.A;
                    if (top > i4) {
                        iB0 = i4;
                        i3 = 6;
                    } else {
                        iB0 = b0();
                    }
                }
            } else if (this.E && x0(v, c0())) {
                iB0 = this.O;
                i3 = 5;
            } else if (this.K == 0) {
                int top2 = v.getTop();
                if (!this.f6557c) {
                    int i5 = this.A;
                    if (top2 < i5) {
                        if (top2 < Math.abs(top2 - this.C)) {
                            iB0 = b0();
                        } else {
                            iB0 = this.A;
                        }
                    } else if (Math.abs(top2 - i5) < Math.abs(top2 - this.C)) {
                        iB0 = this.A;
                    } else {
                        iB0 = this.C;
                        i3 = 4;
                    }
                    i3 = 6;
                } else if (Math.abs(top2 - this.z) < Math.abs(top2 - this.C)) {
                    iB0 = this.z;
                } else {
                    iB0 = this.C;
                    i3 = 4;
                }
            } else {
                if (this.f6557c) {
                    iB0 = this.C;
                } else {
                    int top3 = v.getTop();
                    if (Math.abs(top3 - this.A) < Math.abs(top3 - this.C)) {
                        iB0 = this.A;
                        i3 = 6;
                    } else {
                        iB0 = this.C;
                    }
                }
                i3 = 4;
            }
            y0(v, i3, iB0, false);
            this.L = false;
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean D(CoordinatorLayout coordinatorLayout, V v, MotionEvent motionEvent) {
        if (!v.isShown()) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (this.H == 1 && actionMasked == 0) {
            return true;
        }
        b.i.b.c cVar = this.I;
        if (cVar != null) {
            cVar.F(motionEvent);
        }
        if (actionMasked == 0) {
            f0();
        }
        if (this.S == null) {
            this.S = VelocityTracker.obtain();
        }
        this.S.addMovement(motionEvent);
        if (this.I != null && actionMasked == 2 && !this.J && Math.abs(this.U - motionEvent.getY()) > this.I.z()) {
            this.I.b(v, motionEvent.getPointerId(motionEvent.getActionIndex()));
        }
        return !this.J;
    }

    void Z(int i2) {
        float f2;
        float fB0;
        V v = this.P.get();
        if (v == null || this.R.isEmpty()) {
            return;
        }
        int i3 = this.C;
        if (i2 > i3 || i3 == b0()) {
            int i4 = this.C;
            f2 = i4 - i2;
            fB0 = this.O - i4;
        } else {
            int i5 = this.C;
            f2 = i5 - i2;
            fB0 = i5 - b0();
        }
        float f3 = f2 / fB0;
        for (int i6 = 0; i6 < this.R.size(); i6++) {
            this.R.get(i6).a(v, f3);
        }
    }

    View a0(View view) {
        if (b0.V(view)) {
            return view;
        }
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View viewA0 = a0(viewGroup.getChildAt(i2));
            if (viewA0 != null) {
                return viewA0;
            }
        }
        return null;
    }

    public int b0() {
        if (this.f6557c) {
            return this.z;
        }
        return Math.max(this.y, this.r ? 0 : this.t);
    }

    public boolean d0() {
        return this.n;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public void g(CoordinatorLayout.f fVar) {
        super.g(fVar);
        this.P = null;
        this.I = null;
    }

    public void h0(boolean z) {
        this.G = z;
    }

    public void i0(int i2) {
        if (i2 < 0) {
            throw new IllegalArgumentException("offset must be greater than or equal to 0");
        }
        this.y = i2;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public void j() {
        super.j();
        this.P = null;
        this.I = null;
    }

    public void j0(boolean z) {
        if (this.f6557c == z) {
            return;
        }
        this.f6557c = z;
        if (this.P != null) {
            S();
        }
        t0((this.f6557c && this.H == 6) ? 3 : this.H);
        z0();
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean k(CoordinatorLayout coordinatorLayout, V v, MotionEvent motionEvent) {
        b.i.b.c cVar;
        if (!v.isShown() || !this.G) {
            this.J = true;
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            f0();
        }
        if (this.S == null) {
            this.S = VelocityTracker.obtain();
        }
        this.S.addMovement(motionEvent);
        if (actionMasked == 0) {
            int x = (int) motionEvent.getX();
            this.U = (int) motionEvent.getY();
            if (this.H != 2) {
                WeakReference<View> weakReference = this.Q;
                View view = weakReference != null ? weakReference.get() : null;
                if (view != null && coordinatorLayout.B(view, x, this.U)) {
                    this.T = motionEvent.getPointerId(motionEvent.getActionIndex());
                    this.V = true;
                }
            }
            this.J = this.T == -1 && !coordinatorLayout.B(v, x, this.U);
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.V = false;
            this.T = -1;
            if (this.J) {
                this.J = false;
                return false;
            }
        }
        if (!this.J && (cVar = this.I) != null && cVar.P(motionEvent)) {
            return true;
        }
        WeakReference<View> weakReference2 = this.Q;
        View view2 = weakReference2 != null ? weakReference2.get() : null;
        return (actionMasked != 2 || view2 == null || this.J || this.H == 1 || coordinatorLayout.B(view2, (int) motionEvent.getX(), (int) motionEvent.getY()) || this.I == null || Math.abs(((float) this.U) - motionEvent.getY()) <= ((float) this.I.z())) ? false : true;
    }

    public void k0(boolean z) {
        this.n = z;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean l(CoordinatorLayout coordinatorLayout, V v, int i2) {
        c.b.a.b.c0.g gVar;
        if (b0.A(coordinatorLayout) && !b0.A(v)) {
            v.setFitsSystemWindows(true);
        }
        if (this.P == null) {
            this.f6562h = coordinatorLayout.getResources().getDimensionPixelSize(c.b.a.b.d.f4031b);
            u0(v);
            this.P = new WeakReference<>(v);
            if (this.j && (gVar = this.k) != null) {
                b0.u0(v, gVar);
            }
            c.b.a.b.c0.g gVar2 = this.k;
            if (gVar2 != null) {
                float fX = this.D;
                if (fX == -1.0f) {
                    fX = b0.x(v);
                }
                gVar2.W(fX);
                boolean z = this.H == 3;
                this.v = z;
                this.k.Y(z ? 0.0f : 1.0f);
            }
            z0();
            if (b0.B(v) == 0) {
                b0.A0(v, 1);
            }
            int measuredWidth = v.getMeasuredWidth();
            int i3 = this.l;
            if (measuredWidth > i3 && i3 != -1) {
                ViewGroup.LayoutParams layoutParams = v.getLayoutParams();
                layoutParams.width = this.l;
                v.post(new a(v, layoutParams));
            }
        }
        if (this.I == null) {
            this.I = b.i.b.c.o(coordinatorLayout, this.Y);
        }
        int top = v.getTop();
        coordinatorLayout.I(v, i2);
        this.N = coordinatorLayout.getWidth();
        this.O = coordinatorLayout.getHeight();
        int height = v.getHeight();
        this.M = height;
        int i4 = this.O;
        int i5 = i4 - height;
        int i6 = this.t;
        if (i5 < i6) {
            if (this.r) {
                this.M = i4;
            } else {
                this.M = i4 - i6;
            }
        }
        this.z = Math.max(0, i4 - this.M);
        T();
        S();
        int i7 = this.H;
        if (i7 == 3) {
            b0.b0(v, b0());
        } else if (i7 == 6) {
            b0.b0(v, this.A);
        } else if (this.E && i7 == 5) {
            b0.b0(v, this.O);
        } else if (i7 == 4) {
            b0.b0(v, this.C);
        } else if (i7 == 1 || i7 == 2) {
            b0.b0(v, top - v.getTop());
        }
        this.Q = new WeakReference<>(a0(v));
        return true;
    }

    public void l0(float f2) {
        if (f2 <= 0.0f || f2 >= 1.0f) {
            throw new IllegalArgumentException("ratio must be a float value between 0 and 1");
        }
        this.B = f2;
        if (this.P != null) {
            T();
        }
    }

    public void m0(boolean z) {
        if (this.E != z) {
            this.E = z;
            if (!z && this.H == 5) {
                s0(4);
            }
            z0();
        }
    }

    public void n0(int i2) {
        this.l = i2;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean o(CoordinatorLayout coordinatorLayout, V v, View view, float f2, float f3) {
        WeakReference<View> weakReference = this.Q;
        if (weakReference == null || view != weakReference.get()) {
            return false;
        }
        return this.H != 3 || super.o(coordinatorLayout, v, view, f2, f3);
    }

    public void o0(int i2) {
        p0(i2, false);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0015  */
    public final void p0(int i2, boolean z) {
        boolean z2 = true;
        if (i2 == -1) {
            if (this.f6561g) {
                z2 = false;
            } else {
                this.f6561g = true;
            }
        } else if (this.f6561g || this.f6560f != i2) {
            this.f6561g = false;
            this.f6560f = Math.max(0, i2);
        } else {
            z2 = false;
        }
        if (z2) {
            C0(z);
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public void q(CoordinatorLayout coordinatorLayout, V v, View view, int i2, int i3, int[] iArr, int i4) {
        if (i4 == 1) {
            return;
        }
        WeakReference<View> weakReference = this.Q;
        if (view != (weakReference != null ? weakReference.get() : null)) {
            return;
        }
        int top = v.getTop();
        int i5 = top - i3;
        if (i3 > 0) {
            if (i5 < b0()) {
                iArr[1] = top - b0();
                b0.b0(v, -iArr[1]);
                t0(3);
            } else {
                if (!this.G) {
                    return;
                }
                iArr[1] = i3;
                b0.b0(v, -i3);
                t0(1);
            }
        } else if (i3 < 0 && !view.canScrollVertically(-1)) {
            int i6 = this.C;
            if (i5 > i6 && !this.E) {
                iArr[1] = top - i6;
                b0.b0(v, -iArr[1]);
                t0(4);
            } else {
                if (!this.G) {
                    return;
                }
                iArr[1] = i3;
                b0.b0(v, -i3);
                t0(1);
            }
        }
        Z(v.getTop());
        this.K = i3;
        this.L = true;
    }

    public void q0(int i2) {
        this.f6556b = i2;
    }

    public void r0(boolean z) {
        this.F = z;
    }

    public void s0(int i2) {
        if (i2 == this.H) {
            return;
        }
        if (this.P != null) {
            w0(i2);
            return;
        }
        if (i2 == 4 || i2 == 3 || i2 == 6 || (this.E && i2 == 5)) {
            this.H = i2;
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public void t(CoordinatorLayout coordinatorLayout, V v, View view, int i2, int i3, int i4, int i5, int i6, int[] iArr) {
    }

    void t0(int i2) {
        V v;
        if (this.H == i2) {
            return;
        }
        this.H = i2;
        WeakReference<V> weakReference = this.P;
        if (weakReference == null || (v = weakReference.get()) == null) {
            return;
        }
        if (i2 == 3) {
            B0(true);
        } else if (i2 == 6 || i2 == 5 || i2 == 4) {
            B0(false);
        }
        A0(i2);
        for (int i3 = 0; i3 < this.R.size(); i3++) {
            this.R.get(i3).b(v, i2);
        }
        z0();
    }

    void v0(View view, int i2) {
        int iB0;
        int i3;
        if (i2 == 4) {
            iB0 = this.C;
        } else if (i2 == 6) {
            int i4 = this.A;
            if (!this.f6557c || i4 > (i3 = this.z)) {
                iB0 = i4;
            } else {
                iB0 = i3;
                i2 = 3;
            }
        } else if (i2 == 3) {
            iB0 = b0();
        } else {
            if (!this.E || i2 != 5) {
                throw new IllegalArgumentException("Illegal state argument: " + i2);
            }
            iB0 = this.O;
        }
        y0(view, i2, iB0, false);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public void x(CoordinatorLayout coordinatorLayout, V v, Parcelable parcelable) {
        h hVar = (h) parcelable;
        super.x(coordinatorLayout, v, hVar.j());
        g0(hVar);
        int i2 = hVar.f6576d;
        if (i2 == 1 || i2 == 2) {
            this.H = 4;
        } else {
            this.H = i2;
        }
    }

    boolean x0(View view, float f2) {
        if (this.F) {
            return true;
        }
        if (view.getTop() < this.C) {
            return false;
        }
        return Math.abs((((float) view.getTop()) + (f2 * 0.1f)) - ((float) this.C)) / ((float) U()) > 0.5f;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public Parcelable y(CoordinatorLayout coordinatorLayout, V v) {
        return new h(super.y(coordinatorLayout, v), (BottomSheetBehavior<?>) this);
    }

    void y0(View view, int i2, int i3, boolean z) {
        b.i.b.c cVar = this.I;
        if (!(cVar != null && (!z ? !cVar.Q(view, view.getLeft(), i3) : !cVar.O(view.getLeft(), i3)))) {
            t0(i2);
            return;
        }
        t0(2);
        A0(i2);
        if (this.w == null) {
            this.w = new i(view, i2);
        }
        if (((i) this.w).f6582c) {
            this.w.f6583d = i2;
            return;
        }
        BottomSheetBehavior<V>.i iVar = this.w;
        iVar.f6583d = i2;
        b0.i0(view, iVar);
        ((i) this.w).f6582c = true;
    }

    protected static class h extends b.i.a.a {
        public static final Parcelable.Creator<h> CREATOR = new a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final int f6576d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f6577e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        boolean f6578f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        boolean f6579g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        boolean f6580h;

        static class a implements Parcelable.ClassLoaderCreator<h> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public h createFromParcel(Parcel parcel) {
                return new h(parcel, (ClassLoader) null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public h createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new h(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
            public h[] newArray(int i2) {
                return new h[i2];
            }
        }

        public h(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f6576d = parcel.readInt();
            this.f6577e = parcel.readInt();
            this.f6578f = parcel.readInt() == 1;
            this.f6579g = parcel.readInt() == 1;
            this.f6580h = parcel.readInt() == 1;
        }

        @Override // b.i.a.a, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeInt(this.f6576d);
            parcel.writeInt(this.f6577e);
            parcel.writeInt(this.f6578f ? 1 : 0);
            parcel.writeInt(this.f6579g ? 1 : 0);
            parcel.writeInt(this.f6580h ? 1 : 0);
        }

        public h(Parcelable parcelable, BottomSheetBehavior<?> bottomSheetBehavior) {
            super(parcelable);
            this.f6576d = bottomSheetBehavior.H;
            this.f6577e = ((BottomSheetBehavior) bottomSheetBehavior).f6560f;
            this.f6578f = ((BottomSheetBehavior) bottomSheetBehavior).f6557c;
            this.f6579g = bottomSheetBehavior.E;
            this.f6580h = ((BottomSheetBehavior) bottomSheetBehavior).F;
        }
    }

    public BottomSheetBehavior(Context context, AttributeSet attributeSet) {
        int i2;
        super(context, attributeSet);
        this.f6556b = 0;
        this.f6557c = true;
        this.f6558d = false;
        this.l = -1;
        this.w = null;
        this.B = 0.5f;
        this.D = -1.0f;
        this.G = true;
        this.H = 4;
        this.R = new ArrayList<>();
        this.X = -1;
        this.Y = new e();
        this.f6563i = context.getResources().getDimensionPixelSize(c.b.a.b.d.W);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, l.N);
        this.j = typedArrayObtainStyledAttributes.hasValue(l.e0);
        int i3 = l.Q;
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(i3);
        if (zHasValue) {
            X(context, attributeSet, zHasValue, c.b.a.b.z.c.a(context, typedArrayObtainStyledAttributes, i3));
        } else {
            W(context, attributeSet, zHasValue);
        }
        Y();
        if (Build.VERSION.SDK_INT >= 21) {
            this.D = typedArrayObtainStyledAttributes.getDimension(l.P, -1.0f);
        }
        int i4 = l.O;
        if (typedArrayObtainStyledAttributes.hasValue(i4)) {
            n0(typedArrayObtainStyledAttributes.getDimensionPixelSize(i4, -1));
        }
        int i5 = l.W;
        TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes.peekValue(i5);
        if (typedValuePeekValue != null && (i2 = typedValuePeekValue.data) == -1) {
            o0(i2);
        } else {
            o0(typedArrayObtainStyledAttributes.getDimensionPixelSize(i5, -1));
        }
        m0(typedArrayObtainStyledAttributes.getBoolean(l.V, false));
        k0(typedArrayObtainStyledAttributes.getBoolean(l.Z, false));
        j0(typedArrayObtainStyledAttributes.getBoolean(l.T, true));
        r0(typedArrayObtainStyledAttributes.getBoolean(l.Y, false));
        h0(typedArrayObtainStyledAttributes.getBoolean(l.R, true));
        q0(typedArrayObtainStyledAttributes.getInt(l.X, 0));
        l0(typedArrayObtainStyledAttributes.getFloat(l.U, 0.5f));
        int i6 = l.S;
        TypedValue typedValuePeekValue2 = typedArrayObtainStyledAttributes.peekValue(i6);
        if (typedValuePeekValue2 != null && typedValuePeekValue2.type == 16) {
            i0(typedValuePeekValue2.data);
        } else {
            i0(typedArrayObtainStyledAttributes.getDimensionPixelOffset(i6, 0));
        }
        this.o = typedArrayObtainStyledAttributes.getBoolean(l.a0, false);
        this.p = typedArrayObtainStyledAttributes.getBoolean(l.b0, false);
        this.q = typedArrayObtainStyledAttributes.getBoolean(l.c0, false);
        this.r = typedArrayObtainStyledAttributes.getBoolean(l.d0, true);
        typedArrayObtainStyledAttributes.recycle();
        this.f6559e = ViewConfiguration.get(context).getScaledMaximumFlingVelocity();
    }
}
