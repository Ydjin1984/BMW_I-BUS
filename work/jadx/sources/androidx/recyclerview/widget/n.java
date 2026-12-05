package androidx.recyclerview.widget;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: OrientationHelper.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final RecyclerView.o f2336a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f2337b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final Rect f2338c;

    /* JADX INFO: compiled from: OrientationHelper.java */
    static class a extends n {
        a(RecyclerView.o oVar) {
            super(oVar, null);
        }

        @Override // androidx.recyclerview.widget.n
        public int d(View view) {
            return this.f2336a.T(view) + ((ViewGroup.MarginLayoutParams) ((RecyclerView.p) view.getLayoutParams())).rightMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int e(View view) {
            RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
            return this.f2336a.S(view) + ((ViewGroup.MarginLayoutParams) pVar).leftMargin + ((ViewGroup.MarginLayoutParams) pVar).rightMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int f(View view) {
            RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
            return this.f2336a.R(view) + ((ViewGroup.MarginLayoutParams) pVar).topMargin + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int g(View view) {
            return this.f2336a.Q(view) - ((ViewGroup.MarginLayoutParams) ((RecyclerView.p) view.getLayoutParams())).leftMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int h() {
            return this.f2336a.o0();
        }

        @Override // androidx.recyclerview.widget.n
        public int i() {
            return this.f2336a.o0() - this.f2336a.f0();
        }

        @Override // androidx.recyclerview.widget.n
        public int j() {
            return this.f2336a.f0();
        }

        @Override // androidx.recyclerview.widget.n
        public int k() {
            return this.f2336a.p0();
        }

        @Override // androidx.recyclerview.widget.n
        public int l() {
            return this.f2336a.X();
        }

        @Override // androidx.recyclerview.widget.n
        public int m() {
            return this.f2336a.e0();
        }

        @Override // androidx.recyclerview.widget.n
        public int n() {
            return (this.f2336a.o0() - this.f2336a.e0()) - this.f2336a.f0();
        }

        @Override // androidx.recyclerview.widget.n
        public int p(View view) {
            this.f2336a.n0(view, true, this.f2338c);
            return this.f2338c.right;
        }

        @Override // androidx.recyclerview.widget.n
        public int q(View view) {
            this.f2336a.n0(view, true, this.f2338c);
            return this.f2338c.left;
        }

        @Override // androidx.recyclerview.widget.n
        public void r(int i2) {
            this.f2336a.C0(i2);
        }
    }

    /* JADX INFO: compiled from: OrientationHelper.java */
    static class b extends n {
        b(RecyclerView.o oVar) {
            super(oVar, null);
        }

        @Override // androidx.recyclerview.widget.n
        public int d(View view) {
            return this.f2336a.O(view) + ((ViewGroup.MarginLayoutParams) ((RecyclerView.p) view.getLayoutParams())).bottomMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int e(View view) {
            RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
            return this.f2336a.R(view) + ((ViewGroup.MarginLayoutParams) pVar).topMargin + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int f(View view) {
            RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
            return this.f2336a.S(view) + ((ViewGroup.MarginLayoutParams) pVar).leftMargin + ((ViewGroup.MarginLayoutParams) pVar).rightMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int g(View view) {
            return this.f2336a.U(view) - ((ViewGroup.MarginLayoutParams) ((RecyclerView.p) view.getLayoutParams())).topMargin;
        }

        @Override // androidx.recyclerview.widget.n
        public int h() {
            return this.f2336a.W();
        }

        @Override // androidx.recyclerview.widget.n
        public int i() {
            return this.f2336a.W() - this.f2336a.d0();
        }

        @Override // androidx.recyclerview.widget.n
        public int j() {
            return this.f2336a.d0();
        }

        @Override // androidx.recyclerview.widget.n
        public int k() {
            return this.f2336a.X();
        }

        @Override // androidx.recyclerview.widget.n
        public int l() {
            return this.f2336a.p0();
        }

        @Override // androidx.recyclerview.widget.n
        public int m() {
            return this.f2336a.g0();
        }

        @Override // androidx.recyclerview.widget.n
        public int n() {
            return (this.f2336a.W() - this.f2336a.g0()) - this.f2336a.d0();
        }

        @Override // androidx.recyclerview.widget.n
        public int p(View view) {
            this.f2336a.n0(view, true, this.f2338c);
            return this.f2338c.bottom;
        }

        @Override // androidx.recyclerview.widget.n
        public int q(View view) {
            this.f2336a.n0(view, true, this.f2338c);
            return this.f2338c.top;
        }

        @Override // androidx.recyclerview.widget.n
        public void r(int i2) {
            this.f2336a.D0(i2);
        }
    }

    /* synthetic */ n(RecyclerView.o oVar, a aVar) {
        this(oVar);
    }

    public static n a(RecyclerView.o oVar) {
        return new a(oVar);
    }

    public static n b(RecyclerView.o oVar, int i2) {
        if (i2 == 0) {
            return a(oVar);
        }
        if (i2 == 1) {
            return c(oVar);
        }
        throw new IllegalArgumentException("invalid orientation");
    }

    public static n c(RecyclerView.o oVar) {
        return new b(oVar);
    }

    public abstract int d(View view);

    public abstract int e(View view);

    public abstract int f(View view);

    public abstract int g(View view);

    public abstract int h();

    public abstract int i();

    public abstract int j();

    public abstract int k();

    public abstract int l();

    public abstract int m();

    public abstract int n();

    public int o() {
        if (Integer.MIN_VALUE == this.f2337b) {
            return 0;
        }
        return n() - this.f2337b;
    }

    public abstract int p(View view);

    public abstract int q(View view);

    public abstract void r(int i2);

    public void s() {
        this.f2337b = n();
    }

    private n(RecyclerView.o oVar) {
        this.f2337b = Integer.MIN_VALUE;
        this.f2338c = new Rect();
        this.f2336a = oVar;
    }
}
