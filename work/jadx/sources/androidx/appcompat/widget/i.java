package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.CheckedTextView;

/* JADX INFO: compiled from: AppCompatCheckedTextViewHelper.java */
/* JADX INFO: loaded from: classes.dex */
class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final CheckedTextView f684a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ColorStateList f685b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private PorterDuff.Mode f686c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f687d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f688e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f689f;

    i(CheckedTextView checkedTextView) {
        this.f684a = checkedTextView;
    }

    void a() {
        Drawable drawableA = androidx.core.widget.c.a(this.f684a);
        if (drawableA != null) {
            if (this.f687d || this.f688e) {
                Drawable drawableMutate = androidx.core.graphics.drawable.a.r(drawableA).mutate();
                if (this.f687d) {
                    androidx.core.graphics.drawable.a.o(drawableMutate, this.f685b);
                }
                if (this.f688e) {
                    androidx.core.graphics.drawable.a.p(drawableMutate, this.f686c);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(this.f684a.getDrawableState());
                }
                this.f684a.setCheckMarkDrawable(drawableMutate);
            }
        }
    }

    ColorStateList b() {
        return this.f685b;
    }

    PorterDuff.Mode c() {
        return this.f686c;
    }

    void d(AttributeSet attributeSet, int i2) {
        boolean z;
        int iN;
        int iN2;
        Context context = this.f684a.getContext();
        int[] iArr = b.a.j.P0;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        CheckedTextView checkedTextView = this.f684a;
        b.g.l.b0.o0(checkedTextView, checkedTextView.getContext(), iArr, attributeSet, b1VarV.r(), i2, 0);
        try {
            int i3 = b.a.j.R0;
            if (!b1VarV.s(i3) || (iN2 = b1VarV.n(i3, 0)) == 0) {
                z = false;
            } else {
                try {
                    CheckedTextView checkedTextView2 = this.f684a;
                    checkedTextView2.setCheckMarkDrawable(b.a.k.a.a.b(checkedTextView2.getContext(), iN2));
                    z = true;
                } catch (Resources.NotFoundException unused) {
                    z = false;
                }
            }
            if (!z) {
                int i4 = b.a.j.Q0;
                if (b1VarV.s(i4) && (iN = b1VarV.n(i4, 0)) != 0) {
                    CheckedTextView checkedTextView3 = this.f684a;
                    checkedTextView3.setCheckMarkDrawable(b.a.k.a.a.b(checkedTextView3.getContext(), iN));
                }
            }
            int i5 = b.a.j.S0;
            if (b1VarV.s(i5)) {
                androidx.core.widget.c.b(this.f684a, b1VarV.c(i5));
            }
            int i6 = b.a.j.T0;
            if (b1VarV.s(i6)) {
                androidx.core.widget.c.c(this.f684a, i0.e(b1VarV.k(i6, -1), null));
            }
        } finally {
            b1VarV.w();
        }
    }

    void e() {
        if (this.f689f) {
            this.f689f = false;
        } else {
            this.f689f = true;
            a();
        }
    }

    void f(ColorStateList colorStateList) {
        this.f685b = colorStateList;
        this.f687d = true;
        a();
    }

    void g(PorterDuff.Mode mode) {
        this.f686c = mode;
        this.f688e = true;
        a();
    }
}
