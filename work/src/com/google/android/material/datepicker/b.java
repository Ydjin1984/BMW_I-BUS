package com.google.android.material.datepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.widget.TextView;
import b.g.l.b0;

/* JADX INFO: compiled from: CalendarItemStyle.java */
/* JADX INFO: loaded from: classes.dex */
final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Rect f6645a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final ColorStateList f6646b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final ColorStateList f6647c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final ColorStateList f6648d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f6649e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final c.b.a.b.c0.k f6650f;

    private b(ColorStateList colorStateList, ColorStateList colorStateList2, ColorStateList colorStateList3, int i2, c.b.a.b.c0.k kVar, Rect rect) {
        b.g.k.h.c(rect.left);
        b.g.k.h.c(rect.top);
        b.g.k.h.c(rect.right);
        b.g.k.h.c(rect.bottom);
        this.f6645a = rect;
        this.f6646b = colorStateList2;
        this.f6647c = colorStateList;
        this.f6648d = colorStateList3;
        this.f6649e = i2;
        this.f6650f = kVar;
    }

    static b a(Context context, int i2) {
        b.g.k.h.a(i2 != 0, "Cannot create a CalendarItemStyle with a styleResId of 0");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i2, c.b.a.b.l.d3);
        Rect rect = new Rect(typedArrayObtainStyledAttributes.getDimensionPixelOffset(c.b.a.b.l.e3, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(c.b.a.b.l.g3, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(c.b.a.b.l.f3, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(c.b.a.b.l.h3, 0));
        ColorStateList colorStateListA = c.b.a.b.z.c.a(context, typedArrayObtainStyledAttributes, c.b.a.b.l.i3);
        ColorStateList colorStateListA2 = c.b.a.b.z.c.a(context, typedArrayObtainStyledAttributes, c.b.a.b.l.n3);
        ColorStateList colorStateListA3 = c.b.a.b.z.c.a(context, typedArrayObtainStyledAttributes, c.b.a.b.l.l3);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(c.b.a.b.l.m3, 0);
        c.b.a.b.c0.k kVarM = c.b.a.b.c0.k.b(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.j3, 0), typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.k3, 0)).m();
        typedArrayObtainStyledAttributes.recycle();
        return new b(colorStateListA, colorStateListA2, colorStateListA3, dimensionPixelSize, kVarM, rect);
    }

    int b() {
        return this.f6645a.bottom;
    }

    int c() {
        return this.f6645a.top;
    }

    void d(TextView textView) {
        c.b.a.b.c0.g gVar = new c.b.a.b.c0.g();
        c.b.a.b.c0.g gVar2 = new c.b.a.b.c0.g();
        gVar.setShapeAppearanceModel(this.f6650f);
        gVar2.setShapeAppearanceModel(this.f6650f);
        gVar.X(this.f6647c);
        gVar.e0(this.f6649e, this.f6648d);
        textView.setTextColor(this.f6646b);
        Drawable rippleDrawable = Build.VERSION.SDK_INT >= 21 ? new RippleDrawable(this.f6646b.withAlpha(30), gVar, gVar2) : gVar;
        Rect rect = this.f6645a;
        b0.u0(textView, new InsetDrawable(rippleDrawable, rect.left, rect.top, rect.right, rect.bottom));
    }
}
