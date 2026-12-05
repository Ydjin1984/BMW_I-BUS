package c.a.a.a.k;

import android.graphics.Paint;

/* JADX INFO: compiled from: AxisRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a extends g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected c.a.a.a.c.a f3820b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected c.a.a.a.l.f f3821c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Paint f3822d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Paint f3823e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected Paint f3824f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected Paint f3825g;

    public a(c.a.a.a.l.i iVar, c.a.a.a.l.f fVar, c.a.a.a.c.a aVar) {
        super(iVar);
        this.f3821c = fVar;
        this.f3820b = aVar;
        if (this.f3845a != null) {
            this.f3823e = new Paint(1);
            Paint paint = new Paint();
            this.f3822d = paint;
            paint.setColor(-7829368);
            this.f3822d.setStrokeWidth(1.0f);
            this.f3822d.setStyle(Paint.Style.STROKE);
            this.f3822d.setAlpha(90);
            Paint paint2 = new Paint();
            this.f3824f = paint2;
            paint2.setColor(-16777216);
            this.f3824f.setStrokeWidth(1.0f);
            this.f3824f.setStyle(Paint.Style.STROKE);
            Paint paint3 = new Paint(1);
            this.f3825g = paint3;
            paint3.setStyle(Paint.Style.STROKE);
        }
    }

    public void a(float f2, float f3, boolean z) {
        float f4;
        double d2;
        c.a.a.a.l.i iVar = this.f3845a;
        if (iVar != null && iVar.k() > 10.0f && !this.f3845a.w()) {
            c.a.a.a.l.c cVarB = this.f3821c.b(this.f3845a.h(), this.f3845a.j());
            c.a.a.a.l.c cVarB2 = this.f3821c.b(this.f3845a.h(), this.f3845a.f());
            if (z) {
                f4 = (float) cVarB.f3855f;
                d2 = cVarB2.f3855f;
            } else {
                f4 = (float) cVarB2.f3855f;
                d2 = cVarB.f3855f;
            }
            c.a.a.a.l.c.c(cVarB);
            c.a.a.a.l.c.c(cVarB2);
            f2 = f4;
            f3 = (float) d2;
        }
        b(f2, f3);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v10 */
    /* JADX WARN: Type inference failed for: r6v11 */
    /* JADX WARN: Type inference failed for: r6v3, types: [boolean] */
    /* JADX WARN: Type inference failed for: r6v5, types: [int] */
    protected void b(float f2, float f3) {
        double dCeil;
        double dT;
        float f4 = f2;
        int iS = this.f3820b.s();
        double dAbs = Math.abs(f3 - f4);
        if (iS == 0 || dAbs <= 0.0d || Double.isInfinite(dAbs)) {
            c.a.a.a.c.a aVar = this.f3820b;
            aVar.l = new float[0];
            aVar.m = new float[0];
            aVar.n = 0;
            return;
        }
        double d2 = iS;
        Double.isNaN(dAbs);
        Double.isNaN(d2);
        double dV = c.a.a.a.l.h.v(dAbs / d2);
        if (this.f3820b.D() && dV < this.f3820b.o()) {
            dV = this.f3820b.o();
        }
        double dV2 = c.a.a.a.l.h.v(Math.pow(10.0d, (int) Math.log10(dV)));
        Double.isNaN(dV2);
        if (((int) (dV / dV2)) > 5) {
            Double.isNaN(dV2);
            dV = Math.floor(dV2 * 10.0d);
        }
        int iW = this.f3820b.w();
        if (this.f3820b.C()) {
            dV = ((float) dAbs) / (iS - 1);
            c.a.a.a.c.a aVar2 = this.f3820b;
            aVar2.n = iS;
            if (aVar2.l.length < iS) {
                aVar2.l = new float[iS];
            }
            for (int i2 = 0; i2 < iS; i2++) {
                this.f3820b.l[i2] = f4;
                double d3 = f4;
                Double.isNaN(d3);
                Double.isNaN(dV);
                f4 = (float) (d3 + dV);
            }
        } else {
            if (dV == 0.0d) {
                dCeil = 0.0d;
            } else {
                double d4 = f4;
                Double.isNaN(d4);
                dCeil = Math.ceil(d4 / dV) * dV;
            }
            if (this.f3820b.w()) {
                dCeil -= dV;
            }
            if (dV == 0.0d) {
                dT = 0.0d;
            } else {
                double d5 = f3;
                Double.isNaN(d5);
                dT = c.a.a.a.l.h.t(Math.floor(d5 / dV) * dV);
            }
            if (dV != 0.0d) {
                double d6 = dCeil;
                iW = iW;
                while (d6 <= dT) {
                    d6 += dV;
                    iW++;
                }
            }
            c.a.a.a.c.a aVar3 = this.f3820b;
            aVar3.n = iW;
            if (aVar3.l.length < iW) {
                aVar3.l = new float[iW];
            }
            for (int i3 = 0; i3 < iW; i3++) {
                if (dCeil == 0.0d) {
                    dCeil = 0.0d;
                }
                this.f3820b.l[i3] = (float) dCeil;
                dCeil += dV;
            }
            iS = iW;
        }
        if (dV < 1.0d) {
            this.f3820b.o = (int) Math.ceil(-Math.log10(dV));
        } else {
            this.f3820b.o = 0;
        }
        if (this.f3820b.w()) {
            c.a.a.a.c.a aVar4 = this.f3820b;
            if (aVar4.m.length < iS) {
                aVar4.m = new float[iS];
            }
            float f5 = ((float) dV) / 2.0f;
            for (int i4 = 0; i4 < iS; i4++) {
                c.a.a.a.c.a aVar5 = this.f3820b;
                aVar5.m[i4] = aVar5.l[i4] + f5;
            }
        }
    }

    public Paint c() {
        return this.f3823e;
    }
}
