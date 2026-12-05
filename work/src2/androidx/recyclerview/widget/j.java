package androidx.recyclerview.widget;

import android.view.View;

/* JADX INFO: compiled from: LayoutState.java */
/* JADX INFO: loaded from: classes.dex */
class j {
    int f2326b;
    int f2327c;
    int f2328d;
    int f2329e;
    boolean f2332h;
    boolean f2333i;
    boolean f2325a = true;
    int f2330f = 0;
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
