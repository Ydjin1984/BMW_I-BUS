package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;

/* JADX INFO: compiled from: SpindleIndicator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class j extends c<j> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Path f6404g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Context context) {
        super(context);
        e.t.d.i.g(context, "context");
        this.f6404g = new Path();
        o(a(16.0f));
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void b(Canvas canvas, float f2) {
        e.t.d.i.g(canvas, "canvas");
        canvas.save();
        canvas.rotate(f2 + 90.0f, d(), e());
        canvas.drawPath(this.f6404g, g());
        canvas.restore();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float j() {
        float fK = k() * 0.18f;
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        return fK + cVarI.getPadding();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void p() {
        this.f6404g.reset();
        this.f6404g.moveTo(d(), e());
        Path path = this.f6404g;
        float fD = d() - l();
        float fK = k() * 0.34f;
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        float padding = fK + cVarI.getPadding();
        float fD2 = d();
        float fK2 = k() * 0.18f;
        com.github.anastr.speedviewlib.c cVarI2 = i();
        if (cVarI2 == null) {
            e.t.d.i.n();
        }
        path.quadTo(fD, padding, fD2, fK2 + cVarI2.getPadding());
        Path path2 = this.f6404g;
        float fD3 = d() + l();
        float fK3 = k() * 0.34f;
        com.github.anastr.speedviewlib.c cVarI3 = i();
        if (cVarI3 == null) {
            e.t.d.i.n();
        }
        path2.quadTo(fD3, fK3 + cVarI3.getPadding(), d(), e());
        g().setColor(f());
    }
}
