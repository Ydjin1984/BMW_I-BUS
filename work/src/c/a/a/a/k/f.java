package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: LegendRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Paint f3835b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected Paint f3836c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected c.a.a.a.c.e f3837d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected List<c.a.a.a.c.f> f3838e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected Paint.FontMetrics f3839f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Path f3840g;

    /* JADX INFO: compiled from: LegendRenderer.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f3841a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final /* synthetic */ int[] f3842b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        static final /* synthetic */ int[] f3843c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        static final /* synthetic */ int[] f3844d;

        static {
            int[] iArr = new int[c.a.a.a.c.e.c.values().length];
            f3844d = iArr;
            try {
                iArr[c.a.a.a.c.e.c.NONE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f3844d[c.a.a.a.c.e.c.EMPTY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f3844d[c.a.a.a.c.e.c.DEFAULT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f3844d[c.a.a.a.c.e.c.CIRCLE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f3844d[c.a.a.a.c.e.c.SQUARE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f3844d[c.a.a.a.c.e.c.LINE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            int[] iArr2 = new int[c.a.a.a.c.e.EnumC0080e.values().length];
            f3843c = iArr2;
            try {
                iArr2[c.a.a.a.c.e.EnumC0080e.HORIZONTAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f3843c[c.a.a.a.c.e.EnumC0080e.VERTICAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            int[] iArr3 = new int[c.a.a.a.c.e.f.values().length];
            f3842b = iArr3;
            try {
                iArr3[c.a.a.a.c.e.f.TOP.ordinal()] = 1;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f3842b[c.a.a.a.c.e.f.BOTTOM.ordinal()] = 2;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f3842b[c.a.a.a.c.e.f.CENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused11) {
            }
            int[] iArr4 = new int[c.a.a.a.c.e.d.values().length];
            f3841a = iArr4;
            try {
                iArr4[c.a.a.a.c.e.d.LEFT.ordinal()] = 1;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f3841a[c.a.a.a.c.e.d.RIGHT.ordinal()] = 2;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f3841a[c.a.a.a.c.e.d.CENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused14) {
            }
        }
    }

    public f(c.a.a.a.l.i iVar, c.a.a.a.c.e eVar) {
        super(iVar);
        this.f3838e = new ArrayList(16);
        this.f3839f = new Paint.FontMetrics();
        this.f3840g = new Path();
        this.f3837d = eVar;
        Paint paint = new Paint(1);
        this.f3835b = paint;
        paint.setTextSize(c.a.a.a.l.h.e(9.0f));
        this.f3835b.setTextAlign(Paint.Align.LEFT);
        Paint paint2 = new Paint(1);
        this.f3836c = paint2;
        paint2.setStyle(Paint.Style.FILL);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0096  */
    /* JADX WARN: Code duplicated, block: B:23:0x009a  */
    /* JADX WARN: Code duplicated, block: B:30:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:31:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:33:0x0102  */
    /* JADX WARN: Code duplicated, block: B:35:0x010e  */
    /* JADX WARN: Code duplicated, block: B:36:0x0153  */
    /* JADX WARN: Code duplicated, block: B:39:0x015a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:42:0x0164  */
    /* JADX WARN: Code duplicated, block: B:45:0x016d  */
    public void a(c.a.a.a.d.h<?> hVar) {
        int i2;
        String strI;
        c.a.a.a.g.b.c cVar;
        c.a.a.a.d.h<?> hVar2;
        c.a.a.a.g.b.e eVar;
        int i3;
        c.a.a.a.d.h<?> hVar3 = hVar;
        if (!this.f3837d.E()) {
            this.f3838e.clear();
            int i4 = 0;
            while (i4 < hVar.f()) {
                c.a.a.a.g.b.d dVarE = hVar3.e(i4);
                List<Integer> listG = dVarE.G();
                int iU = dVarE.u();
                if (dVarE instanceof c.a.a.a.g.b.a) {
                    c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) dVarE;
                    if (aVar.l()) {
                        String[] strArrN = aVar.n();
                        for (int i5 = 0; i5 < listG.size() && i5 < aVar.I(); i5++) {
                            this.f3838e.add(new c.a.a.a.c.f(strArrN[i5 % strArrN.length], dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), listG.get(i5).intValue()));
                        }
                        if (aVar.i() != null) {
                            this.f3838e.add(new c.a.a.a.c.f(dVarE.i(), c.a.a.a.c.e.c.NONE, Float.NaN, Float.NaN, null, 1122867));
                        }
                        hVar2 = hVar3;
                    } else {
                        if (dVarE instanceof c.a.a.a.g.b.e) {
                            eVar = (c.a.a.a.g.b.e) dVarE;
                            for (i3 = 0; i3 < listG.size() && i3 < iU; i3++) {
                                this.f3838e.add(new c.a.a.a.c.f(eVar.E(i3).p(), dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), listG.get(i3).intValue()));
                            }
                            if (eVar.i() != null) {
                                this.f3838e.add(new c.a.a.a.c.f(dVarE.i(), c.a.a.a.c.e.c.NONE, Float.NaN, Float.NaN, null, 1122867));
                            }
                        } else if (dVarE instanceof c.a.a.a.g.b.c) {
                            cVar = (c.a.a.a.g.b.c) dVarE;
                            if (cVar.O() != 1122867) {
                                int iO = cVar.O();
                                int iO2 = cVar.o();
                                this.f3838e.add(new c.a.a.a.c.f(null, dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), iO));
                                this.f3838e.add(new c.a.a.a.c.f(dVarE.i(), dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), iO2));
                            } else {
                                for (i2 = 0; i2 < listG.size() && i2 < iU; i2++) {
                                    if (i2 < listG.size() - 1 || i2 >= iU - 1) {
                                        strI = hVar.e(i4).i();
                                    } else {
                                        strI = null;
                                    }
                                    this.f3838e.add(new c.a.a.a.c.f(strI, dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), listG.get(i2).intValue()));
                                }
                            }
                        } else {
                            while (i2 < listG.size()) {
                                if (i2 < listG.size() - 1) {
                                    strI = hVar.e(i4).i();
                                } else {
                                    strI = hVar.e(i4).i();
                                }
                                this.f3838e.add(new c.a.a.a.c.f(strI, dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), listG.get(i2).intValue()));
                            }
                        }
                        hVar2 = hVar;
                    }
                } else {
                    if (dVarE instanceof c.a.a.a.g.b.e) {
                        eVar = (c.a.a.a.g.b.e) dVarE;
                        while (i3 < listG.size()) {
                            this.f3838e.add(new c.a.a.a.c.f(eVar.E(i3).p(), dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), listG.get(i3).intValue()));
                        }
                        if (eVar.i() != null) {
                            this.f3838e.add(new c.a.a.a.c.f(dVarE.i(), c.a.a.a.c.e.c.NONE, Float.NaN, Float.NaN, null, 1122867));
                        }
                    } else if (dVarE instanceof c.a.a.a.g.b.c) {
                        cVar = (c.a.a.a.g.b.c) dVarE;
                        if (cVar.O() != 1122867) {
                            int iO3 = cVar.O();
                            int iO4 = cVar.o();
                            this.f3838e.add(new c.a.a.a.c.f(null, dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), iO3));
                            this.f3838e.add(new c.a.a.a.c.f(dVarE.i(), dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), iO4));
                        } else {
                            while (i2 < listG.size()) {
                                if (i2 < listG.size() - 1) {
                                    strI = hVar.e(i4).i();
                                } else {
                                    strI = hVar.e(i4).i();
                                }
                                this.f3838e.add(new c.a.a.a.c.f(strI, dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), listG.get(i2).intValue()));
                            }
                        }
                    } else {
                        while (i2 < listG.size()) {
                            if (i2 < listG.size() - 1) {
                                strI = hVar.e(i4).i();
                            } else {
                                strI = hVar.e(i4).i();
                            }
                            this.f3838e.add(new c.a.a.a.c.f(strI, dVarE.a(), dVarE.K(), dVarE.D(), dVarE.L(), listG.get(i2).intValue()));
                        }
                    }
                    hVar2 = hVar;
                }
                i4++;
                hVar3 = hVar2;
            }
            if (this.f3837d.o() != null) {
                Collections.addAll(this.f3838e, this.f3837d.o());
            }
            this.f3837d.F(this.f3838e);
        }
        Typeface typefaceC = this.f3837d.c();
        if (typefaceC != null) {
            this.f3835b.setTypeface(typefaceC);
        }
        this.f3835b.setTextSize(this.f3837d.b());
        this.f3835b.setColor(this.f3837d.a());
        this.f3837d.i(this.f3835b, this.f3845a);
    }

    protected void b(Canvas canvas, float f2, float f3, c.a.a.a.c.f fVar, c.a.a.a.c.e eVar) {
        int i2 = fVar.f3729f;
        if (i2 == 1122868 || i2 == 1122867 || i2 == 0) {
            return;
        }
        int iSave = canvas.save();
        c.a.a.a.c.e.c cVarP = fVar.f3725b;
        if (cVarP == c.a.a.a.c.e.c.DEFAULT) {
            cVarP = eVar.p();
        }
        this.f3836c.setColor(fVar.f3729f);
        float fE = c.a.a.a.l.h.e(Float.isNaN(fVar.f3726c) ? eVar.s() : fVar.f3726c);
        float f4 = fE / 2.0f;
        int i3 = a.f3844d[cVarP.ordinal()];
        if (i3 == 3 || i3 == 4) {
            this.f3836c.setStyle(Paint.Style.FILL);
            canvas.drawCircle(f2 + f4, f3, f4, this.f3836c);
        } else if (i3 == 5) {
            this.f3836c.setStyle(Paint.Style.FILL);
            canvas.drawRect(f2, f3 - f4, f2 + fE, f3 + f4, this.f3836c);
        } else if (i3 == 6) {
            float fE2 = c.a.a.a.l.h.e(Float.isNaN(fVar.f3727d) ? eVar.r() : fVar.f3727d);
            DashPathEffect dashPathEffectQ = fVar.f3728e;
            if (dashPathEffectQ == null) {
                dashPathEffectQ = eVar.q();
            }
            this.f3836c.setStyle(Paint.Style.STROKE);
            this.f3836c.setStrokeWidth(fE2);
            this.f3836c.setPathEffect(dashPathEffectQ);
            this.f3840g.reset();
            this.f3840g.moveTo(f2, f3);
            this.f3840g.lineTo(f2 + fE, f3);
            canvas.drawPath(this.f3840g, this.f3836c);
        }
        canvas.restoreToCount(iSave);
    }

    protected void c(Canvas canvas, float f2, float f3, String str) {
        canvas.drawText(str, f2, f3, this.f3835b);
    }

    public void d(Canvas canvas) {
        float f2;
        float fM;
        float f3;
        float f4;
        List<Boolean> list;
        List<c.a.a.a.l.a> list2;
        int i2;
        float f5;
        float f6;
        float f7;
        float f8;
        float fJ;
        float f9;
        c.a.a.a.c.e.b bVar;
        c.a.a.a.c.f fVar;
        float fD;
        double d2;
        if (this.f3837d.f()) {
            Typeface typefaceC = this.f3837d.c();
            if (typefaceC != null) {
                this.f3835b.setTypeface(typefaceC);
            }
            this.f3835b.setTextSize(this.f3837d.b());
            this.f3835b.setColor(this.f3837d.a());
            float fL = c.a.a.a.l.h.l(this.f3835b, this.f3839f);
            float fN = c.a.a.a.l.h.n(this.f3835b, this.f3839f) + c.a.a.a.l.h.e(this.f3837d.C());
            float fA = fL - (c.a.a.a.l.h.a(this.f3835b, "ABC") / 2.0f);
            c.a.a.a.c.f[] fVarArrN = this.f3837d.n();
            float fE = c.a.a.a.l.h.e(this.f3837d.t());
            float fE2 = c.a.a.a.l.h.e(this.f3837d.B());
            c.a.a.a.c.e.EnumC0080e enumC0080eY = this.f3837d.y();
            c.a.a.a.c.e.d dVarU = this.f3837d.u();
            c.a.a.a.c.e.f fVarA = this.f3837d.A();
            c.a.a.a.c.e.b bVarM = this.f3837d.m();
            float fE3 = c.a.a.a.l.h.e(this.f3837d.s());
            float fE4 = c.a.a.a.l.h.e(this.f3837d.z());
            float fE5 = this.f3837d.e();
            float fD2 = this.f3837d.d();
            int i3 = a.f3841a[dVarU.ordinal()];
            float f10 = fE4;
            float f11 = fE2;
            if (i3 == 1) {
                fL = fL;
                f2 = fN;
                if (enumC0080eY != c.a.a.a.c.e.EnumC0080e.VERTICAL) {
                    fD2 += this.f3845a.h();
                }
                fM = bVarM == c.a.a.a.c.e.b.RIGHT_TO_LEFT ? fD2 + this.f3837d.x : fD2;
            } else if (i3 == 2) {
                fL = fL;
                f2 = fN;
                fM = (enumC0080eY == c.a.a.a.c.e.EnumC0080e.VERTICAL ? this.f3845a.m() : this.f3845a.i()) - fD2;
                if (bVarM == c.a.a.a.c.e.b.LEFT_TO_RIGHT) {
                    fM -= this.f3837d.x;
                }
            } else if (i3 != 3) {
                fL = fL;
                f2 = fN;
                fM = 0.0f;
            } else {
                c.a.a.a.c.e.EnumC0080e enumC0080e = c.a.a.a.c.e.EnumC0080e.VERTICAL;
                float fM2 = enumC0080eY == enumC0080e ? this.f3845a.m() / 2.0f : this.f3845a.h() + (this.f3845a.k() / 2.0f);
                c.a.a.a.c.e.b bVar2 = c.a.a.a.c.e.b.LEFT_TO_RIGHT;
                f2 = fN;
                fM = fM2 + (bVarM == bVar2 ? fD2 : -fD2);
                if (enumC0080eY == enumC0080e) {
                    double d3 = fM;
                    if (bVarM == bVar2) {
                        double d4 = -this.f3837d.x;
                        Double.isNaN(d4);
                        double d5 = fD2;
                        Double.isNaN(d5);
                        d2 = (d4 / 2.0d) + d5;
                    } else {
                        double d6 = this.f3837d.x;
                        Double.isNaN(d6);
                        double d7 = fD2;
                        Double.isNaN(d7);
                        d2 = (d6 / 2.0d) - d7;
                    }
                    Double.isNaN(d3);
                    fM = (float) (d3 + d2);
                } else {
                    fL = fL;
                }
            }
            int i4 = a.f3843c[enumC0080eY.ordinal()];
            if (i4 != 1) {
                if (i4 != 2) {
                    return;
                }
                int i5 = a.f3842b[fVarA.ordinal()];
                if (i5 == 1) {
                    fJ = (dVarU == c.a.a.a.c.e.d.CENTER ? 0.0f : this.f3845a.j()) + fE5;
                } else if (i5 == 2) {
                    fJ = (dVarU == c.a.a.a.c.e.d.CENTER ? this.f3845a.l() : this.f3845a.f()) - (this.f3837d.y + fE5);
                } else if (i5 != 3) {
                    fJ = 0.0f;
                } else {
                    float fL2 = this.f3845a.l() / 2.0f;
                    c.a.a.a.c.e eVar = this.f3837d;
                    fJ = (fL2 - (eVar.y / 2.0f)) + eVar.e();
                }
                float f12 = fJ;
                boolean z = false;
                int i6 = 0;
                float f13 = 0.0f;
                while (i6 < fVarArrN.length) {
                    c.a.a.a.c.f fVar2 = fVarArrN[i6];
                    boolean z2 = fVar2.f3725b != c.a.a.a.c.e.c.NONE;
                    float fE6 = Float.isNaN(fVar2.f3726c) ? fE3 : c.a.a.a.l.h.e(fVar2.f3726c);
                    if (z2) {
                        c.a.a.a.c.e.b bVar3 = c.a.a.a.c.e.b.LEFT_TO_RIGHT;
                        fD = bVarM == bVar3 ? fM + f13 : fM - (fE6 - f13);
                        f9 = fM;
                        bVar = bVarM;
                        b(canvas, fD, f12 + fA, fVar2, this.f3837d);
                        if (bVar == bVar3) {
                            fD += fE6;
                        }
                        fVar = fVar2;
                    } else {
                        f9 = fM;
                        bVar = bVarM;
                        fVar = fVar2;
                        fD = f9;
                    }
                    String str = fVar.f3724a;
                    if (str != null) {
                        if (z2 && !z) {
                            fD += bVar == c.a.a.a.c.e.b.LEFT_TO_RIGHT ? fE : -fE;
                        } else if (z) {
                            fD = f9;
                        }
                        if (bVar == c.a.a.a.c.e.b.RIGHT_TO_LEFT) {
                            fD -= c.a.a.a.l.h.d(this.f3835b, str);
                        }
                        float f14 = fD;
                        if (z) {
                            f12 += fL + f2;
                            c(canvas, f14, f12 + fL, fVar.f3724a);
                        } else {
                            c(canvas, f14, f12 + fL, fVar.f3724a);
                        }
                        f12 += fL + f2;
                        f13 = 0.0f;
                    } else {
                        f13 += fE6 + f10;
                        z = true;
                    }
                    i6++;
                    bVarM = bVar;
                    f10 = f10;
                    fA = fA;
                    fM = f9;
                }
                return;
            }
            float f15 = fM;
            float f16 = f10;
            List<c.a.a.a.l.a> listL = this.f3837d.l();
            List<c.a.a.a.l.a> listK = this.f3837d.k();
            List<Boolean> listJ = this.f3837d.j();
            int i7 = a.f3842b[fVarA.ordinal()];
            if (i7 != 1) {
                if (i7 != 2) {
                    fE5 = i7 != 3 ? 0.0f : fE5 + ((this.f3845a.l() - this.f3837d.y) / 2.0f);
                } else {
                    fE5 = (this.f3845a.l() - fE5) - this.f3837d.y;
                }
            }
            int length = fVarArrN.length;
            float f17 = f15;
            int i8 = 0;
            int i9 = 0;
            while (i8 < length) {
                float f18 = f16;
                c.a.a.a.c.f fVar3 = fVarArrN[i8];
                float f19 = f17;
                int i10 = length;
                boolean z3 = fVar3.f3725b != c.a.a.a.c.e.c.NONE;
                float fE7 = Float.isNaN(fVar3.f3726c) ? fE3 : c.a.a.a.l.h.e(fVar3.f3726c);
                if (i8 >= listJ.size() || !listJ.get(i8).booleanValue()) {
                    f3 = f19;
                    f4 = fE5;
                } else {
                    f4 = fE5 + fL + f2;
                    f3 = f15;
                }
                if (f3 == f15 && dVarU == c.a.a.a.c.e.d.CENTER && i9 < listL.size()) {
                    f3 += (bVarM == c.a.a.a.c.e.b.RIGHT_TO_LEFT ? listL.get(i9).f3851e : -listL.get(i9).f3851e) / 2.0f;
                    i9++;
                }
                int i11 = i9;
                boolean z4 = fVar3.f3724a == null;
                if (z3) {
                    if (bVarM == c.a.a.a.c.e.b.RIGHT_TO_LEFT) {
                        f3 -= fE7;
                    }
                    float f20 = f3;
                    list2 = listL;
                    i2 = i8;
                    list = listJ;
                    b(canvas, f20, f4 + fA, fVar3, this.f3837d);
                    f3 = bVarM == c.a.a.a.c.e.b.LEFT_TO_RIGHT ? f20 + fE7 : f20;
                } else {
                    list = listJ;
                    list2 = listL;
                    i2 = i8;
                }
                if (z4) {
                    f5 = f11;
                    if (bVarM == c.a.a.a.c.e.b.RIGHT_TO_LEFT) {
                        f6 = f18;
                        f7 = -f6;
                    } else {
                        f6 = f18;
                        f7 = f6;
                    }
                    f17 = f3 + f7;
                } else {
                    if (z3) {
                        f3 += bVarM == c.a.a.a.c.e.b.RIGHT_TO_LEFT ? -fE : fE;
                    }
                    c.a.a.a.c.e.b bVar4 = c.a.a.a.c.e.b.RIGHT_TO_LEFT;
                    if (bVarM == bVar4) {
                        f3 -= listK.get(i2).f3851e;
                    }
                    c(canvas, f3, f4 + fL, fVar3.f3724a);
                    if (bVarM == c.a.a.a.c.e.b.LEFT_TO_RIGHT) {
                        f3 += listK.get(i2).f3851e;
                    }
                    if (bVarM == bVar4) {
                        f5 = f11;
                        f8 = -f5;
                    } else {
                        f5 = f11;
                        f8 = f5;
                    }
                    f17 = f3 + f8;
                    f6 = f18;
                }
                f11 = f5;
                f16 = f6;
                i8 = i2 + 1;
                fE5 = f4;
                length = i10;
                i9 = i11;
                listL = list2;
                listJ = list;
            }
        }
    }
}
