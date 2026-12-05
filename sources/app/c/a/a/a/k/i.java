package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import com.github.mikephil.charting.charts.BarChart;
import java.util.List;

/* JADX INFO: compiled from: XAxisRendererHorizontalBarChart.java */
/* JADX INFO: loaded from: classes.dex */
public class i extends h {
    protected BarChart p;
    protected Path q;

    public i(c.a.a.a.l.i iVar, c.a.a.a.c.h hVar, c.a.a.a.l.f fVar, BarChart barChart) {
        super(iVar, hVar, fVar);
        this.q = new Path();
        this.p = barChart;
    }

    @Override // c.a.a.a.k.h, c.a.a.a.k.a
    public void a(float f2, float f3, boolean z) {
        float f4;
        double d2;
        if (this.f3845a.k() > 10.0f && !this.f3845a.w()) {
            c.a.a.a.l.c cVarB = this.f3821c.b(this.f3845a.h(), this.f3845a.f());
            c.a.a.a.l.c cVarB2 = this.f3821c.b(this.f3845a.h(), this.f3845a.j());
            if (z) {
                f4 = (float) cVarB2.f3855f;
                d2 = cVarB.f3855f;
            } else {
                f4 = (float) cVarB.f3855f;
                d2 = cVarB2.f3855f;
            }
            c.a.a.a.l.c.c(cVarB);
            c.a.a.a.l.c.c(cVarB2);
            f2 = f4;
            f3 = (float) d2;
        }
        b(f2, f3);
    }

    @Override // c.a.a.a.k.h
    protected void d() {
        this.f3823e.setTypeface(this.f3846h.c());
        this.f3823e.setTextSize(this.f3846h.b());
        c.a.a.a.l.a aVarB = c.a.a.a.l.h.b(this.f3823e, this.f3846h.u());
        float fD = (int) (aVarB.f3851e + (this.f3846h.d() * 3.5f));
        float f2 = aVarB.f3852f;
        c.a.a.a.l.a aVarQ = c.a.a.a.l.h.q(aVarB.f3851e, f2, this.f3846h.I());
        this.f3846h.J = Math.round(fD);
        this.f3846h.K = Math.round(f2);
        c.a.a.a.c.h hVar = this.f3846h;
        hVar.L = (int) (aVarQ.f3851e + (hVar.d() * 3.5f));
        this.f3846h.M = Math.round(aVarQ.f3852f);
        c.a.a.a.l.a.c(aVarQ);
    }

    @Override // c.a.a.a.k.h
    protected void e(Canvas canvas, float f2, float f3, Path path) {
        path.moveTo(this.f3845a.i(), f3);
        path.lineTo(this.f3845a.h(), f3);
        canvas.drawPath(path, this.f3822d);
        path.reset();
    }

    @Override // c.a.a.a.k.h
    protected void g(Canvas canvas, float f2, c.a.a.a.l.d dVar) {
        float fI = this.f3846h.I();
        boolean zW = this.f3846h.w();
        int i2 = this.f3846h.n * 2;
        float[] fArr = new float[i2];
        for (int i3 = 0; i3 < i2; i3 += 2) {
            if (zW) {
                fArr[i3 + 1] = this.f3846h.m[i3 / 2];
            } else {
                fArr[i3 + 1] = this.f3846h.l[i3 / 2];
            }
        }
        this.f3821c.e(fArr);
        for (int i4 = 0; i4 < i2; i4 += 2) {
            float f3 = fArr[i4 + 1];
            if (this.f3845a.D(f3)) {
                c.a.a.a.e.c cVarV = this.f3846h.v();
                c.a.a.a.c.h hVar = this.f3846h;
                f(canvas, cVarV.a(hVar.l[i4 / 2], hVar), f2, f3, dVar, fI);
            }
        }
    }

    @Override // c.a.a.a.k.h
    public RectF h() {
        this.k.set(this.f3845a.o());
        this.k.inset(0.0f, -this.f3820b.r());
        return this.k;
    }

    @Override // c.a.a.a.k.h
    public void i(Canvas canvas) {
        if (this.f3846h.f() && this.f3846h.A()) {
            float fD = this.f3846h.d();
            this.f3823e.setTypeface(this.f3846h.c());
            this.f3823e.setTextSize(this.f3846h.b());
            this.f3823e.setColor(this.f3846h.a());
            c.a.a.a.l.d dVarC = c.a.a.a.l.d.c(0.0f, 0.0f);
            if (this.f3846h.J() == c.a.a.a.c.h.a.TOP) {
                dVarC.f3858f = 0.0f;
                dVarC.f3859g = 0.5f;
                g(canvas, this.f3845a.i() + fD, dVarC);
            } else if (this.f3846h.J() == c.a.a.a.c.h.a.TOP_INSIDE) {
                dVarC.f3858f = 1.0f;
                dVarC.f3859g = 0.5f;
                g(canvas, this.f3845a.i() - fD, dVarC);
            } else if (this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM) {
                dVarC.f3858f = 1.0f;
                dVarC.f3859g = 0.5f;
                g(canvas, this.f3845a.h() - fD, dVarC);
            } else if (this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM_INSIDE) {
                dVarC.f3858f = 1.0f;
                dVarC.f3859g = 0.5f;
                g(canvas, this.f3845a.h() + fD, dVarC);
            } else {
                dVarC.f3858f = 0.0f;
                dVarC.f3859g = 0.5f;
                g(canvas, this.f3845a.i() + fD, dVarC);
                dVarC.f3858f = 1.0f;
                dVarC.f3859g = 0.5f;
                g(canvas, this.f3845a.h() - fD, dVarC);
            }
            c.a.a.a.l.d.f(dVarC);
        }
    }

    @Override // c.a.a.a.k.h
    public void j(Canvas canvas) {
        if (this.f3846h.x() && this.f3846h.f()) {
            this.f3824f.setColor(this.f3846h.j());
            this.f3824f.setStrokeWidth(this.f3846h.l());
            if (this.f3846h.J() == c.a.a.a.c.h.a.TOP || this.f3846h.J() == c.a.a.a.c.h.a.TOP_INSIDE || this.f3846h.J() == c.a.a.a.c.h.a.BOTH_SIDED) {
                canvas.drawLine(this.f3845a.i(), this.f3845a.j(), this.f3845a.i(), this.f3845a.f(), this.f3824f);
            }
            if (this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM || this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM_INSIDE || this.f3846h.J() == c.a.a.a.c.h.a.BOTH_SIDED) {
                canvas.drawLine(this.f3845a.h(), this.f3845a.j(), this.f3845a.h(), this.f3845a.f(), this.f3824f);
            }
        }
    }

    @Override // c.a.a.a.k.h
    public void n(Canvas canvas) {
        List<c.a.a.a.c.g> listT = this.f3846h.t();
        if (listT == null || listT.size() <= 0) {
            return;
        }
        float[] fArr = this.l;
        fArr[0] = 0.0f;
        fArr[1] = 0.0f;
        Path path = this.q;
        path.reset();
        for (int i2 = 0; i2 < listT.size(); i2++) {
            c.a.a.a.c.g gVar = listT.get(i2);
            if (gVar.f()) {
                int iSave = canvas.save();
                this.m.set(this.f3845a.o());
                this.m.inset(0.0f, -gVar.n());
                canvas.clipRect(this.m);
                this.f3825g.setStyle(Paint.Style.STROKE);
                this.f3825g.setColor(gVar.m());
                this.f3825g.setStrokeWidth(gVar.n());
                this.f3825g.setPathEffect(gVar.i());
                fArr[1] = gVar.l();
                this.f3821c.e(fArr);
                path.moveTo(this.f3845a.h(), fArr[1]);
                path.lineTo(this.f3845a.i(), fArr[1]);
                canvas.drawPath(path, this.f3825g);
                path.reset();
                String strJ = gVar.j();
                if (strJ != null && !strJ.equals("")) {
                    this.f3825g.setStyle(gVar.o());
                    this.f3825g.setPathEffect(null);
                    this.f3825g.setColor(gVar.a());
                    this.f3825g.setStrokeWidth(0.5f);
                    this.f3825g.setTextSize(gVar.b());
                    float fA = c.a.a.a.l.h.a(this.f3825g, strJ);
                    float fE = c.a.a.a.l.h.e(4.0f) + gVar.d();
                    float fN = gVar.n() + fA + gVar.e();
                    c.a.a.a.c.g.a aVarK = gVar.k();
                    if (aVarK == c.a.a.a.c.g.a.RIGHT_TOP) {
                        this.f3825g.setTextAlign(Paint.Align.RIGHT);
                        canvas.drawText(strJ, this.f3845a.i() - fE, (fArr[1] - fN) + fA, this.f3825g);
                    } else if (aVarK == c.a.a.a.c.g.a.RIGHT_BOTTOM) {
                        this.f3825g.setTextAlign(Paint.Align.RIGHT);
                        canvas.drawText(strJ, this.f3845a.i() - fE, fArr[1] + fN, this.f3825g);
                    } else if (aVarK == c.a.a.a.c.g.a.LEFT_TOP) {
                        this.f3825g.setTextAlign(Paint.Align.LEFT);
                        canvas.drawText(strJ, this.f3845a.h() + fE, (fArr[1] - fN) + fA, this.f3825g);
                    } else {
                        this.f3825g.setTextAlign(Paint.Align.LEFT);
                        canvas.drawText(strJ, this.f3845a.G() + fE, fArr[1] + fN, this.f3825g);
                    }
                }
                canvas.restoreToCount(iSave);
            }
        }
    }
}
