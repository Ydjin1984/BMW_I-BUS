package b.e.a.m;

import b.e.a.m.m.o;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: compiled from: HelperWidget.java */
/* JADX INFO: loaded from: classes.dex */
public class i extends e implements h {
    public e[] J0 = new e[4];
    public int K0 = 0;

    @Override // b.e.a.m.h
    public void a() {
        this.K0 = 0;
        Arrays.fill(this.J0, (Object) null);
    }

    @Override // b.e.a.m.h
    public void b(f fVar) {
    }

    @Override // b.e.a.m.h
    public void c(e eVar) {
        if (eVar == this || eVar == null) {
            return;
        }
        int i2 = this.K0 + 1;
        e[] eVarArr = this.J0;
        if (i2 > eVarArr.length) {
            this.J0 = (e[]) Arrays.copyOf(eVarArr, eVarArr.length * 2);
        }
        e[] eVarArr2 = this.J0;
        int i3 = this.K0;
        eVarArr2[i3] = eVar;
        this.K0 = i3 + 1;
    }

    public void i1(ArrayList<o> arrayList, int i2, o oVar) {
        for (int i3 = 0; i3 < this.K0; i3++) {
            oVar.a(this.J0[i3]);
        }
        for (int i4 = 0; i4 < this.K0; i4++) {
            b.e.a.m.m.i.a(this.J0[i4], i2, arrayList, oVar);
        }
    }

    public int j1(int i2) {
        int i3;
        int i4;
        for (int i5 = 0; i5 < this.K0; i5++) {
            e eVar = this.J0[i5];
            if (i2 == 0 && (i4 = eVar.H0) != -1) {
                return i4;
            }
            if (i2 == 1 && (i3 = eVar.I0) != -1) {
                return i3;
            }
        }
        return -1;
    }
}
