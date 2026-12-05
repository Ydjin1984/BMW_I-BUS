package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;

/* JADX INFO: compiled from: NormalIndicator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class h extends c<h> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Path f6400g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f6401h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(Context context) {
        super(context);
        e.t.d.i.g(context, "context");
        this.f6400g = new Path();
        o(a(12.0f));
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void b(Canvas canvas, float f2) {
        e.t.d.i.g(canvas, "canvas");
        canvas.save();
        canvas.rotate(f2 + 90.0f, d(), e());
        canvas.drawPath(this.f6400g, g());
        canvas.restore();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float c() {
        return this.f6401h;
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void p() {
        this.f6400g.reset();
        Path path = this.f6400g;
        float fD = d();
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        path.moveTo(fD, cVarI.getPadding());
        float fK = (k() * 2.0f) / 3.0f;
        com.github.anastr.speedviewlib.c cVarI2 = i();
        if (cVarI2 == null) {
            e.t.d.i.n();
        }
        this.f6401h = fK + cVarI2.getPadding();
        this.f6400g.lineTo(d() - l(), this.f6401h);
        this.f6400g.lineTo(d() + l(), this.f6401h);
        this.f6400g.addArc(new RectF(d() - l(), this.f6401h - l(), d() + l(), this.f6401h + l()), 0.0f, 180.0f);
        g().setColor(f());
    }
}
