package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import java.util.List;

/* JADX INFO: compiled from: YAxisRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public class j extends a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected c.a.a.a.c.i f3848h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected Paint f3849i;
    protected Path j;
    protected RectF k;
    protected float[] l;
    protected Path m;
    protected RectF n;
    protected Path o;
    protected float[] p;
    protected RectF q;

    public j(c.a.a.a.l.i iVar, c.a.a.a.c.i iVar2, c.a.a.a.l.f fVar) {
        super(iVar, fVar, iVar2);
        this.j = new Path();
        this.k = new RectF();
        this.l = new float[2];
        this.m = new Path();
        this.n = new RectF();
        this.o = new Path();
        this.p = new float[2];
        this.q = new RectF();
        this.f3848h = iVar2;
        if (this.f3845a != null) {
            this.f3823e.setColor(-16777216);
            this.f3823e.setTextSize(c.a.a.a.l.h.e(10.0f));
            Paint paint = new Paint(1);
            this.f3849i = paint;
            paint.setColor(-7829368);
            this.f3849i.setStrokeWidth(1.0f);
            this.f3849i.setStyle(Paint.Style.STROKE);
        }
    }

    protected void d(Canvas canvas, float f2, float[] fArr, float f3) {
        int i2 = this.f3848h.T() ? this.f3848h.n : this.f3848h.n - 1;
        for (int i3 = !this.f3848h.S() ? 1 : 0; i3 < i2; i3++) {
            canvas.drawText(this.f3848h.n(i3), f2, fArr[(i3 * 2) + 1] + f3, this.f3823e);
        }
    }

    protected void e(Canvas canvas) {
        int iSave = canvas.save();
        this.n.set(this.f3845a.o());
        this.n.inset(0.0f, -this.f3848h.R());
        canvas.clipRect(this.n);
        c.a.a.a.l.c cVarA = this.f3821c.a(0.0f, 0.0f);
        this.f3849i.setColor(this.f3848h.Q());
        this.f3849i.setStrokeWidth(this.f3848h.R());
        Path path = this.m;
        path.reset();
        path.moveTo(this.f3845a.h(), (float) cVarA.f3855f);
        path.lineTo(this.f3845a.i(), (float) cVarA.f3855f);
        canvas.drawPath(path, this.f3849i);
        canvas.restoreToCount(iSave);
    }

    public RectF f() {
        this.k.set(this.f3845a.o());
        this.k.inset(0.0f, -this.f3820b.r());
        return this.k;
    }

    protected float[] g() {
        int length = this.l.length;
        int i2 = this.f3848h.n;
        if (length != i2 * 2) {
            this.l = new float[i2 * 2];
        }
        float[] fArr = this.l;
        for (int i3 = 0; i3 < fArr.length; i3 += 2) {
            fArr[i3 + 1] = this.f3848h.l[i3 / 2];
        }
        this.f3821c.e(fArr);
        return fArr;
    }

    protected Path h(Path path, int i2, float[] fArr) {
        int i3 = i2 + 1;
        path.moveTo(this.f3845a.G(), fArr[i3]);
        path.lineTo(this.f3845a.i(), fArr[i3]);
        return path;
    }

    public void i(Canvas canvas) {
        float fI;
        float fI2;
        float f2;
        if (this.f3848h.f() && this.f3848h.A()) {
            float[] fArrG = g();
            this.f3823e.setTypeface(this.f3848h.c());
            this.f3823e.setTextSize(this.f3848h.b());
            this.f3823e.setColor(this.f3848h.a());
            float fD = this.f3848h.d();
            float fA = (c.a.a.a.l.h.a(this.f3823e, "A") / 2.5f) + this.f3848h.e();
            c.a.a.a.c.i.a aVarI = this.f3848h.I();
            c.a.a.a.c.i.b bVarJ = this.f3848h.J();
            if (aVarI == c.a.a.a.c.i.a.LEFT) {
                if (bVarJ == c.a.a.a.c.i.b.OUTSIDE_CHART) {
                    this.f3823e.setTextAlign(Paint.Align.RIGHT);
                    fI = this.f3845a.G();
                    f2 = fI - fD;
                } else {
                    this.f3823e.setTextAlign(Paint.Align.LEFT);
                    fI2 = this.f3845a.G();
                    f2 = fI2 + fD;
                }
            } else if (bVarJ == c.a.a.a.c.i.b.OUTSIDE_CHART) {
                this.f3823e.setTextAlign(Paint.Align.LEFT);
                fI2 = this.f3845a.i();
                f2 = fI2 + fD;
            } else {
                this.f3823e.setTextAlign(Paint.Align.RIGHT);
                fI = this.f3845a.i();
                f2 = fI - fD;
            }
            d(canvas, f2, fArrG, fA);
        }
    }

    public void j(Canvas canvas) {
        if (this.f3848h.f() && this.f3848h.x()) {
            this.f3824f.setColor(this.f3848h.j());
            this.f3824f.setStrokeWidth(this.f3848h.l());
            if (this.f3848h.I() == c.a.a.a.c.i.a.LEFT) {
                canvas.drawLine(this.f3845a.h(), this.f3845a.j(), this.f3845a.h(), this.f3845a.f(), this.f3824f);
            } else {
                canvas.drawLine(this.f3845a.i(), this.f3845a.j(), this.f3845a.i(), this.f3845a.f(), this.f3824f);
            }
        }
    }

    public void k(Canvas canvas) {
        if (this.f3848h.f()) {
            if (this.f3848h.z()) {
                int iSave = canvas.save();
                canvas.clipRect(f());
                float[] fArrG = g();
                this.f3822d.setColor(this.f3848h.p());
                this.f3822d.setStrokeWidth(this.f3848h.r());
                this.f3822d.setPathEffect(this.f3848h.q());
                Path path = this.j;
                path.reset();
                for (int i2 = 0; i2 < fArrG.length; i2 += 2) {
                    canvas.drawPath(h(path, i2, fArrG), this.f3822d);
                    path.reset();
                }
                canvas.restoreToCount(iSave);
            }
            if (this.f3848h.U()) {
                e(canvas);
            }
        }
    }

    public void l(Canvas canvas) {
        List<c.a.a.a.c.g> listT = this.f3848h.t();
        if (listT == null || listT.size() <= 0) {
            return;
        }
        float[] fArr = this.p;
        fArr[0] = 0.0f;
        fArr[1] = 0.0f;
        Path path = this.o;
        path.reset();
        for (int i2 = 0; i2 < listT.size(); i2++) {
            c.a.a.a.c.g gVar = listT.get(i2);
            if (gVar.f()) {
                int iSave = canvas.save();
                this.q.set(this.f3845a.o());
                this.q.inset(0.0f, -gVar.n());
                canvas.clipRect(this.q);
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
                    this.f3825g.setTypeface(gVar.c());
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
