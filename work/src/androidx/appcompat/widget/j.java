package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.widget.CompoundButton;

/* JADX INFO: compiled from: AppCompatCompoundButtonHelper.java */
/* JADX INFO: loaded from: classes.dex */
class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final CompoundButton f699a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ColorStateList f700b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private PorterDuff.Mode f701c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f702d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f703e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f704f;

    j(CompoundButton compoundButton) {
        this.f699a = compoundButton;
    }

    void a() {
        Drawable drawableA = androidx.core.widget.d.a(this.f699a);
        if (drawableA != null) {
            if (this.f702d || this.f703e) {
                Drawable drawableMutate = androidx.core.graphics.drawable.a.r(drawableA).mutate();
                if (this.f702d) {
                    androidx.core.graphics.drawable.a.o(drawableMutate, this.f700b);
                }
                if (this.f703e) {
                    androidx.core.graphics.drawable.a.p(drawableMutate, this.f701c);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(this.f699a.getDrawableState());
                }
                this.f699a.setButtonDrawable(drawableMutate);
            }
        }
    }

    int b(int i2) {
        Drawable drawableA;
        return (Build.VERSION.SDK_INT >= 17 || (drawableA = androidx.core.widget.d.a(this.f699a)) == null) ? i2 : i2 + drawableA.getIntrinsicWidth();
    }

    ColorStateList c() {
        return this.f700b;
    }

    PorterDuff.Mode d() {
        return this.f701c;
    }

    void e(AttributeSet attributeSet, int i2) {
        boolean z;
        int iN;
        int iN2;
        Context context = this.f699a.getContext();
        int[] iArr = b.a.j.U0;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        CompoundButton compoundButton = this.f699a;
        b.g.l.b0.o0(compoundButton, compoundButton.getContext(), iArr, attributeSet, b1VarV.r(), i2, 0);
        try {
            int i3 = b.a.j.W0;
            if (!b1VarV.s(i3) || (iN2 = b1VarV.n(i3, 0)) == 0) {
                z = false;
            } else {
                try {
                    CompoundButton compoundButton2 = this.f699a;
                    compoundButton2.setButtonDrawable(b.a.k.a.a.b(compoundButton2.getContext(), iN2));
                    z = true;
                } catch (Resources.NotFoundException unused) {
                    z = false;
                }
            }
            if (!z) {
                int i4 = b.a.j.V0;
                if (b1VarV.s(i4) && (iN = b1VarV.n(i4, 0)) != 0) {
                    CompoundButton compoundButton3 = this.f699a;
                    compoundButton3.setButtonDrawable(b.a.k.a.a.b(compoundButton3.getContext(), iN));
                }
            }
            int i5 = b.a.j.X0;
            if (b1VarV.s(i5)) {
                androidx.core.widget.d.c(this.f699a, b1VarV.c(i5));
            }
            int i6 = b.a.j.Y0;
            if (b1VarV.s(i6)) {
                androidx.core.widget.d.d(this.f699a, i0.e(b1VarV.k(i6, -1), null));
            }
        } finally {
            b1VarV.w();
        }
    }

    void f() {
        if (this.f704f) {
            this.f704f = false;
        } else {
            this.f704f = true;
            a();
        }
    }

    void g(ColorStateList colorStateList) {
        this.f700b = colorStateList;
        this.f702d = true;
        a();
    }

    void h(PorterDuff.Mode mode) {
        this.f701c = mode;
        this.f703e = true;
        a();
    }
}
