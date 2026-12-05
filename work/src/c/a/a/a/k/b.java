package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import java.util.List;

/* JADX INFO: compiled from: BarChartRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends c {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected c.a.a.a.g.a.a f3826h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected RectF f3827i;
    protected c.a.a.a.b.b[] j;
    protected Paint k;
    protected Paint l;
    private RectF m;

    public b(c.a.a.a.g.a.a aVar, c.a.a.a.a.a aVar2, c.a.a.a.l.i iVar) {
        super(aVar2, iVar);
        this.f3827i = new RectF();
        this.m = new RectF();
        this.f3826h = aVar;
        Paint paint = new Paint(1);
        this.f3832d = paint;
        paint.setStyle(Paint.Style.FILL);
        this.f3832d.setColor(Color.rgb(0, 0, 0));
        this.f3832d.setAlpha(120);
        Paint paint2 = new Paint(1);
        this.k = paint2;
        paint2.setStyle(Paint.Style.FILL);
        Paint paint3 = new Paint(1);
        this.l = paint3;
        paint3.setStyle(Paint.Style.STROKE);
    }

    @Override // c.a.a.a.k.d
    public void b(Canvas canvas) {
        c.a.a.a.d.a barData = this.f3826h.getBarData();
        for (int i2 = 0; i2 < barData.f(); i2++) {
            c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) barData.e(i2);
            if (aVar.isVisible()) {
                j(canvas, aVar, i2);
            }
        }
    }

    @Override // c.a.a.a.k.d
    public void c(Canvas canvas) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c.a.a.a.k.d
    public void d(Canvas canvas, c.a.a.a.f.c[] cVarArr) {
        float fL;
        float f2;
        c.a.a.a.d.a barData = this.f3826h.getBarData();
        for (c.a.a.a.f.c cVar : cVarArr) {
            c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) barData.e(cVar.c());
            if (aVar != null && aVar.B()) {
                c.a.a.a.d.c cVar2 = (c.a.a.a.d.c) aVar.M(cVar.g(), cVar.i());
                if (h(cVar2, aVar)) {
                    c.a.a.a.l.f fVarC = this.f3826h.c(aVar.r());
                    this.f3832d.setColor(aVar.p());
                    this.f3832d.setAlpha(aVar.c());
                    if (!(cVar.f() >= 0 && cVar2.t())) {
                        fL = cVar2.l();
                        f2 = 0.0f;
                    } else {
                        if (!this.f3826h.e()) {
                            c.a.a.a.f.f fVar = cVar2.r()[cVar.f()];
                            throw null;
                        }
                        float fQ = cVar2.q();
                        f2 = -cVar2.p();
                        fL = fQ;
                    }
                    l(cVar2.o(), fL, f2, barData.s() / 2.0f, fVarC);
                    m(cVar, this.f3827i);
                    canvas.drawRect(this.f3827i, this.f3832d);
                } else {
                    continue;
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c.a.a.a.k.d
    public void e(Canvas canvas) {
        List list;
        c.a.a.a.l.d dVar;
        float[] fArr;
        c.a.a.a.d.c cVar;
        float f2;
        float f3;
        float f4;
        float f5;
        boolean z;
        float f6;
        if (g(this.f3826h)) {
            List listG = this.f3826h.getBarData().g();
            float fE = c.a.a.a.l.h.e(4.5f);
            boolean zD = this.f3826h.d();
            int i2 = 0;
            while (i2 < this.f3826h.getBarData().f()) {
                c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) listG.get(i2);
                if (i(aVar)) {
                    a(aVar);
                    boolean zA = this.f3826h.a(aVar.r());
                    float fA = c.a.a.a.l.h.a(this.f3834f, "8");
                    float f7 = zD ? -fE : fA + fE;
                    float f8 = zD ? fA + fE : -fE;
                    if (zA) {
                        f7 = (-f7) - fA;
                        f8 = (-f8) - fA;
                    }
                    float f9 = f7;
                    float f10 = f8;
                    c.a.a.a.b.b bVar = this.j[i2];
                    float fD = this.f3830b.d();
                    c.a.a.a.e.c cVarT = aVar.t();
                    c.a.a.a.l.d dVarD = c.a.a.a.l.d.d(aVar.v());
                    dVarD.f3858f = c.a.a.a.l.h.e(dVarD.f3858f);
                    dVarD.f3859g = c.a.a.a.l.h.e(dVarD.f3859g);
                    if (aVar.l()) {
                        list = listG;
                        dVar = dVarD;
                        c.a.a.a.l.f fVarC = this.f3826h.c(aVar.r());
                        int i3 = 0;
                        int length = 0;
                        while (i3 < aVar.u() * this.f3830b.c()) {
                            c.a.a.a.d.c cVar2 = (c.a.a.a.d.c) aVar.E(i3);
                            float[] fArrS = cVar2.s();
                            float[] fArr2 = bVar.f3679b;
                            float f11 = (fArr2[length] + fArr2[length + 2]) / 2.0f;
                            int iA = aVar.A(i3);
                            if (fArrS != null) {
                                c.a.a.a.d.c cVar3 = cVar2;
                                i3 = i3;
                                fE = fE;
                                zD = zD;
                                fArr = fArrS;
                                fVarC = fVarC;
                                float f12 = f11;
                                int length2 = fArr.length * 2;
                                float[] fArr3 = new float[length2];
                                float f13 = -cVar3.p();
                                int i4 = 0;
                                int i5 = 0;
                                float f14 = 0.0f;
                                while (i4 < length2) {
                                    float f15 = fArr[i5];
                                    if (f15 == 0.0f && (f14 == 0.0f || f13 == 0.0f)) {
                                        float f16 = f13;
                                        f13 = f15;
                                        f3 = f16;
                                    } else if (f15 >= 0.0f) {
                                        f14 += f15;
                                        f3 = f13;
                                        f13 = f14;
                                    } else {
                                        f3 = f13 - f15;
                                    }
                                    fArr3[i4 + 1] = f13 * fD;
                                    i4 += 2;
                                    i5++;
                                    f13 = f3;
                                }
                                fVarC.e(fArr3);
                                int i6 = 0;
                                while (i6 < length2) {
                                    float f17 = fArr[i6 / 2];
                                    float f18 = fArr3[i6 + 1] + (((f17 > 0.0f ? 1 : (f17 == 0.0f ? 0 : -1)) == 0 && (f13 > 0.0f ? 1 : (f13 == 0.0f ? 0 : -1)) == 0 && (f14 > 0.0f ? 1 : (f14 == 0.0f ? 0 : -1)) > 0) || (f17 > 0.0f ? 1 : (f17 == 0.0f ? 0 : -1)) < 0 ? f10 : f9);
                                    int i7 = i6;
                                    if (!this.f3845a.A(f12)) {
                                        break;
                                    }
                                    if (this.f3845a.D(f18) && this.f3845a.z(f12)) {
                                        if (aVar.m()) {
                                            c.a.a.a.d.c cVar4 = cVar3;
                                            f2 = f18;
                                            cVar = cVar4;
                                            k(canvas, cVarT.c(f17, cVar4), f12, f2, iA);
                                        } else {
                                            f2 = f18;
                                            cVar = cVar3;
                                        }
                                        if (cVar.k() != null && aVar.P()) {
                                            Drawable drawableK = cVar.k();
                                            c.a.a.a.l.h.f(canvas, drawableK, (int) (f12 + dVar.f3858f), (int) (f2 + dVar.f3859g), drawableK.getIntrinsicWidth(), drawableK.getIntrinsicHeight());
                                        }
                                    } else {
                                        length2 = length2;
                                        f12 = f12;
                                        i7 = i7;
                                        cVar = cVar3;
                                        fArr3 = fArr3;
                                    }
                                    i6 = i7 + 2;
                                    fArr3 = fArr3;
                                    cVar3 = cVar;
                                    length2 = length2;
                                    f12 = f12;
                                }
                            } else {
                                if (!this.f3845a.A(f11)) {
                                    break;
                                }
                                fArr = fArrS;
                                int i8 = length + 1;
                                if (this.f3845a.D(bVar.f3679b[i8]) && this.f3845a.z(f11)) {
                                    if (aVar.m()) {
                                        f4 = f11;
                                        k(canvas, cVarT.b(cVar2), f4, bVar.f3679b[i8] + (cVar2.l() >= 0.0f ? f9 : f10), iA);
                                    } else {
                                        f4 = f11;
                                    }
                                    if (cVar2.k() != null && aVar.P()) {
                                        Drawable drawableK2 = cVar2.k();
                                        c.a.a.a.l.h.f(canvas, drawableK2, (int) (dVar.f3858f + f4), (int) (bVar.f3679b[i8] + (cVar2.l() >= 0.0f ? f9 : f10) + dVar.f3859g), drawableK2.getIntrinsicWidth(), drawableK2.getIntrinsicHeight());
                                    }
                                } else {
                                    fVarC = fVarC;
                                    zD = zD;
                                    fE = fE;
                                    i3 = i3;
                                }
                            }
                            length = fArr == null ? length + 4 : length + (fArr.length * 4);
                            i3++;
                            fVarC = fVarC;
                            zD = zD;
                            fE = fE;
                        }
                    } else {
                        int i9 = 0;
                        while (i9 < bVar.f3679b.length * this.f3830b.c()) {
                            float[] fArr4 = bVar.f3679b;
                            float f19 = (fArr4[i9] + fArr4[i9 + 2]) / 2.0f;
                            if (!this.f3845a.A(f19)) {
                                break;
                            }
                            int i10 = i9 + 1;
                            if (this.f3845a.D(bVar.f3679b[i10]) && this.f3845a.z(f19)) {
                                int i11 = i9 / 4;
                                c.a.a.a.d.c cVar5 = (c.a.a.a.d.c) aVar.E(i11);
                                float fL = cVar5.l();
                                if (aVar.m()) {
                                    String strB = cVarT.b(cVar5);
                                    float[] fArr5 = bVar.f3679b;
                                    f6 = f19;
                                    k(canvas, strB, f6, fL >= 0.0f ? fArr5[i10] + f9 : fArr5[i9 + 3] + f10, aVar.A(i11));
                                } else {
                                    f6 = f19;
                                }
                                if (cVar5.k() != null && aVar.P()) {
                                    Drawable drawableK3 = cVar5.k();
                                    c.a.a.a.l.h.f(canvas, drawableK3, (int) (f6 + dVarD.f3858f), (int) ((fL >= 0.0f ? bVar.f3679b[i10] + f9 : bVar.f3679b[i9 + 3] + f10) + dVarD.f3859g), drawableK3.getIntrinsicWidth(), drawableK3.getIntrinsicHeight());
                                }
                            } else {
                                i9 = i9;
                                cVarT = cVarT;
                                listG = listG;
                                dVarD = dVarD;
                            }
                            i9 += 4;
                            dVarD = dVarD;
                            cVarT = cVarT;
                            listG = listG;
                        }
                        list = listG;
                        dVar = dVarD;
                    }
                    f5 = fE;
                    z = zD;
                    c.a.a.a.l.d.f(dVar);
                } else {
                    list = listG;
                    f5 = fE;
                    z = zD;
                }
                i2++;
                zD = z;
                listG = list;
                fE = f5;
            }
        }
    }

    @Override // c.a.a.a.k.d
    public void f() {
        c.a.a.a.d.a barData = this.f3826h.getBarData();
        this.j = new c.a.a.a.b.b[barData.f()];
        for (int i2 = 0; i2 < this.j.length; i2++) {
            c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) barData.e(i2);
            this.j[i2] = new c.a.a.a.b.b(aVar.u() * 4 * (aVar.l() ? aVar.I() : 1), barData.f(), aVar.l());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void j(Canvas canvas, c.a.a.a.g.b.a aVar, int i2) {
        c.a.a.a.l.f fVarC = this.f3826h.c(aVar.r());
        this.l.setColor(aVar.J());
        this.l.setStrokeWidth(c.a.a.a.l.h.e(aVar.g()));
        boolean z = aVar.g() > 0.0f;
        float fC = this.f3830b.c();
        float fD = this.f3830b.d();
        if (this.f3826h.b()) {
            this.k.setColor(aVar.f());
            float fS = this.f3826h.getBarData().s() / 2.0f;
            int iMin = Math.min((int) Math.ceil(aVar.u() * fC), aVar.u());
            for (int i3 = 0; i3 < iMin; i3++) {
                float fO = ((c.a.a.a.d.c) aVar.E(i3)).o();
                RectF rectF = this.m;
                rectF.left = fO - fS;
                rectF.right = fO + fS;
                fVarC.j(rectF);
                if (this.f3845a.z(this.m.right)) {
                    if (!this.f3845a.A(this.m.left)) {
                        break;
                    }
                    this.m.top = this.f3845a.j();
                    this.m.bottom = this.f3845a.f();
                    canvas.drawRect(this.m, this.k);
                }
            }
        }
        c.a.a.a.b.b bVar = this.j[i2];
        bVar.b(fC, fD);
        bVar.g(i2);
        bVar.h(this.f3826h.a(aVar.r()));
        bVar.f(this.f3826h.getBarData().s());
        bVar.e(aVar);
        fVarC.e(bVar.f3679b);
        boolean z2 = aVar.G().size() == 1;
        if (z2) {
            this.f3831c.setColor(aVar.y());
        }
        for (int i4 = 0; i4 < bVar.c(); i4 += 4) {
            int i5 = i4 + 2;
            if (this.f3845a.z(bVar.f3679b[i5])) {
                if (!this.f3845a.A(bVar.f3679b[i4])) {
                    return;
                }
                if (!z2) {
                    this.f3831c.setColor(aVar.Q(i4 / 4));
                }
                if (aVar.q() != null) {
                    c.a.a.a.j.a aVarQ = aVar.q();
                    Paint paint = this.f3831c;
                    float[] fArr = bVar.f3679b;
                    paint.setShader(new LinearGradient(fArr[i4], fArr[i4 + 3], fArr[i4], fArr[i4 + 1], aVarQ.b(), aVarQ.a(), Shader.TileMode.MIRROR));
                }
                if (aVar.d() != null) {
                    Paint paint2 = this.f3831c;
                    float[] fArr2 = bVar.f3679b;
                    float f2 = fArr2[i4];
                    float f3 = fArr2[i4 + 3];
                    float f4 = fArr2[i4];
                    float f5 = fArr2[i4 + 1];
                    int i6 = i4 / 4;
                    paint2.setShader(new LinearGradient(f2, f3, f4, f5, aVar.H(i6).b(), aVar.H(i6).a(), Shader.TileMode.MIRROR));
                }
                float[] fArr3 = bVar.f3679b;
                int i7 = i4 + 1;
                int i8 = i4 + 3;
                canvas.drawRect(fArr3[i4], fArr3[i7], fArr3[i5], fArr3[i8], this.f3831c);
                if (z) {
                    float[] fArr4 = bVar.f3679b;
                    canvas.drawRect(fArr4[i4], fArr4[i7], fArr4[i5], fArr4[i8], this.l);
                }
            }
        }
    }

    public void k(Canvas canvas, String str, float f2, float f3, int i2) {
        this.f3834f.setColor(i2);
        canvas.drawText(str, f2, f3, this.f3834f);
    }

    protected void l(float f2, float f3, float f4, float f5, c.a.a.a.l.f fVar) {
        this.f3827i.set(f2 - f5, f3, f2 + f5, f4);
        fVar.h(this.f3827i, this.f3830b.d());
    }

    protected void m(c.a.a.a.f.c cVar, RectF rectF) {
        cVar.k(rectF.centerX(), rectF.top);
    }
}
