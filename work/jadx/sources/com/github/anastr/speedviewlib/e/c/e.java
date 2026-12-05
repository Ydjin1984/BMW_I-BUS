package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;

/* JADX INFO: compiled from: LineIndicator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class e extends c<e> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final a f6394g = new a(null);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Path f6395h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final float f6396i;

    /* JADX INFO: compiled from: LineIndicator.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(Context context, float f2) {
        super(context);
        e.t.d.i.g(context, "context");
        this.f6396i = f2;
        this.f6395h = new Path();
        o(a(8.0f));
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void b(Canvas canvas, float f2) {
        e.t.d.i.g(canvas, "canvas");
        canvas.save();
        canvas.rotate(f2 + 90.0f, d(), e());
        canvas.drawPath(this.f6395h, g());
        canvas.restore();
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public float c() {
        return e() * this.f6396i;
    }

    @Override // com.github.anastr.speedviewlib.e.c.c
    public void p() {
        this.f6395h.reset();
        Path path = this.f6395h;
        float fD = d();
        com.github.anastr.speedviewlib.c cVarI = i();
        if (cVarI == null) {
            e.t.d.i.n();
        }
        path.moveTo(fD, cVarI.getPadding());
        this.f6395h.lineTo(d(), e() * this.f6396i);
        g().setStyle(Paint.Style.STROKE);
        g().setStrokeWidth(l());
        g().setColor(f());
    }
}
