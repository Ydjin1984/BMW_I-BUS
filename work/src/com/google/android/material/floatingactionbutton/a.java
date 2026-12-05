package com.google.android.material.floatingactionbutton;

import android.annotation.TargetApi;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import c.b.a.b.c0.k;
import c.b.a.b.c0.l;

/* JADX INFO: compiled from: BorderDrawable.java */
/* JADX INFO: loaded from: classes.dex */
class a extends Drawable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Paint f6740b;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    float f6746h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6747i;
    private int j;
    private int k;
    private int l;
    private int m;
    private k o;
    private ColorStateList p;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f6739a = l.k();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Path f6741c = new Path();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Rect f6742d = new Rect();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final RectF f6743e = new RectF();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final RectF f6744f = new RectF();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final b f6745g = new b();
    private boolean n = true;

    /* JADX INFO: compiled from: BorderDrawable.java */
    private class b extends Drawable.ConstantState {
        private b() {
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable() {
            return a.this;
        }
    }

    a(k kVar) {
        this.o = kVar;
        Paint paint = new Paint(1);
        this.f6740b = paint;
        paint.setStyle(Paint.Style.STROKE);
    }

    private Shader a() {
        Rect rect = this.f6742d;
        copyBounds(rect);
        float fHeight = this.f6746h / rect.height();
        return new LinearGradient(0.0f, rect.top, 0.0f, rect.bottom, new int[]{b.g.e.a.c(this.f6747i, this.m), b.g.e.a.c(this.j, this.m), b.g.e.a.c(b.g.e.a.f(this.j, 0), this.m), b.g.e.a.c(b.g.e.a.f(this.l, 0), this.m), b.g.e.a.c(this.l, this.m), b.g.e.a.c(this.k, this.m)}, new float[]{0.0f, fHeight, 0.5f, 0.5f, 1.0f - fHeight, 1.0f}, Shader.TileMode.CLAMP);
    }

    protected RectF b() {
        this.f6744f.set(getBounds());
        return this.f6744f;
    }

    void c(ColorStateList colorStateList) {
        if (colorStateList != null) {
            this.m = colorStateList.getColorForState(getState(), this.m);
        }
        this.p = colorStateList;
        this.n = true;
        invalidateSelf();
    }

    public void d(float f2) {
        if (this.f6746h != f2) {
            this.f6746h = f2;
            this.f6740b.setStrokeWidth(f2 * 1.3333f);
            this.n = true;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (this.n) {
            this.f6740b.setShader(a());
            this.n = false;
        }
        float strokeWidth = this.f6740b.getStrokeWidth() / 2.0f;
        copyBounds(this.f6742d);
        this.f6743e.set(this.f6742d);
        float fMin = Math.min(this.o.r().a(b()), this.f6743e.width() / 2.0f);
        if (this.o.u(b())) {
            this.f6743e.inset(strokeWidth, strokeWidth);
            canvas.drawRoundRect(this.f6743e, fMin, fMin, this.f6740b);
        }
    }

    void e(int i2, int i3, int i4, int i5) {
        this.f6747i = i2;
        this.j = i3;
        this.k = i4;
        this.l = i5;
    }

    public void f(k kVar) {
        this.o = kVar;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable.ConstantState getConstantState() {
        return this.f6745g;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return this.f6746h > 0.0f ? -3 : -2;
    }

    @Override // android.graphics.drawable.Drawable
    @TargetApi(21)
    public void getOutline(Outline outline) {
        if (this.o.u(b())) {
            outline.setRoundRect(getBounds(), this.o.r().a(b()));
            return;
        }
        copyBounds(this.f6742d);
        this.f6743e.set(this.f6742d);
        this.f6739a.d(this.o, 1.0f, this.f6743e, this.f6741c);
        if (this.f6741c.isConvex()) {
            outline.setConvexPath(this.f6741c);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean getPadding(Rect rect) {
        if (!this.o.u(b())) {
            return true;
        }
        int iRound = Math.round(this.f6746h);
        rect.set(iRound, iRound, iRound, iRound);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        ColorStateList colorStateList = this.p;
        return (colorStateList != null && colorStateList.isStateful()) || super.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        this.n = true;
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        int colorForState;
        ColorStateList colorStateList = this.p;
        if (colorStateList != null && (colorForState = colorStateList.getColorForState(iArr, this.m)) != this.m) {
            this.n = true;
            this.m = colorForState;
        }
        if (this.n) {
            invalidateSelf();
        }
        return this.n;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i2) {
        this.f6740b.setAlpha(i2);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f6740b.setColorFilter(colorFilter);
        invalidateSelf();
    }
}
