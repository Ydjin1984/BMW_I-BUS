package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.view.View;

/* JADX INFO: compiled from: PagerSnapHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class o extends s {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private n f2339d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private n f2340e;

    /* JADX INFO: compiled from: PagerSnapHelper.java */
    class a extends k {
        a(Context context) {
            super(context);
        }

        @Override // androidx.recyclerview.widget.k, androidx.recyclerview.widget.RecyclerView.z
        protected void o(View view, RecyclerView.a0 a0Var, RecyclerView.z.a aVar) {
            o oVar = o.this;
            int[] iArrC = oVar.c(oVar.f2346a.getLayoutManager(), view);
            int i2 = iArrC[0];
            int i3 = iArrC[1];
            int iW = w(Math.max(Math.abs(i2), Math.abs(i3)));
            if (iW > 0) {
                aVar.d(i2, i3, iW, this.j);
            }
        }

        @Override // androidx.recyclerview.widget.k
        protected float v(DisplayMetrics displayMetrics) {
            return 100.0f / displayMetrics.densityDpi;
        }

        @Override // androidx.recyclerview.widget.k
        protected int x(int i2) {
            return Math.min(100, super.x(i2));
        }
    }

    private int l(RecyclerView.o oVar, View view, n nVar) {
        return (nVar.g(view) + (nVar.e(view) / 2)) - (nVar.m() + (nVar.n() / 2));
    }

    private View m(RecyclerView.o oVar, n nVar) {
        int iJ = oVar.J();
        View view = null;
        if (iJ == 0) {
            return null;
        }
        int iM = nVar.m() + (nVar.n() / 2);
        int i2 = Integer.MAX_VALUE;
        for (int i3 = 0; i3 < iJ; i3++) {
            View viewI = oVar.I(i3);
            int iAbs = Math.abs((nVar.g(viewI) + (nVar.e(viewI) / 2)) - iM);
            if (iAbs < i2) {
                view = viewI;
                i2 = iAbs;
            }
        }
        return view;
    }

    private n n(RecyclerView.o oVar) {
        n nVar = this.f2340e;
        if (nVar == null || nVar.f2336a != oVar) {
            this.f2340e = n.a(oVar);
        }
        return this.f2340e;
    }

    private n o(RecyclerView.o oVar) {
        if (oVar.l()) {
            return p(oVar);
        }
        if (oVar.k()) {
            return n(oVar);
        }
        return null;
    }

    private n p(RecyclerView.o oVar) {
        n nVar = this.f2339d;
        if (nVar == null || nVar.f2336a != oVar) {
            this.f2339d = n.c(oVar);
        }
        return this.f2339d;
    }

    private boolean q(RecyclerView.o oVar, int i2, int i3) {
        if (oVar.k()) {
            return i2 > 0;
        }
        return i3 > 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private boolean r(RecyclerView.o oVar) {
        PointF pointFA;
        int iY = oVar.Y();
        if (!(oVar instanceof RecyclerView.z.b) || (pointFA = ((RecyclerView.z.b) oVar).a(iY - 1)) == null) {
            return false;
        }
        return pointFA.x < 0.0f || pointFA.y < 0.0f;
    }

    @Override // androidx.recyclerview.widget.s
    public int[] c(RecyclerView.o oVar, View view) {
        int[] iArr = new int[2];
        if (oVar.k()) {
            iArr[0] = l(oVar, view, n(oVar));
        } else {
            iArr[0] = 0;
        }
        if (oVar.l()) {
            iArr[1] = l(oVar, view, p(oVar));
        } else {
            iArr[1] = 0;
        }
        return iArr;
    }

    @Override // androidx.recyclerview.widget.s
    protected k e(RecyclerView.o oVar) {
        if (oVar instanceof RecyclerView.z.b) {
            return new a(this.f2346a.getContext());
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.s
    public View g(RecyclerView.o oVar) {
        if (oVar.l()) {
            return m(oVar, p(oVar));
        }
        if (oVar.k()) {
            return m(oVar, n(oVar));
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.s
    public int h(RecyclerView.o oVar, int i2, int i3) {
        n nVarO;
        int iY = oVar.Y();
        if (iY == 0 || (nVarO = o(oVar)) == null) {
            return -1;
        }
        int i4 = Integer.MIN_VALUE;
        int i5 = Integer.MAX_VALUE;
        int iJ = oVar.J();
        View view = null;
        View view2 = null;
        for (int i6 = 0; i6 < iJ; i6++) {
            View viewI = oVar.I(i6);
            if (viewI != null) {
                int iL = l(oVar, viewI, nVarO);
                if (iL <= 0 && iL > i4) {
                    view2 = viewI;
                    i4 = iL;
                }
                if (iL >= 0 && iL < i5) {
                    view = viewI;
                    i5 = iL;
                }
            }
        }
        boolean zQ = q(oVar, i2, i3);
        if (zQ && view != null) {
            return oVar.h0(view);
        }
        if (!zQ && view2 != null) {
            return oVar.h0(view2);
        }
        if (zQ) {
            view = view2;
        }
        if (view == null) {
            return -1;
        }
        int iH0 = oVar.h0(view) + (r(oVar) == zQ ? -1 : 1);
        if (iH0 < 0 || iH0 >= iY) {
            return -1;
        }
        return iH0;
    }
}
