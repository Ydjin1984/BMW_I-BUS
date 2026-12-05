package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import java.util.List;

/* JADX INFO: compiled from: XAxisRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public class h extends a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected c.a.a.a.c.h f3846h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected Path f3847i;
    protected float[] j;
    protected RectF k;
    protected float[] l;
    protected RectF m;
    float[] n;
    private Path o;

    public h(c.a.a.a.l.i iVar, c.a.a.a.c.h hVar, c.a.a.a.l.f fVar) {
        super(iVar, fVar, hVar);
        this.f3847i = new Path();
        this.j = new float[2];
        this.k = new RectF();
        this.l = new float[2];
        this.m = new RectF();
        this.n = new float[4];
        this.o = new Path();
        this.f3846h = hVar;
        this.f3823e.setColor(-16777216);
        this.f3823e.setTextAlign(Paint.Align.CENTER);
        this.f3823e.setTextSize(c.a.a.a.l.h.e(10.0f));
    }

    @Override // c.a.a.a.k.a
    public void a(float f2, float f3, boolean z) {
        float f4;
        double d2;
        if (this.f3845a.k() > 10.0f && !this.f3845a.v()) {
            c.a.a.a.l.c cVarB = this.f3821c.b(this.f3845a.h(), this.f3845a.j());
            c.a.a.a.l.c cVarB2 = this.f3821c.b(this.f3845a.i(), this.f3845a.j());
            if (z) {
                f4 = (float) cVarB2.f3854e;
                d2 = cVarB.f3854e;
            } else {
                f4 = (float) cVarB.f3854e;
                d2 = cVarB2.f3854e;
            }
            c.a.a.a.l.c.c(cVarB);
            c.a.a.a.l.c.c(cVarB2);
            f2 = f4;
            f3 = (float) d2;
        }
        b(f2, f3);
    }

    @Override // c.a.a.a.k.a
    protected void b(float f2, float f3) {
        super.b(f2, f3);
        d();
    }

    protected void d() {
        String strU = this.f3846h.u();
        this.f3823e.setTypeface(this.f3846h.c());
        this.f3823e.setTextSize(this.f3846h.b());
        c.a.a.a.l.a aVarB = c.a.a.a.l.h.b(this.f3823e, strU);
        float f2 = aVarB.f3851e;
        float fA = c.a.a.a.l.h.a(this.f3823e, "Q");
        c.a.a.a.l.a aVarQ = c.a.a.a.l.h.q(f2, fA, this.f3846h.I());
        this.f3846h.J = Math.round(f2);
        this.f3846h.K = Math.round(fA);
        this.f3846h.L = Math.round(aVarQ.f3851e);
        this.f3846h.M = Math.round(aVarQ.f3852f);
        c.a.a.a.l.a.c(aVarQ);
        c.a.a.a.l.a.c(aVarB);
    }

    protected void e(Canvas canvas, float f2, float f3, Path path) {
        path.moveTo(f2, this.f3845a.f());
        path.lineTo(f2, this.f3845a.j());
        canvas.drawPath(path, this.f3822d);
        path.reset();
    }

    protected void f(Canvas canvas, String str, float f2, float f3, c.a.a.a.l.d dVar, float f4) {
        c.a.a.a.l.h.g(canvas, str, f2, f3, this.f3823e, dVar, f4);
    }

    protected void g(Canvas canvas, float f2, c.a.a.a.l.d dVar) {
        float fI = this.f3846h.I();
        boolean zW = this.f3846h.w();
        int i2 = this.f3846h.n * 2;
        float[] fArr = new float[i2];
        for (int i3 = 0; i3 < i2; i3 += 2) {
            if (zW) {
                fArr[i3] = this.f3846h.m[i3 / 2];
            } else {
                fArr[i3] = this.f3846h.l[i3 / 2];
            }
        }
        this.f3821c.e(fArr);
        for (int i4 = 0; i4 < i2; i4 += 2) {
            float fD = fArr[i4];
            if (this.f3845a.C(fD)) {
                c.a.a.a.e.c cVarV = this.f3846h.v();
                c.a.a.a.c.h hVar = this.f3846h;
                int i5 = i4 / 2;
                String strA = cVarV.a(hVar.l[i5], hVar);
                if (this.f3846h.K()) {
                    int i6 = this.f3846h.n;
                    if (i5 == i6 - 1 && i6 > 1) {
                        float fD2 = c.a.a.a.l.h.d(this.f3823e, strA);
                        if (fD2 > this.f3845a.H() * 2.0f && fD + fD2 > this.f3845a.m()) {
                            fD -= fD2 / 2.0f;
                        }
                    } else if (i4 == 0) {
                        fD += c.a.a.a.l.h.d(this.f3823e, strA) / 2.0f;
                    }
                }
                f(canvas, strA, fD, f2, dVar, fI);
            }
        }
    }

    public RectF h() {
        this.k.set(this.f3845a.o());
        this.k.inset(-this.f3820b.r(), 0.0f);
        return this.k;
    }

    public void i(Canvas canvas) {
        if (this.f3846h.f() && this.f3846h.A()) {
            float fE = this.f3846h.e();
            this.f3823e.setTypeface(this.f3846h.c());
            this.f3823e.setTextSize(this.f3846h.b());
            this.f3823e.setColor(this.f3846h.a());
            c.a.a.a.l.d dVarC = c.a.a.a.l.d.c(0.0f, 0.0f);
            if (this.f3846h.J() == c.a.a.a.c.h.a.TOP) {
                dVarC.f3858f = 0.5f;
                dVarC.f3859g = 1.0f;
                g(canvas, this.f3845a.j() - fE, dVarC);
            } else if (this.f3846h.J() == c.a.a.a.c.h.a.TOP_INSIDE) {
                dVarC.f3858f = 0.5f;
                dVarC.f3859g = 1.0f;
                g(canvas, this.f3845a.j() + fE + this.f3846h.M, dVarC);
            } else if (this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM) {
                dVarC.f3858f = 0.5f;
                dVarC.f3859g = 0.0f;
                g(canvas, this.f3845a.f() + fE, dVarC);
            } else if (this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM_INSIDE) {
                dVarC.f3858f = 0.5f;
                dVarC.f3859g = 0.0f;
                g(canvas, (this.f3845a.f() - fE) - this.f3846h.M, dVarC);
            } else {
                dVarC.f3858f = 0.5f;
                dVarC.f3859g = 1.0f;
                g(canvas, this.f3845a.j() - fE, dVarC);
                dVarC.f3858f = 0.5f;
                dVarC.f3859g = 0.0f;
                g(canvas, this.f3845a.f() + fE, dVarC);
            }
            c.a.a.a.l.d.f(dVarC);
        }
    }

    public void j(Canvas canvas) {
        if (this.f3846h.x() && this.f3846h.f()) {
            this.f3824f.setColor(this.f3846h.j());
            this.f3824f.setStrokeWidth(this.f3846h.l());
            this.f3824f.setPathEffect(this.f3846h.k());
            if (this.f3846h.J() == c.a.a.a.c.h.a.TOP || this.f3846h.J() == c.a.a.a.c.h.a.TOP_INSIDE || this.f3846h.J() == c.a.a.a.c.h.a.BOTH_SIDED) {
                canvas.drawLine(this.f3845a.h(), this.f3845a.j(), this.f3845a.i(), this.f3845a.j(), this.f3824f);
            }
            if (this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM || this.f3846h.J() == c.a.a.a.c.h.a.BOTTOM_INSIDE || this.f3846h.J() == c.a.a.a.c.h.a.BOTH_SIDED) {
                canvas.drawLine(this.f3845a.h(), this.f3845a.f(), this.f3845a.i(), this.f3845a.f(), this.f3824f);
            }
        }
    }

    public void k(Canvas canvas) {
        if (this.f3846h.z() && this.f3846h.f()) {
            int iSave = canvas.save();
            canvas.clipRect(h());
            if (this.j.length != this.f3820b.n * 2) {
                this.j = new float[this.f3846h.n * 2];
            }
            float[] fArr = this.j;
            for (int i2 = 0; i2 < fArr.length; i2 += 2) {
                float[] fArr2 = this.f3846h.l;
                int i3 = i2 / 2;
                fArr[i2] = fArr2[i3];
                fArr[i2 + 1] = fArr2[i3];
            }
            this.f3821c.e(fArr);
            o();
            Path path = this.f3847i;
            path.reset();
            for (int i4 = 0; i4 < fArr.length; i4 += 2) {
                e(canvas, fArr[i4], fArr[i4 + 1], path);
            }
            canvas.restoreToCount(iSave);
        }
    }

    public void l(Canvas canvas, c.a.a.a.c.g gVar, float[] fArr, float f2) {
        String strJ = gVar.j();
        if (strJ == null || strJ.equals("")) {
            return;
        }
        this.f3825g.setStyle(gVar.o());
        this.f3825g.setPathEffect(null);
        this.f3825g.setColor(gVar.a());
        this.f3825g.setStrokeWidth(0.5f);
        this.f3825g.setTextSize(gVar.b());
        float fN = gVar.n() + gVar.d();
        c.a.a.a.c.g.a aVarK = gVar.k();
        if (aVarK == c.a.a.a.c.g.a.RIGHT_TOP) {
            float fA = c.a.a.a.l.h.a(this.f3825g, strJ);
            this.f3825g.setTextAlign(Paint.Align.LEFT);
            canvas.drawText(strJ, fArr[0] + fN, this.f3845a.j() + f2 + fA, this.f3825g);
        } else if (aVarK == c.a.a.a.c.g.a.RIGHT_BOTTOM) {
            this.f3825g.setTextAlign(Paint.Align.LEFT);
            canvas.drawText(strJ, fArr[0] + fN, this.f3845a.f() - f2, this.f3825g);
        } else if (aVarK != c.a.a.a.c.g.a.LEFT_TOP) {
            this.f3825g.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText(strJ, fArr[0] - fN, this.f3845a.f() - f2, this.f3825g);
        } else {
            this.f3825g.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText(strJ, fArr[0] - fN, this.f3845a.j() + f2 + c.a.a.a.l.h.a(this.f3825g, strJ), this.f3825g);
        }
    }

    public void m(Canvas canvas, c.a.a.a.c.g gVar, float[] fArr) {
        float[] fArr2 = this.n;
        fArr2[0] = fArr[0];
        fArr2[1] = this.f3845a.j();
        float[] fArr3 = this.n;
        fArr3[2] = fArr[0];
        fArr3[3] = this.f3845a.f();
        this.o.reset();
        Path path = this.o;
        float[] fArr4 = this.n;
        path.moveTo(fArr4[0], fArr4[1]);
        Path path2 = this.o;
        float[] fArr5 = this.n;
        path2.lineTo(fArr5[2], fArr5[3]);
        this.f3825g.setStyle(Paint.Style.STROKE);
        this.f3825g.setColor(gVar.m());
        this.f3825g.setStrokeWidth(gVar.n());
        this.f3825g.setPathEffect(gVar.i());
        canvas.drawPath(this.o, this.f3825g);
    }

    public void n(Canvas canvas) {
        List<c.a.a.a.c.g> listT = this.f3846h.t();
        if (listT == null || listT.size() <= 0) {
            return;
        }
        float[] fArr = this.l;
        fArr[0] = 0.0f;
        fArr[1] = 0.0f;
        for (int i2 = 0; i2 < listT.size(); i2++) {
            c.a.a.a.c.g gVar = listT.get(i2);
            if (gVar.f()) {
                int iSave = canvas.save();
                this.m.set(this.f3845a.o());
                this.m.inset(-gVar.n(), 0.0f);
                canvas.clipRect(this.m);
                fArr[0] = gVar.l();
                fArr[1] = 0.0f;
                this.f3821c.e(fArr);
                m(canvas, gVar, fArr);
                l(canvas, gVar, fArr, gVar.e() + 2.0f);
                canvas.restoreToCount(iSave);
            }
        }
    }

    protected void o() {
        this.f3822d.setColor(this.f3846h.p());
        this.f3822d.setStrokeWidth(this.f3846h.r());
        this.f3822d.setPathEffect(this.f3846h.q());
    }
}
