package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import java.util.List;

/* JADX INFO: compiled from: YAxisRendererHorizontalBarChart.java */
/* JADX INFO: loaded from: classes.dex */
public class k extends j {
    protected Path r;
    protected Path s;
    protected float[] t;

    public k(c.a.a.a.l.i iVar, c.a.a.a.c.i iVar2, c.a.a.a.l.f fVar) {
        super(iVar, iVar2, fVar);
        this.r = new Path();
        this.s = new Path();
        this.t = new float[4];
        this.f3825g.setTextAlign(Paint.Align.LEFT);
    }

    @Override // c.a.a.a.k.a
    public void a(float f2, float f3, boolean z) {
        float f4;
        double d2;
        if (this.f3845a.g() > 10.0f && !this.f3845a.v()) {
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

    @Override // c.a.a.a.k.j
    protected void d(Canvas canvas, float f2, float[] fArr, float f3) {
        this.f3823e.setTypeface(this.f3848h.c());
        this.f3823e.setTextSize(this.f3848h.b());
        this.f3823e.setColor(this.f3848h.a());
        int i2 = this.f3848h.T() ? this.f3848h.n : this.f3848h.n - 1;
        for (int i3 = !this.f3848h.S() ? 1 : 0; i3 < i2; i3++) {
            canvas.drawText(this.f3848h.n(i3), fArr[i3 * 2], f2 - f3, this.f3823e);
        }
    }

    @Override // c.a.a.a.k.j
    protected void e(Canvas canvas) {
        int iSave = canvas.save();
        this.n.set(this.f3845a.o());
        this.n.inset(-this.f3848h.R(), 0.0f);
        canvas.clipRect(this.q);
        c.a.a.a.l.c cVarA = this.f3821c.a(0.0f, 0.0f);
        this.f3849i.setColor(this.f3848h.Q());
        this.f3849i.setStrokeWidth(this.f3848h.R());
        Path path = this.r;
        path.reset();
        path.moveTo(((float) cVarA.f3854e) - 1.0f, this.f3845a.j());
        path.lineTo(((float) cVarA.f3854e) - 1.0f, this.f3845a.f());
        canvas.drawPath(path, this.f3849i);
        canvas.restoreToCount(iSave);
    }

    @Override // c.a.a.a.k.j
    public RectF f() {
        this.k.set(this.f3845a.o());
        this.k.inset(-this.f3820b.r(), 0.0f);
        return this.k;
    }

    @Override // c.a.a.a.k.j
    protected float[] g() {
        int length = this.l.length;
        int i2 = this.f3848h.n;
        if (length != i2 * 2) {
            this.l = new float[i2 * 2];
        }
        float[] fArr = this.l;
        for (int i3 = 0; i3 < fArr.length; i3 += 2) {
            fArr[i3] = this.f3848h.l[i3 / 2];
        }
        this.f3821c.e(fArr);
        return fArr;
    }

    @Override // c.a.a.a.k.j
    protected Path h(Path path, int i2, float[] fArr) {
        path.moveTo(fArr[i2], this.f3845a.j());
        path.lineTo(fArr[i2], this.f3845a.f());
        return path;
    }

    @Override // c.a.a.a.k.j
    public void i(Canvas canvas) {
        float f2;
        if (this.f3848h.f() && this.f3848h.A()) {
            float[] fArrG = g();
            this.f3823e.setTypeface(this.f3848h.c());
            this.f3823e.setTextSize(this.f3848h.b());
            this.f3823e.setColor(this.f3848h.a());
            this.f3823e.setTextAlign(Paint.Align.CENTER);
            float fE = c.a.a.a.l.h.e(2.5f);
            float fA = c.a.a.a.l.h.a(this.f3823e, "Q");
            c.a.a.a.c.i.a aVarI = this.f3848h.I();
            c.a.a.a.c.i.b bVarJ = this.f3848h.J();
            if (aVarI == c.a.a.a.c.i.a.LEFT) {
                f2 = (bVarJ == c.a.a.a.c.i.b.OUTSIDE_CHART ? this.f3845a.j() : this.f3845a.j()) - fE;
            } else {
                f2 = (bVarJ == c.a.a.a.c.i.b.OUTSIDE_CHART ? this.f3845a.f() : this.f3845a.f()) + fA + fE;
            }
            d(canvas, f2, fArrG, this.f3848h.e());
        }
    }

    @Override // c.a.a.a.k.j
    public void j(Canvas canvas) {
        if (this.f3848h.f() && this.f3848h.x()) {
            this.f3824f.setColor(this.f3848h.j());
            this.f3824f.setStrokeWidth(this.f3848h.l());
            if (this.f3848h.I() == c.a.a.a.c.i.a.LEFT) {
                canvas.drawLine(this.f3845a.h(), this.f3845a.j(), this.f3845a.i(), this.f3845a.j(), this.f3824f);
            } else {
                canvas.drawLine(this.f3845a.h(), this.f3845a.f(), this.f3845a.i(), this.f3845a.f(), this.f3824f);
            }
        }
    }

    @Override // c.a.a.a.k.j
    public void l(Canvas canvas) {
        List<c.a.a.a.c.g> listT = this.f3848h.t();
        if (listT == null || listT.size() <= 0) {
            return;
        }
        float[] fArr = this.t;
        float f2 = 0.0f;
        fArr[0] = 0.0f;
        char c2 = 1;
        fArr[1] = 0.0f;
        fArr[2] = 0.0f;
        fArr[3] = 0.0f;
        Path path = this.s;
        path.reset();
        int i2 = 0;
        while (i2 < listT.size()) {
            c.a.a.a.c.g gVar = listT.get(i2);
            if (gVar.f()) {
                int iSave = canvas.save();
                this.q.set(this.f3845a.o());
                this.q.inset(-gVar.n(), f2);
                canvas.clipRect(this.q);
                fArr[0] = gVar.l();
                fArr[2] = gVar.l();
                this.f3821c.e(fArr);
                fArr[c2] = this.f3845a.j();
                fArr[3] = this.f3845a.f();
                path.moveTo(fArr[0], fArr[c2]);
                path.lineTo(fArr[2], fArr[3]);
                this.f3825g.setStyle(Paint.Style.STROKE);
                this.f3825g.setColor(gVar.m());
                this.f3825g.setPathEffect(gVar.i());
                this.f3825g.setStrokeWidth(gVar.n());
                canvas.drawPath(path, this.f3825g);
                path.reset();
                String strJ = gVar.j();
                if (strJ != null && !strJ.equals("")) {
                    this.f3825g.setStyle(gVar.o());
                    this.f3825g.setPathEffect(null);
                    this.f3825g.setColor(gVar.a());
                    this.f3825g.setTypeface(gVar.c());
                    this.f3825g.setStrokeWidth(0.5f);
                    this.f3825g.setTextSize(gVar.b());
                    float fN = gVar.n() + gVar.d();
                    float fE = c.a.a.a.l.h.e(2.0f) + gVar.e();
                    c.a.a.a.c.g.a aVarK = gVar.k();
                    if (aVarK == c.a.a.a.c.g.a.RIGHT_TOP) {
                        float fA = c.a.a.a.l.h.a(this.f3825g, strJ);
                        this.f3825g.setTextAlign(Paint.Align.LEFT);
                        canvas.drawText(strJ, fArr[0] + fN, this.f3845a.j() + fE + fA, this.f3825g);
                    } else if (aVarK == c.a.a.a.c.g.a.RIGHT_BOTTOM) {
                        this.f3825g.setTextAlign(Paint.Align.LEFT);
                        canvas.drawText(strJ, fArr[0] + fN, this.f3845a.f() - fE, this.f3825g);
                    } else if (aVarK == c.a.a.a.c.g.a.LEFT_TOP) {
                        this.f3825g.setTextAlign(Paint.Align.RIGHT);
                        canvas.drawText(strJ, fArr[0] - fN, this.f3845a.j() + fE + c.a.a.a.l.h.a(this.f3825g, strJ), this.f3825g);
                    } else {
                        this.f3825g.setTextAlign(Paint.Align.RIGHT);
                        canvas.drawText(strJ, fArr[0] - fN, this.f3845a.f() - fE, this.f3825g);
                    }
                }
                canvas.restoreToCount(iSave);
            }
            i2++;
            f2 = 0.0f;
            c2 = 1;
        }
    }
}
