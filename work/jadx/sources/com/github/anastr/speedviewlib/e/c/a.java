package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;

/* JADX INFO: compiled from: ImageIndicator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a extends c<a> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Drawable f6376g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, Drawable drawable) {
        super(context);
        e.t.d.i.g(context, "context");
        e.t.d.i.g(drawable, "bitmapIndicator");
        this.f6376g = drawable;
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void b(Canvas canvas, float f2) {
        e.t.d.i.g(canvas, "canvas");
        canvas.save();
        canvas.rotate(f2 + 90.0f, d(), e());
        this.f6376g.draw(canvas);
        canvas.restore();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void p() {
        this.f6376g.setBounds(0, 0, (int) k(), (int) k());
    }
}
