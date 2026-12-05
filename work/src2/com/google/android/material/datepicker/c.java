package com.google.android.material.datepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Paint;

/* JADX INFO: compiled from: CalendarStyle.java */
/* JADX INFO: loaded from: classes.dex */
final class c {
    final b f6651a;
    final b f6652b;
    final b f6653c;
    final b f6654d;
    final b f6655e;
    final b f6656f;
    final b f6657g;
    final Paint f6658h;

    c(Context context) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(c.b.a.b.z.b.c(context, c.b.a.b.b.u, h.class.getCanonicalName()), c.b.a.b.l.U2);
        this.f6651a = b.a(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.X2, 0));
        this.f6657g = b.a(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.V2, 0));
        this.f6652b = b.a(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.W2, 0));
        this.f6653c = b.a(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.Y2, 0));
        ColorStateList colorStateListA = c.b.a.b.z.c.a(context, typedArrayObtainStyledAttributes, c.b.a.b.l.Z2);
        this.f6654d = b.a(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.b3, 0));
        this.f6655e = b.a(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.a3, 0));
        this.f6656f = b.a(context, typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.c3, 0));
        Paint paint = new Paint();
        this.f6658h = paint;
        paint.setColor(colorStateListA.getDefaultColor());
        typedArrayObtainStyledAttributes.recycle();
    }
}
