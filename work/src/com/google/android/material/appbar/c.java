package com.google.android.material.appbar;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

/* JADX INFO: compiled from: ViewOffsetBehavior.java */
/* JADX INFO: loaded from: classes.dex */
class c<V extends View> extends CoordinatorLayout.c<V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private d f6495a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f6496b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f6497c;

    public c() {
        this.f6496b = 0;
        this.f6497c = 0;
    }

    public int E() {
        d dVar = this.f6495a;
        if (dVar != null) {
            return dVar.b();
        }
        return 0;
    }

    protected void F(CoordinatorLayout coordinatorLayout, V v, int i2) {
        coordinatorLayout.I(v, i2);
    }

    public boolean G(int i2) {
        d dVar = this.f6495a;
        if (dVar != null) {
            return dVar.e(i2);
        }
        this.f6496b = i2;
        return false;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean l(CoordinatorLayout coordinatorLayout, V v, int i2) {
        F(coordinatorLayout, v, i2);
        if (this.f6495a == null) {
            this.f6495a = new d(v);
        }
        this.f6495a.c();
        this.f6495a.a();
        int i3 = this.f6496b;
        if (i3 != 0) {
            this.f6495a.e(i3);
            this.f6496b = 0;
        }
        int i4 = this.f6497c;
        if (i4 == 0) {
            return true;
        }
        this.f6495a.d(i4);
        this.f6497c = 0;
        return true;
    }

    public c(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f6496b = 0;
        this.f6497c = 0;
    }
}
