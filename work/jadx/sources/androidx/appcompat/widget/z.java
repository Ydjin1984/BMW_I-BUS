package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.SeekBar;

/* JADX INFO: compiled from: AppCompatSeekBarHelper.java */
/* JADX INFO: loaded from: classes.dex */
class z extends u {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final SeekBar f854d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Drawable f855e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ColorStateList f856f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private PorterDuff.Mode f857g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f858h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f859i;

    z(SeekBar seekBar) {
        super(seekBar);
        this.f856f = null;
        this.f857g = null;
        this.f858h = false;
        this.f859i = false;
        this.f854d = seekBar;
    }

    private void f() {
        Drawable drawable = this.f855e;
        if (drawable != null) {
            if (this.f858h || this.f859i) {
                Drawable drawableR = androidx.core.graphics.drawable.a.r(drawable.mutate());
                this.f855e = drawableR;
                if (this.f858h) {
                    androidx.core.graphics.drawable.a.o(drawableR, this.f856f);
                }
                if (this.f859i) {
                    androidx.core.graphics.drawable.a.p(this.f855e, this.f857g);
                }
                if (this.f855e.isStateful()) {
                    this.f855e.setState(this.f854d.getDrawableState());
                }
            }
        }
    }

    @Override // androidx.appcompat.widget.u
    void c(AttributeSet attributeSet, int i2) {
        super.c(attributeSet, i2);
        Context context = this.f854d.getContext();
        int[] iArr = b.a.j.T;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        SeekBar seekBar = this.f854d;
        b.g.l.b0.o0(seekBar, seekBar.getContext(), iArr, attributeSet, b1VarV.r(), i2, 0);
        Drawable drawableH = b1VarV.h(b.a.j.U);
        if (drawableH != null) {
            this.f854d.setThumb(drawableH);
        }
        j(b1VarV.g(b.a.j.V));
        int i3 = b.a.j.X;
        if (b1VarV.s(i3)) {
            this.f857g = i0.e(b1VarV.k(i3, -1), this.f857g);
            this.f859i = true;
        }
        int i4 = b.a.j.W;
        if (b1VarV.s(i4)) {
            this.f856f = b1VarV.c(i4);
            this.f858h = true;
        }
        b1VarV.w();
        f();
    }

    void g(Canvas canvas) {
        if (this.f855e != null) {
            int max = this.f854d.getMax();
            if (max > 1) {
                int intrinsicWidth = this.f855e.getIntrinsicWidth();
                int intrinsicHeight = this.f855e.getIntrinsicHeight();
                int i2 = intrinsicWidth >= 0 ? intrinsicWidth / 2 : 1;
                int i3 = intrinsicHeight >= 0 ? intrinsicHeight / 2 : 1;
                this.f855e.setBounds(-i2, -i3, i2, i3);
                float width = ((this.f854d.getWidth() - this.f854d.getPaddingLeft()) - this.f854d.getPaddingRight()) / max;
                int iSave = canvas.save();
                canvas.translate(this.f854d.getPaddingLeft(), this.f854d.getHeight() / 2);
                for (int i4 = 0; i4 <= max; i4++) {
                    this.f855e.draw(canvas);
                    canvas.translate(width, 0.0f);
                }
                canvas.restoreToCount(iSave);
            }
        }
    }

    void h() {
        Drawable drawable = this.f855e;
        if (drawable != null && drawable.isStateful() && drawable.setState(this.f854d.getDrawableState())) {
            this.f854d.invalidateDrawable(drawable);
        }
    }

    void i() {
        Drawable drawable = this.f855e;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
    }

    void j(Drawable drawable) {
        Drawable drawable2 = this.f855e;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f855e = drawable;
        if (drawable != null) {
            drawable.setCallback(this.f854d);
            androidx.core.graphics.drawable.a.m(drawable, b.g.l.b0.D(this.f854d));
            if (drawable.isStateful()) {
                drawable.setState(this.f854d.getDrawableState());
            }
            f();
        }
        this.f854d.invalidate();
    }
}
