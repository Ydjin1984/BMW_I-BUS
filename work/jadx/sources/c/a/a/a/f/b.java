package c.a.a.a.f;

import c.a.a.a.d.i;
import c.a.a.a.d.j;
import c.a.a.a.g.a.b;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: ChartHighlighter.java */
/* JADX INFO: loaded from: classes.dex */
public class b<T extends c.a.a.a.g.a.b> implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected T f3785a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected List<c> f3786b = new ArrayList();

    public b(T t) {
        this.f3785a = t;
    }

    @Override // c.a.a.a.f.e
    public c a(float f2, float f3) {
        c.a.a.a.l.c cVarJ = j(f2, f3);
        float f4 = (float) cVarJ.f3854e;
        c.a.a.a.l.c.c(cVarJ);
        return f(f4, f2, f3);
    }

    protected List<c> b(c.a.a.a.g.b.d dVar, int i2, float f2, i.a aVar) {
        j jVarZ;
        ArrayList arrayList = new ArrayList();
        List<j> listB = dVar.b(f2);
        if (listB.size() == 0 && (jVarZ = dVar.z(f2, Float.NaN, aVar)) != null) {
            listB = dVar.b(jVarZ.o());
        }
        if (listB.size() == 0) {
            return arrayList;
        }
        for (j jVar : listB) {
            c.a.a.a.l.c cVarA = this.f3785a.c(dVar.r()).a(jVar.o(), jVar.l());
            arrayList.add(new c(jVar.o(), jVar.l(), (float) cVarA.f3854e, (float) cVarA.f3855f, i2, dVar.r()));
        }
        return arrayList;
    }

    public c c(List<c> list, float f2, float f3, c.a.a.a.c.i.a aVar, float f4) {
        c cVar = null;
        for (int i2 = 0; i2 < list.size(); i2++) {
            c cVar2 = list.get(i2);
            if (aVar == null || cVar2.b() == aVar) {
                float fE = e(f2, f3, cVar2.h(), cVar2.j());
                if (fE < f4) {
                    cVar = cVar2;
                    f4 = fE;
                }
            }
        }
        return cVar;
    }

    protected c.a.a.a.d.d d() {
        return this.f3785a.getData();
    }

    protected float e(float f2, float f3, float f4, float f5) {
        return (float) Math.hypot(f2 - f4, f3 - f5);
    }

    protected c f(float f2, float f3, float f4) {
        List<c> listH = h(f2, f3, f4);
        if (listH.isEmpty()) {
            return null;
        }
        c.a.a.a.c.i.a aVar = c.a.a.a.c.i.a.LEFT;
        float fI = i(listH, f4, aVar);
        c.a.a.a.c.i.a aVar2 = c.a.a.a.c.i.a.RIGHT;
        return c(listH, f3, f4, fI < i(listH, f4, aVar2) ? aVar : aVar2, this.f3785a.getMaxHighlightDistance());
    }

    protected float g(c cVar) {
        return cVar.j();
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [c.a.a.a.g.b.d] */
    protected List<c> h(float f2, float f3, float f4) {
        this.f3786b.clear();
        c.a.a.a.d.d dVarD = d();
        if (dVarD == null) {
            return this.f3786b;
        }
        int iF = dVarD.f();
        for (int i2 = 0; i2 < iF; i2++) {
            ?? E = dVarD.e(i2);
            if (E.B()) {
                this.f3786b.addAll(b(E, i2, f2, i.a.CLOSEST));
            }
        }
        return this.f3786b;
    }

    protected float i(List<c> list, float f2, c.a.a.a.c.i.a aVar) {
        float f3 = Float.MAX_VALUE;
        for (int i2 = 0; i2 < list.size(); i2++) {
            c cVar = list.get(i2);
            if (cVar.b() == aVar) {
                float fAbs = Math.abs(g(cVar) - f2);
                if (fAbs < f3) {
                    f3 = fAbs;
                }
            }
        }
        return f3;
    }

    protected c.a.a.a.l.c j(float f2, float f3) {
        return this.f3785a.c(c.a.a.a.c.i.a.LEFT).b(f2, f3);
    }
}
