package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import java.util.List;

/* JADX INFO: compiled from: HorizontalBarChartRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends b {
    private RectF n;

    public e(c.a.a.a.g.a.a aVar, c.a.a.a.a.a aVar2, c.a.a.a.l.i iVar) {
        super(aVar, aVar2, iVar);
        this.n = new RectF();
        this.f3834f.setTextAlign(Paint.Align.LEFT);
    }

    /* JADX WARN: Code duplicated, block: B:153:0x03b9  */
    /* JADX WARN: Code duplicated, block: B:154:0x03bc  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not found block with instruction: 0x00fa: MOVE (r3v17 ?? I:??[OBJECT, ARRAY]) A[DONT_GENERATE, REMOVE] */
    @Override // c.a.a.a.k.b, c.a.a.a.k.d
    public void e(Canvas canvas) {
        List list;
        int i2;
        c.a.a.a.l.d dVar;
        float f2;
        if (g(this.f3826h)) {
            List listG = this.f3826h.getBarData().g();
            float fE = c.a.a.a.l.h.e(5.0f);
            boolean zD = this.f3826h.d();
            int i3 = 0;
            while (i3 < this.f3826h.getBarData().f()) {
                c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) listG.get(i3);
                if (i(aVar)) {
                    boolean zA = this.f3826h.a(aVar.r());
                    a(aVar);
                    float f3 = 2.0f;
                    float fA = c.a.a.a.l.h.a(this.f3834f, "10") / 2.0f;
                    c.a.a.a.e.c cVarT = aVar.t();
                    c.a.a.a.b.b bVar = this.j[i3];
                    float fD = this.f3830b.d();
                    c.a.a.a.l.d dVarD = c.a.a.a.l.d.d(aVar.v());
                    dVarD.f3858f = c.a.a.a.l.h.e(dVarD.f3858f);
                    dVarD.f3859g = c.a.a.a.l.h.e(dVarD.f3859g);
                    if (aVar.l()) {
                        list = listG;
                        i2 = i3;
                        dVar = dVarD;
                        c.a.a.a.l.f fVarC = this.f3826h.c(aVar.r());
                        int i4 = 0;
                        int length = 0;
                        while (i4 < aVar.u() * this.f3830b.c()) {
                            c.a.a.a.d.c cVar = (c.a.a.a.d.c) aVar.E(i4);
                            int iA = aVar.A(i4);
                            float[] fArrS = cVar.s();
                            if (fArrS == null) {
                                int i5 = length + 1;
                                if (!this.f3845a.B(bVar.f3679b[i5])) {
                                    break;
                                }
                                if (this.f3845a.C(bVar.f3679b[length]) && this.f3845a.y(bVar.f3679b[i5])) {
                                    String strB = cVarT.b(cVar);
                                    float fD2 = c.a.a.a.l.h.d(this.f3834f, strB);
                                    float f4 = zD ? fE : -(fD2 + fE);
                                    float f5 = zD ? -(fD2 + fE) : fE;
                                    if (zA) {
                                        f4 = (-f4) - fD2;
                                        f5 = (-f5) - fD2;
                                    }
                                    float f6 = f4;
                                    float f7 = f5;
                                    if (aVar.m()) {
                                        k(canvas, strB, bVar.f3679b[length + 2] + (cVar.l() >= 0.0f ? f6 : f7), bVar.f3679b[i5] + fA, iA);
                                    }
                                    if (cVar.k() != null && aVar.P()) {
                                        Drawable drawableK = cVar.k();
                                        float f8 = bVar.f3679b[length + 2];
                                        if (cVar.l() < 0.0f) {
                                            f6 = f7;
                                        }
                                        c.a.a.a.l.h.f(canvas, drawableK, (int) (f8 + f6 + dVar.f3858f), (int) (bVar.f3679b[i5] + dVar.f3859g), drawableK.getIntrinsicWidth(), drawableK.getIntrinsicHeight());
                                    }
                                }
                            } else {
                                i4 = i4;
                                fArrS = fArrS;
                                int length2 = fArrS.length * 2;
                                float[] fArr = new float[length2];
                                float f9 = -cVar.p();
                                int i6 = 0;
                                int i7 = 0;
                                float f10 = 0.0f;
                                while (i6 < length2) {
                                    float f11 = fArrS[i7];
                                    if (f11 == 0.0f && (f10 == 0.0f || f9 == 0.0f)) {
                                        float f12 = f9;
                                        f9 = f11;
                                        f2 = f12;
                                    } else if (f11 >= 0.0f) {
                                        f10 += f11;
                                        f2 = f9;
                                        f9 = f10;
                                    } else {
                                        f2 = f9 - f11;
                                    }
                                    fArr[i6] = f9 * fD;
                                    i6 += 2;
                                    i7++;
                                    f9 = f2;
                                }
                                fVarC.e(fArr);
                                int i8 = 0;
                                while (true) {
                                    if (i8 < length2) {
                                        float f13 = fArrS[i8 / 2];
                                        String strC = cVarT.c(f13, cVar);
                                        float fD3 = c.a.a.a.l.h.d(this.f3834f, strC);
                                        float f14 = zD ? fE : -(fD3 + fE);
                                        int i9 = length2;
                                        float f15 = zD ? -(fD3 + fE) : fE;
                                        if (zA) {
                                            f14 = (-f14) - fD3;
                                            f15 = (-f15) - fD3;
                                        }
                                        boolean z = (f13 == 0.0f && f9 == 0.0f && f10 > 0.0f) || f13 < 0.0f;
                                        float f16 = fArr[i8];
                                        if (z) {
                                            f14 = f15;
                                        }
                                        float f17 = f16 + f14;
                                        float[] fArr2 = bVar.f3679b;
                                        float f18 = (fArr2[length + 1] + fArr2[length + 3]) / 2.0f;
                                        if (!this.f3845a.B(f18)) {
                                            break;
                                        }
                                        if (this.f3845a.C(f17) && this.f3845a.y(f18)) {
                                            if (aVar.m()) {
                                                k(canvas, strC, f17, f18 + fA, iA);
                                            }
                                            if (cVar.k() != null && aVar.P()) {
                                                Drawable drawableK2 = cVar.k();
                                                c.a.a.a.l.h.f(canvas, drawableK2, (int) (f17 + dVar.f3858f), (int) (f18 + dVar.f3859g), drawableK2.getIntrinsicWidth(), drawableK2.getIntrinsicHeight());
                                            }
                                        } else {
                                            i8 = i8;
                                            fArr = fArr;
                                        }
                                        i8 += 2;
                                        length2 = i9;
                                        fArr = fArr;
                                    }
                                }
                                if (fArrS == null) {
                                    length += 4;
                                } else {
                                    length += fArrS.length * 4;
                                }
                                i4++;
                            }
                            if (fArrS == null) {
                                length += 4;
                            } else {
                                length += fArrS.length * 4;
                            }
                            i4++;
                        }
                    } else {
                        int i10 = 0;
                        while (i10 < bVar.f3679b.length * this.f3830b.c()) {
                            float[] fArr3 = bVar.f3679b;
                            int i11 = i10 + 1;
                            float f19 = (fArr3[i11] + fArr3[i10 + 3]) / f3;
                            if (!this.f3845a.B(fArr3[i11])) {
                                break;
                            }
                            if (this.f3845a.C(bVar.f3679b[i10]) && this.f3845a.y(bVar.f3679b[i11])) {
                                c.a.a.a.d.c cVar2 = (c.a.a.a.d.c) aVar.E(i10 / 4);
                                float fL = cVar2.l();
                                String strB2 = cVarT.b(cVar2);
                                float fD4 = c.a.a.a.l.h.d(this.f3834f, strB2);
                                float f20 = zD ? fE : -(fD4 + fE);
                                float f21 = zD ? -(fD4 + fE) : fE;
                                if (zA) {
                                    f20 = (-f20) - fD4;
                                    f21 = (-f21) - fD4;
                                }
                                float f22 = f20;
                                float f23 = f21;
                                if (aVar.m()) {
                                    k(canvas, strB2, bVar.f3679b[i10 + 2] + (fL >= 0.0f ? f22 : f23), f19 + fA, aVar.A(i10 / 2));
                                }
                                if (cVar2.k() != null && aVar.P()) {
                                    Drawable drawableK3 = cVar2.k();
                                    float f24 = bVar.f3679b[i10 + 2];
                                    if (fL < 0.0f) {
                                        f22 = f23;
                                    }
                                    c.a.a.a.l.h.f(canvas, drawableK3, (int) (f24 + f22 + r20.f3858f), (int) (f19 + r20.f3859g), drawableK3.getIntrinsicWidth(), drawableK3.getIntrinsicHeight());
                                }
                            } else {
                                i10 = i10;
                                listG = listG;
                                i3 = i3;
                                fA = fA;
                                bVar = bVar;
                                cVarT = cVarT;
                            }
                            i10 += 4;
                            dVarD = dVarD;
                            bVar = bVar;
                            cVarT = cVarT;
                            listG = listG;
                            i3 = i3;
                            fA = fA;
                            f3 = 2.0f;
                        }
                        list = listG;
                        i2 = i3;
                        dVar = dVarD;
                    }
                    c.a.a.a.l.d.f(dVar);
                } else {
                    list = listG;
                    i2 = i3;
                }
                i3 = i2 + 1;
                listG = list;
            }
        }
    }

    @Override // c.a.a.a.k.b, c.a.a.a.k.d
    public void f() {
        c.a.a.a.d.a barData = this.f3826h.getBarData();
        this.j = new c.a.a.a.b.c[barData.f()];
        for (int i2 = 0; i2 < this.j.length; i2++) {
            c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) barData.e(i2);
            this.j[i2] = new c.a.a.a.b.c(aVar.u() * 4 * (aVar.l() ? aVar.I() : 1), barData.f(), aVar.l());
        }
    }

    @Override // c.a.a.a.k.d
    protected boolean g(c.a.a.a.g.a.c cVar) {
        return ((float) cVar.getData().h()) < ((float) cVar.getMaxVisibleCount()) * this.f3845a.r();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c.a.a.a.k.b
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
                RectF rectF = this.n;
                rectF.top = fO - fS;
                rectF.bottom = fO + fS;
                fVarC.j(rectF);
                if (this.f3845a.B(this.n.bottom)) {
                    if (!this.f3845a.y(this.n.top)) {
                        break;
                    }
                    this.n.left = this.f3845a.h();
                    this.n.right = this.f3845a.i();
                    canvas.drawRect(this.n, this.k);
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
            int i5 = i4 + 3;
            if (!this.f3845a.B(bVar.f3679b[i5])) {
                return;
            }
            int i6 = i4 + 1;
            if (this.f3845a.y(bVar.f3679b[i6])) {
                if (!z2) {
                    this.f3831c.setColor(aVar.Q(i4 / 4));
                }
                float[] fArr = bVar.f3679b;
                int i7 = i4 + 2;
                canvas.drawRect(fArr[i4], fArr[i6], fArr[i7], fArr[i5], this.f3831c);
                if (z) {
                    float[] fArr2 = bVar.f3679b;
                    canvas.drawRect(fArr2[i4], fArr2[i6], fArr2[i7], fArr2[i5], this.l);
                }
            }
        }
    }

    @Override // c.a.a.a.k.b
    public void k(Canvas canvas, String str, float f2, float f3, int i2) {
        this.f3834f.setColor(i2);
        canvas.drawText(str, f2, f3, this.f3834f);
    }

    @Override // c.a.a.a.k.b
    protected void l(float f2, float f3, float f4, float f5, c.a.a.a.l.f fVar) {
        this.f3827i.set(f3, f2 - f5, f4, f2 + f5);
        fVar.i(this.f3827i, this.f3830b.d());
    }

    @Override // c.a.a.a.k.b
    protected void m(c.a.a.a.f.c cVar, RectF rectF) {
        cVar.k(rectF.centerY(), rectF.right);
    }
}
