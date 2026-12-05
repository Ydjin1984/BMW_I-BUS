package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;

/* JADX INFO: compiled from: NormalSmallIndicator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class i extends c<i> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Path f6402g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f6403h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(Context context) {
        super(context);
        e.t.d.i.g(context, "context");
        this.f6402g = new Path();
        o(a(12.0f));
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void b(Canvas canvas, float f2) {
        e.t.d.i.g(canvas, "canvas");
        canvas.save();
        canvas.rotate(f2 + 90.0f, d(), e());
        canvas.drawPath(this.f6402g, g());
        canvas.restore();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float c() {
        return this.f6403h;
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float j() {
        float fK = k() / 5.0f;
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        return fK + cVarI.getPadding();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void p() {
        this.f6402g.reset();
        Path path = this.f6402g;
        float fD = d();
        float fK = k() / 5.0f;
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        path.moveTo(fD, fK + cVarI.getPadding());
        float fK2 = (k() * 3.0f) / 5.0f;
        com.github.anastr.speedviewlib.c cVarI2 = i();
        if (cVarI2 == null) {
            e.t.d.i.n();
        }
        this.f6403h = fK2 + cVarI2.getPadding();
        this.f6402g.lineTo(d() - l(), this.f6403h);
        this.f6402g.lineTo(d() + l(), this.f6403h);
        this.f6402g.addArc(new RectF(d() - l(), this.f6403h - l(), d() + l(), this.f6403h + l()), 0.0f, 180.0f);
        g().setColor(f());
    }
}
