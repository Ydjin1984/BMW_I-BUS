package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Path;
import android.graphics.Shader;

/* JADX INFO: compiled from: TriangleIndicator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class k extends c<k> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Path f6405g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f6406h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(Context context) {
        super(context);
        e.t.d.i.g(context, "context");
        this.f6405g = new Path();
        o(a(25.0f));
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void b(Canvas canvas, float f2) {
        e.t.d.i.g(canvas, "canvas");
        canvas.save();
        canvas.rotate(f2 + 90.0f, d(), e());
        canvas.drawPath(this.f6405g, g());
        canvas.restore();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float c() {
        return this.f6406h + l();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float j() {
        return this.f6406h;
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void p() {
        this.f6405g = new Path();
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        float padding = cVarI.getPadding();
        com.github.anastr.speedviewlib.c cVarI2 = i();
        if (cVarI2 == null) {
            e.t.d.i.n();
        }
        this.f6406h = padding + cVarI2.getSpeedometerWidth() + a(5.0f);
        this.f6405g.moveTo(d(), this.f6406h);
        this.f6405g.lineTo(d() - l(), this.f6406h + l());
        this.f6405g.lineTo(d() + l(), this.f6406h + l());
        this.f6405g.moveTo(0.0f, 0.0f);
        g().setShader(new LinearGradient(d(), this.f6406h, d(), this.f6406h + l(), f(), Color.argb(0, Color.red(f()), Color.green(f()), Color.blue(f())), Shader.TileMode.CLAMP));
    }
}
