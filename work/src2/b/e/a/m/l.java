package b.e.a.m;

import java.util.ArrayList;

/* JADX INFO: compiled from: WidgetContainer.java */
/* JADX INFO: loaded from: classes.dex */
public class l extends e {
    public ArrayList<e> J0 = new ArrayList<>();

    public void c(e eVar) {
        this.J0.add(eVar);
        if (eVar.I() != null) {
            ((l) eVar.I()).k1(eVar);
        }
        eVar.T0(this);
    }

    public ArrayList<e> i1() {
        return this.J0;
    }

    public void j1() {
        ArrayList<e> arrayList = this.J0;
        if (arrayList == null) {
            return;
        }
        int size = arrayList.size();
        for (int i2 = 0; i2 < size; i2++) {
            e eVar = this.J0.get(i2);
            if (eVar instanceof l) {
                ((l) eVar).j1();
            }
        }
    }

    public void k1(e eVar) {
        this.J0.remove(eVar);
        eVar.o0();
    }

    public void l1() {
        this.J0.clear();
    }

    @Override // b.e.a.m.e
    public void o0() {
        this.J0.clear();
        super.o0();
    }

    @Override // b.e.a.m.e
    public void q0(b.e.a.c cVar) {
        super.q0(cVar);
        int size = this.J0.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.J0.get(i2).q0(cVar);
        }
    }
}
