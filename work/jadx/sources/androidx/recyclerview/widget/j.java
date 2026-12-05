package androidx.recyclerview.widget;

import android.view.View;

/* JADX INFO: compiled from: LayoutState.java */
/* JADX INFO: loaded from: classes.dex */
class j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f2326b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f2327c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f2328d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    int f2329e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    boolean f2332h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    boolean f2333i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    boolean f2325a = true;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f2330f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f2331g = 0;

    j() {
    }

    boolean a(RecyclerView.a0 a0Var) {
        int i2 = this.f2327c;
        return i2 >= 0 && i2 < a0Var.b();
    }

    View b(RecyclerView.v vVar) {
        View viewO = vVar.o(this.f2327c);
        this.f2327c += this.f2328d;
        return viewO;
    }

    public String toString() {
        return "LayoutState{mAvailable=" + this.f2326b + ", mCurrentPosition=" + this.f2327c + ", mItemDirection=" + this.f2328d + ", mLayoutDirection=" + this.f2329e + ", mStartLine=" + this.f2330f + ", mEndLine=" + this.f2331g + '}';
    }
}
