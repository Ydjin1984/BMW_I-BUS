package com.google.android.material.internal;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import b.g.l.b0;
import b.g.l.j0;
import b.g.l.v;

/* JADX INFO: compiled from: ScrimInsetsFrameLayout.java */
/* JADX INFO: loaded from: classes.dex */
public class k extends FrameLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Drawable f6819b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Rect f6820c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Rect f6821d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f6822e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f6823f;

    /* JADX INFO: compiled from: ScrimInsetsFrameLayout.java */
    class a implements v {
        a() {
        }

        @Override // b.g.l.v
        public j0 a(View view, j0 j0Var) {
            k kVar = k.this;
            if (kVar.f6820c == null) {
                kVar.f6820c = new Rect();
            }
            k.this.f6820c.set(j0Var.k(), j0Var.m(), j0Var.l(), j0Var.j());
            k.this.a(j0Var);
            k.this.setWillNotDraw(!j0Var.n() || k.this.f6819b == null);
            b0.h0(k.this);
            return j0Var.c();
        }
    }

    public k(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    protected void a(j0 j0Var) {
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        super.draw(canvas);
        int width = getWidth();
        int height = getHeight();
        if (this.f6820c == null || this.f6819b == null) {
            return;
        }
        int iSave = canvas.save();
        canvas.translate(getScrollX(), getScrollY());
        if (this.f6822e) {
            this.f6821d.set(0, 0, width, this.f6820c.top);
            this.f6819b.setBounds(this.f6821d);
            this.f6819b.draw(canvas);
        }
        if (this.f6823f) {
            this.f6821d.set(0, height - this.f6820c.bottom, width, height);
            this.f6819b.setBounds(this.f6821d);
            this.f6819b.draw(canvas);
        }
        Rect rect = this.f6821d;
        Rect rect2 = this.f6820c;
        rect.set(0, rect2.top, rect2.left, height - rect2.bottom);
        this.f6819b.setBounds(this.f6821d);
        this.f6819b.draw(canvas);
        Rect rect3 = this.f6821d;
        Rect rect4 = this.f6820c;
        rect3.set(width - rect4.right, rect4.top, width, height - rect4.bottom);
        this.f6819b.setBounds(this.f6821d);
        this.f6819b.draw(canvas);
        canvas.restoreToCount(iSave);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Drawable drawable = this.f6819b;
        if (drawable != null) {
            drawable.setCallback(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        Drawable drawable = this.f6819b;
        if (drawable != null) {
            drawable.setCallback(null);
        }
    }

    public void setDrawBottomInsetForeground(boolean z) {
        this.f6823f = z;
    }

    public void setDrawTopInsetForeground(boolean z) {
        this.f6822e = z;
    }

    public void setScrimInsetForeground(Drawable drawable) {
        this.f6819b = drawable;
    }

    public k(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.f6821d = new Rect();
        this.f6822e = true;
        this.f6823f = true;
        TypedArray typedArrayH = p.h(context, attributeSet, c.b.a.b.l.C4, i2, c.b.a.b.k.f4085i, new int[0]);
        this.f6819b = typedArrayH.getDrawable(c.b.a.b.l.D4);
        typedArrayH.recycle();
        setWillNotDraw(true);
        b0.C0(this, new a());
    }
}
