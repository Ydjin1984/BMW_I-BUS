package c.a.a.a.f;

/* JADX INFO: compiled from: BarHighlighter.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends b<c.a.a.a.g.a.a> {
    public a(c.a.a.a.g.a.a aVar) {
        super(aVar);
    }

    @Override // c.a.a.a.f.b, c.a.a.a.f.e
    public c a(float f2, float f3) {
        c cVarA = super.a(f2, f3);
        if (cVarA == null) {
            return null;
        }
        c.a.a.a.l.c cVarJ = j(f2, f3);
        c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) ((c.a.a.a.g.a.a) this.f3785a).getBarData().e(cVarA.c());
        if (aVar.l()) {
            return l(cVarA, aVar, (float) cVarJ.f3854e, (float) cVarJ.f3855f);
        }
        c.a.a.a.l.c.c(cVarJ);
        return cVarA;
    }

    @Override // c.a.a.a.f.b
    protected c.a.a.a.d.d d() {
        return ((c.a.a.a.g.a.a) this.f3785a).getBarData();
    }

    @Override // c.a.a.a.f.b
    protected float e(float f2, float f3, float f4, float f5) {
        return Math.abs(f2 - f4);
    }

    protected int k(f[] fVarArr, float f2) {
        if (fVarArr == null || fVarArr.length == 0) {
            return 0;
        }
        if (fVarArr.length > 0) {
            f fVar = fVarArr[0];
            throw null;
        }
        f fVar2 = fVarArr[Math.max(fVarArr.length - 1, 0)];
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public c l(c cVar, c.a.a.a.g.b.a aVar, float f2, float f3) {
        c.a.a.a.d.c cVar2 = (c.a.a.a.d.c) aVar.M(f2, f3);
        if (cVar2 == null) {
            return null;
        }
        if (cVar2.s() == null) {
            return cVar;
        }
        f[] fVarArrR = cVar2.r();
        if (fVarArrR.length <= 0) {
            return null;
        }
        int iK = k(fVarArrR, f3);
        ((c.a.a.a.g.a.a) this.f3785a).c(aVar.r());
        cVar.g();
        f fVar = fVarArrR[iK];
        throw null;
    }
}
