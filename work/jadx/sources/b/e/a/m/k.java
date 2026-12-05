package b.e.a.m;

import java.util.HashSet;

/* JADX INFO: compiled from: VirtualLayout.java */
/* JADX INFO: loaded from: classes.dex */
public class k extends i {
    private int L0 = 0;
    private int M0 = 0;
    private int N0 = 0;
    private int O0 = 0;
    private int P0 = 0;
    private int Q0 = 0;
    private int R0 = 0;
    private int S0 = 0;
    private boolean T0 = false;
    private int U0 = 0;
    private int V0 = 0;
    protected b.e.a.m.m.b.a W0 = new b.e.a.m.m.b.a();
    b.e.a.m.m.b.InterfaceC0047b X0 = null;

    @Override // b.e.a.m.i, b.e.a.m.h
    public void b(f fVar) {
        k1();
    }

    public void k1() {
        for (int i2 = 0; i2 < this.K0; i2++) {
            e eVar = this.J0[i2];
            if (eVar != null) {
                eVar.L0(true);
            }
        }
    }

    public boolean l1(HashSet<e> hashSet) {
        for (int i2 = 0; i2 < this.K0; i2++) {
            if (hashSet.contains(this.J0[i2])) {
                return true;
            }
        }
        return false;
    }

    public boolean m1() {
        return this.T0;
    }
}
