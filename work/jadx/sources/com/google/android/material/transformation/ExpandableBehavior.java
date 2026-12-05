package com.google.android.material.transformation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewTreeObserver;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import b.g.l.b0;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class ExpandableBehavior extends CoordinatorLayout.c<View> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f7055a;

    class a implements ViewTreeObserver.OnPreDrawListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f7056b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f7057c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ c.b.a.b.w.a f7058d;

        a(View view, int i2, c.b.a.b.w.a aVar) {
            this.f7056b = view;
            this.f7057c = i2;
            this.f7058d = aVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            this.f7056b.getViewTreeObserver().removeOnPreDrawListener(this);
            if (ExpandableBehavior.this.f7055a == this.f7057c) {
                ExpandableBehavior expandableBehavior = ExpandableBehavior.this;
                c.b.a.b.w.a aVar = this.f7058d;
                expandableBehavior.H((View) aVar, this.f7056b, aVar.a(), false);
            }
            return false;
        }
    }

    public ExpandableBehavior() {
        this.f7055a = 0;
    }

    private boolean F(boolean z) {
        if (!z) {
            return this.f7055a == 1;
        }
        int i2 = this.f7055a;
        return i2 == 0 || i2 == 2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected c.b.a.b.w.a G(CoordinatorLayout coordinatorLayout, View view) {
        List<View> listR = coordinatorLayout.r(view);
        int size = listR.size();
        for (int i2 = 0; i2 < size; i2++) {
            View view2 = listR.get(i2);
            if (e(coordinatorLayout, view, view2)) {
                return (c.b.a.b.w.a) view2;
            }
        }
        return null;
    }

    protected abstract boolean H(View view, View view2, boolean z, boolean z2);

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean h(CoordinatorLayout coordinatorLayout, View view, View view2) {
        c.b.a.b.w.a aVar = (c.b.a.b.w.a) view2;
        if (!F(aVar.a())) {
            return false;
        }
        this.f7055a = aVar.a() ? 1 : 2;
        return H((View) aVar, view, aVar.a(), true);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean l(CoordinatorLayout coordinatorLayout, View view, int i2) {
        c.b.a.b.w.a aVarG;
        if (b0.U(view) || (aVarG = G(coordinatorLayout, view)) == null || !F(aVarG.a())) {
            return false;
        }
        int i3 = aVarG.a() ? 1 : 2;
        this.f7055a = i3;
        view.getViewTreeObserver().addOnPreDrawListener(new a(view, i3, aVarG));
        return false;
    }

    public ExpandableBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f7055a = 0;
    }
}
