package c.a.a.a.f;

import c.a.a.a.d.i;
import c.a.a.a.d.j;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: HorizontalBarHighlighter.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends a {
    public d(c.a.a.a.g.a.a aVar) {
        super(aVar);
    }

    @Override // c.a.a.a.f.a, c.a.a.a.f.b, c.a.a.a.f.e
    public c a(float f2, float f3) {
        c.a.a.a.d.a barData = ((c.a.a.a.g.a.a) this.f3785a).getBarData();
        c.a.a.a.l.c cVarJ = j(f3, f2);
        c cVarF = f((float) cVarJ.f3855f, f3, f2);
        if (cVarF == null) {
            return null;
        }
        c.a.a.a.g.b.a aVar = (c.a.a.a.g.b.a) barData.e(cVarF.c());
        if (aVar.l()) {
            return l(cVarF, aVar, (float) cVarJ.f3855f, (float) cVarJ.f3854e);
        }
        c.a.a.a.l.c.c(cVarJ);
        return cVarF;
    }

    @Override // c.a.a.a.f.b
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
            c.a.a.a.l.c cVarA = ((c.a.a.a.g.a.a) this.f3785a).c(dVar.r()).a(jVar.l(), jVar.o());
            arrayList.add(new c(jVar.o(), jVar.l(), (float) cVarA.f3854e, (float) cVarA.f3855f, i2, dVar.r()));
        }
        return arrayList;
    }

    @Override // c.a.a.a.f.a, c.a.a.a.f.b
    protected float e(float f2, float f3, float f4, float f5) {
        return Math.abs(f3 - f5);
    }
}
