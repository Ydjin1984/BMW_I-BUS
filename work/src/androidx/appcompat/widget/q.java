package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.util.AttributeSet;
import android.widget.ImageView;

/* JADX INFO: compiled from: AppCompatImageHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ImageView f769a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private z0 f770b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private z0 f771c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private z0 f772d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f773e = 0;

    public q(ImageView imageView) {
        this.f769a = imageView;
    }

    private boolean a(Drawable drawable) {
        if (this.f772d == null) {
            this.f772d = new z0();
        }
        z0 z0Var = this.f772d;
        z0Var.a();
        ColorStateList colorStateListA = androidx.core.widget.f.a(this.f769a);
        if (colorStateListA != null) {
            z0Var.f863d = true;
            z0Var.f860a = colorStateListA;
        }
        PorterDuff.Mode modeB = androidx.core.widget.f.b(this.f769a);
        if (modeB != null) {
            z0Var.f862c = true;
            z0Var.f861b = modeB;
        }
        if (!z0Var.f863d && !z0Var.f862c) {
            return false;
        }
        k.i(drawable, z0Var, this.f769a.getDrawableState());
        return true;
    }

    private boolean l() {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 > 21) {
            return this.f770b != null;
        }
        return i2 == 21;
    }

    void b() {
        if (this.f769a.getDrawable() != null) {
            this.f769a.getDrawable().setLevel(this.f773e);
        }
    }

    void c() {
        Drawable drawable = this.f769a.getDrawable();
        if (drawable != null) {
            i0.b(drawable);
        }
        if (drawable != null) {
            if (l() && a(drawable)) {
                return;
            }
            z0 z0Var = this.f771c;
            if (z0Var != null) {
                k.i(drawable, z0Var, this.f769a.getDrawableState());
                return;
            }
            z0 z0Var2 = this.f770b;
            if (z0Var2 != null) {
                k.i(drawable, z0Var2, this.f769a.getDrawableState());
            }
        }
    }

    ColorStateList d() {
        z0 z0Var = this.f771c;
        if (z0Var != null) {
            return z0Var.f860a;
        }
        return null;
    }

    PorterDuff.Mode e() {
        z0 z0Var = this.f771c;
        if (z0Var != null) {
            return z0Var.f861b;
        }
        return null;
    }

    boolean f() {
        return Build.VERSION.SDK_INT < 21 || !(this.f769a.getBackground() instanceof RippleDrawable);
    }

    public void g(AttributeSet attributeSet, int i2) {
        int iN;
        Context context = this.f769a.getContext();
        int[] iArr = b.a.j.P;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        ImageView imageView = this.f769a;
        b.g.l.b0.o0(imageView, imageView.getContext(), iArr, attributeSet, b1VarV.r(), i2, 0);
        try {
            Drawable drawable = this.f769a.getDrawable();
            if (drawable == null && (iN = b1VarV.n(b.a.j.Q, -1)) != -1 && (drawable = b.a.k.a.a.b(this.f769a.getContext(), iN)) != null) {
                this.f769a.setImageDrawable(drawable);
            }
            if (drawable != null) {
                i0.b(drawable);
            }
            int i3 = b.a.j.R;
            if (b1VarV.s(i3)) {
                androidx.core.widget.f.c(this.f769a, b1VarV.c(i3));
            }
            int i4 = b.a.j.S;
            if (b1VarV.s(i4)) {
                androidx.core.widget.f.d(this.f769a, i0.e(b1VarV.k(i4, -1), null));
            }
        } finally {
            b1VarV.w();
        }
    }

    void h(Drawable drawable) {
        this.f773e = drawable.getLevel();
    }

    public void i(int i2) {
        if (i2 != 0) {
            Drawable drawableB = b.a.k.a.a.b(this.f769a.getContext(), i2);
            if (drawableB != null) {
                i0.b(drawableB);
            }
            this.f769a.setImageDrawable(drawableB);
        } else {
            this.f769a.setImageDrawable(null);
        }
        c();
    }

    void j(ColorStateList colorStateList) {
        if (this.f771c == null) {
            this.f771c = new z0();
        }
        z0 z0Var = this.f771c;
        z0Var.f860a = colorStateList;
        z0Var.f863d = true;
        c();
    }

    void k(PorterDuff.Mode mode) {
        if (this.f771c == null) {
            this.f771c = new z0();
        }
        z0 z0Var = this.f771c;
        z0Var.f861b = mode;
        z0Var.f862c = true;
        c();
    }
}
