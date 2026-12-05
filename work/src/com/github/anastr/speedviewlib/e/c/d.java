package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;

/* JADX INFO: compiled from: KiteIndicator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d extends c<d> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Path f6392g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f6393h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context) {
        super(context);
        e.t.d.i.g(context, "context");
        this.f6392g = new Path();
        o(a(12.0f));
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void b(Canvas canvas, float f2) {
        e.t.d.i.g(canvas, "canvas");
        canvas.save();
        canvas.rotate(f2 + 90.0f, d(), e());
        canvas.drawPath(this.f6392g, g());
        canvas.restore();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float c() {
        return this.f6393h;
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void p() {
        this.f6392g.reset();
        Path path = this.f6392g;
        float fD = d();
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        path.moveTo(fD, cVarI.getPadding());
        float fK = k() * 0.5f;
        com.github.anastr.speedviewlib.c cVarI2 = i();
        if (cVarI2 == null) {
            e.t.d.i.n();
        }
        this.f6393h = fK + cVarI2.getPadding();
        this.f6392g.lineTo(d() - l(), this.f6393h);
        this.f6392g.lineTo(d(), this.f6393h + l());
        this.f6392g.lineTo(d() + l(), this.f6393h);
        g().setColor(f());
    }
}
