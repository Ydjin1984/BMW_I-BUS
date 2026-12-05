package com.google.android.material.snackbar;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import b.g.l.b0;
import c.b.a.b.l;
import com.google.android.material.internal.r;

/* JADX INFO: compiled from: BaseTransientBottomBar.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends FrameLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final View.OnTouchListener f6868b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private c f6869c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private b f6870d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f6871e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final float f6872f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final float f6873g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ColorStateList f6874h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private PorterDuff.Mode f6875i;

    /* JADX INFO: compiled from: BaseTransientBottomBar.java */
    static class a implements View.OnTouchListener {
        a() {
        }

        @Override // android.view.View.OnTouchListener
        @SuppressLint({"ClickableViewAccessibility"})
        public boolean onTouch(View view, MotionEvent motionEvent) {
            return true;
        }
    }

    protected d(Context context, AttributeSet attributeSet) {
        super(com.google.android.material.theme.a.a.c(context, attributeSet, 0, 0), attributeSet);
        Context context2 = getContext();
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, l.V4);
        int i2 = l.c5;
        if (typedArrayObtainStyledAttributes.hasValue(i2)) {
            b0.y0(this, typedArrayObtainStyledAttributes.getDimensionPixelSize(i2, 0));
        }
        this.f6871e = typedArrayObtainStyledAttributes.getInt(l.Y4, 0);
        this.f6872f = typedArrayObtainStyledAttributes.getFloat(l.Z4, 1.0f);
        setBackgroundTintList(c.b.a.b.z.c.a(context2, typedArrayObtainStyledAttributes, l.a5));
        setBackgroundTintMode(r.e(typedArrayObtainStyledAttributes.getInt(l.b5, -1), PorterDuff.Mode.SRC_IN));
        this.f6873g = typedArrayObtainStyledAttributes.getFloat(l.X4, 1.0f);
        typedArrayObtainStyledAttributes.recycle();
        setOnTouchListener(f6868b);
        setFocusable(true);
        if (getBackground() == null) {
            b0.u0(this, a());
        }
    }

    private Drawable a() {
        float dimension = getResources().getDimension(c.b.a.b.d.Y);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dimension);
        gradientDrawable.setColor(c.b.a.b.s.a.g(this, c.b.a.b.b.m, c.b.a.b.b.j, getBackgroundOverlayColorAlpha()));
        if (this.f6874h == null) {
            return androidx.core.graphics.drawable.a.r(gradientDrawable);
        }
        Drawable drawableR = androidx.core.graphics.drawable.a.r(gradientDrawable);
        androidx.core.graphics.drawable.a.o(drawableR, this.f6874h);
        return drawableR;
    }

    float getActionTextColorAlpha() {
        return this.f6873g;
    }

    int getAnimationMode() {
        return this.f6871e;
    }

    float getBackgroundOverlayColorAlpha() {
        return this.f6872f;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        b bVar = this.f6870d;
        if (bVar != null) {
            bVar.onViewAttachedToWindow(this);
        }
        b0.n0(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        b bVar = this.f6870d;
        if (bVar != null) {
            bVar.onViewDetachedFromWindow(this);
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        super.onLayout(z, i2, i3, i4, i5);
        c cVar = this.f6869c;
        if (cVar != null) {
            cVar.a(this, i2, i3, i4, i5);
        }
    }

    void setAnimationMode(int i2) {
        this.f6871e = i2;
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (drawable != null && this.f6874h != null) {
            drawable = androidx.core.graphics.drawable.a.r(drawable.mutate());
            androidx.core.graphics.drawable.a.o(drawable, this.f6874h);
            androidx.core.graphics.drawable.a.p(drawable, this.f6875i);
        }
        super.setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundTintList(ColorStateList colorStateList) {
        this.f6874h = colorStateList;
        if (getBackground() != null) {
            Drawable drawableR = androidx.core.graphics.drawable.a.r(getBackground().mutate());
            androidx.core.graphics.drawable.a.o(drawableR, colorStateList);
            androidx.core.graphics.drawable.a.p(drawableR, this.f6875i);
            if (drawableR != getBackground()) {
                super.setBackgroundDrawable(drawableR);
            }
        }
    }

    @Override // android.view.View
    public void setBackgroundTintMode(PorterDuff.Mode mode) {
        this.f6875i = mode;
        if (getBackground() != null) {
            Drawable drawableR = androidx.core.graphics.drawable.a.r(getBackground().mutate());
            androidx.core.graphics.drawable.a.p(drawableR, mode);
            if (drawableR != getBackground()) {
                super.setBackgroundDrawable(drawableR);
            }
        }
    }

    void setOnAttachStateChangeListener(b bVar) {
        this.f6870d = bVar;
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        setOnTouchListener(onClickListener != null ? null : f6868b);
        super.setOnClickListener(onClickListener);
    }

    void setOnLayoutChangeListener(c cVar) {
        this.f6869c = cVar;
    }
}
