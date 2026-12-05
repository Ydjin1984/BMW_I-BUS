package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;

/* JADX INFO: compiled from: AppCompatBackgroundHelper.java */
/* JADX INFO: loaded from: classes.dex */
class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final View f658a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private z0 f661d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private z0 f662e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private z0 f663f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f660c = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final k f659b = k.b();

    f(View view) {
        this.f658a = view;
    }

    private boolean a(Drawable drawable) {
        if (this.f663f == null) {
            this.f663f = new z0();
        }
        z0 z0Var = this.f663f;
        z0Var.a();
        ColorStateList colorStateListT = b.g.l.b0.t(this.f658a);
        if (colorStateListT != null) {
            z0Var.f863d = true;
            z0Var.f860a = colorStateListT;
        }
        PorterDuff.Mode modeU = b.g.l.b0.u(this.f658a);
        if (modeU != null) {
            z0Var.f862c = true;
            z0Var.f861b = modeU;
        }
        if (!z0Var.f863d && !z0Var.f862c) {
            return false;
        }
        k.i(drawable, z0Var, this.f658a.getDrawableState());
        return true;
    }

    private boolean k() {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 > 21) {
            return this.f661d != null;
        }
        return i2 == 21;
    }

    void b() {
        Drawable background = this.f658a.getBackground();
        if (background != null) {
            if (k() && a(background)) {
                return;
            }
            z0 z0Var = this.f662e;
            if (z0Var != null) {
                k.i(background, z0Var, this.f658a.getDrawableState());
                return;
            }
            z0 z0Var2 = this.f661d;
            if (z0Var2 != null) {
                k.i(background, z0Var2, this.f658a.getDrawableState());
            }
        }
    }

    ColorStateList c() {
        z0 z0Var = this.f662e;
        if (z0Var != null) {
            return z0Var.f860a;
        }
        return null;
    }

    PorterDuff.Mode d() {
        z0 z0Var = this.f662e;
        if (z0Var != null) {
            return z0Var.f861b;
        }
        return null;
    }

    void e(AttributeSet attributeSet, int i2) {
        Context context = this.f658a.getContext();
        int[] iArr = b.a.j.U3;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        View view = this.f658a;
        b.g.l.b0.o0(view, view.getContext(), iArr, attributeSet, b1VarV.r(), i2, 0);
        try {
            int i3 = b.a.j.V3;
            if (b1VarV.s(i3)) {
                this.f660c = b1VarV.n(i3, -1);
                ColorStateList colorStateListF = this.f659b.f(this.f658a.getContext(), this.f660c);
                if (colorStateListF != null) {
                    h(colorStateListF);
                }
            }
            int i4 = b.a.j.W3;
            if (b1VarV.s(i4)) {
                b.g.l.b0.v0(this.f658a, b1VarV.c(i4));
            }
            int i5 = b.a.j.X3;
            if (b1VarV.s(i5)) {
                b.g.l.b0.w0(this.f658a, i0.e(b1VarV.k(i5, -1), null));
            }
        } finally {
            b1VarV.w();
        }
    }

    void f(Drawable drawable) {
        this.f660c = -1;
        h(null);
        b();
    }

    void g(int i2) {
        this.f660c = i2;
        k kVar = this.f659b;
        h(kVar != null ? kVar.f(this.f658a.getContext(), i2) : null);
        b();
    }

    void h(ColorStateList colorStateList) {
        if (colorStateList != null) {
            if (this.f661d == null) {
                this.f661d = new z0();
            }
            z0 z0Var = this.f661d;
            z0Var.f860a = colorStateList;
            z0Var.f863d = true;
        } else {
            this.f661d = null;
        }
        b();
    }

    void i(ColorStateList colorStateList) {
        if (this.f662e == null) {
            this.f662e = new z0();
        }
        z0 z0Var = this.f662e;
        z0Var.f860a = colorStateList;
        z0Var.f863d = true;
        b();
    }

    void j(PorterDuff.Mode mode) {
        if (this.f662e == null) {
            this.f662e = new z0();
        }
        z0 z0Var = this.f662e;
        z0Var.f861b = mode;
        z0Var.f862c = true;
        b();
    }
}
