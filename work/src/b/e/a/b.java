package b.e.a;

import java.util.ArrayList;

/* JADX INFO: compiled from: ArrayRow.java */
/* JADX INFO: loaded from: classes.dex */
public class b implements d.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f2710e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    i f2706a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    float f2707b = 0.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    boolean f2708c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    ArrayList<i> f2709d = new ArrayList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    boolean f2711f = false;

    /* JADX INFO: compiled from: ArrayRow.java */
    public interface a {
        float a(int i2);

        float b(i iVar);

        float c(i iVar, boolean z);

        void clear();

        boolean d(i iVar);

        float e(b bVar, boolean z);

        void f(i iVar, float f2);

        i g(int i2);

        void h(i iVar, float f2, boolean z);

        void i(float f2);

        void j();

        int k();
    }

    public b() {
    }

    private boolean u(i iVar, d dVar) {
        return iVar.o <= 1;
    }

    private i w(boolean[] zArr, i iVar) {
        i.a aVar;
        int iK = this.f2710e.k();
        i iVar2 = null;
        float f2 = 0.0f;
        for (int i2 = 0; i2 < iK; i2++) {
            float fA = this.f2710e.a(i2);
            if (fA < 0.0f) {
                i iVarG = this.f2710e.g(i2);
                if ((zArr == null || !zArr[iVarG.f2738e]) && iVarG != iVar && (((aVar = iVarG.l) == i.a.SLACK || aVar == i.a.ERROR) && fA < f2)) {
                    f2 = fA;
                    iVar2 = iVarG;
                }
            }
        }
        return iVar2;
    }

    public void A(d dVar, i iVar, boolean z) {
        if (iVar == null || !iVar.f2742i) {
            return;
        }
        this.f2707b += iVar.f2741h * this.f2710e.b(iVar);
        this.f2710e.c(iVar, z);
        if (z) {
            iVar.d(this);
        }
        if (d.f2718c && this.f2710e.k() == 0) {
            this.f2711f = true;
            dVar.j = true;
        }
    }

    public void B(d dVar, b bVar, boolean z) {
        this.f2707b += bVar.f2707b * this.f2710e.e(bVar, z);
        if (z) {
            bVar.f2706a.d(this);
        }
        if (d.f2718c && this.f2706a != null && this.f2710e.k() == 0) {
            this.f2711f = true;
            dVar.j = true;
        }
    }

    public void C(d dVar, i iVar, boolean z) {
        if (iVar == null || !iVar.p) {
            return;
        }
        float fB = this.f2710e.b(iVar);
        this.f2707b += iVar.r * fB;
        this.f2710e.c(iVar, z);
        if (z) {
            iVar.d(this);
        }
        this.f2710e.h(dVar.w.f2715d[iVar.q], fB, z);
        if (d.f2718c && this.f2710e.k() == 0) {
            this.f2711f = true;
            dVar.j = true;
        }
    }

    public void D(d dVar) {
        if (dVar.p.length == 0) {
            return;
        }
        boolean z = false;
        while (!z) {
            int iK = this.f2710e.k();
            for (int i2 = 0; i2 < iK; i2++) {
                i iVarG = this.f2710e.g(i2);
                if (iVarG.f2739f != -1 || iVarG.f2742i || iVarG.p) {
                    this.f2709d.add(iVarG);
                }
            }
            int size = this.f2709d.size();
            if (size > 0) {
                for (int i3 = 0; i3 < size; i3++) {
                    i iVar = this.f2709d.get(i3);
                    if (iVar.f2742i) {
                        A(dVar, iVar, true);
                    } else if (iVar.p) {
                        C(dVar, iVar, true);
                    } else {
                        B(dVar, dVar.p[iVar.f2739f], true);
                    }
                }
                this.f2709d.clear();
            } else {
                z = true;
            }
        }
        if (d.f2718c && this.f2706a != null && this.f2710e.k() == 0) {
            this.f2711f = true;
            dVar.j = true;
        }
    }

    @Override // b.e.a.d.a
    public i a(d dVar, boolean[] zArr) {
        return w(zArr, null);
    }

    @Override // b.e.a.d.a
    public void b(i iVar) {
        int i2 = iVar.f2740g;
        float f2 = 1.0f;
        if (i2 != 1) {
            if (i2 == 2) {
                f2 = 1000.0f;
            } else if (i2 == 3) {
                f2 = 1000000.0f;
            } else if (i2 == 4) {
                f2 = 1.0E9f;
            } else if (i2 == 5) {
                f2 = 1.0E12f;
            }
        }
        this.f2710e.f(iVar, f2);
    }

    @Override // b.e.a.d.a
    public void c(d.a aVar) {
        if (aVar instanceof b) {
            b bVar = (b) aVar;
            this.f2706a = null;
            this.f2710e.clear();
            for (int i2 = 0; i2 < bVar.f2710e.k(); i2++) {
                this.f2710e.h(bVar.f2710e.g(i2), bVar.f2710e.a(i2), true);
            }
        }
    }

    @Override // b.e.a.d.a
    public void clear() {
        this.f2710e.clear();
        this.f2706a = null;
        this.f2707b = 0.0f;
    }

    public b d(d dVar, int i2) {
        this.f2710e.f(dVar.o(i2, "ep"), 1.0f);
        this.f2710e.f(dVar.o(i2, "em"), -1.0f);
        return this;
    }

    b e(i iVar, int i2) {
        this.f2710e.f(iVar, i2);
        return this;
    }

    boolean f(d dVar) {
        boolean z;
        i iVarG = g(dVar);
        if (iVarG == null) {
            z = true;
        } else {
            x(iVarG);
            z = false;
        }
        if (this.f2710e.k() == 0) {
            this.f2711f = true;
        }
        return z;
    }

    i g(d dVar) {
        int iK = this.f2710e.k();
        i iVar = null;
        i iVar2 = null;
        boolean z = false;
        boolean z2 = false;
        float f2 = 0.0f;
        float f3 = 0.0f;
        for (int i2 = 0; i2 < iK; i2++) {
            float fA = this.f2710e.a(i2);
            i iVarG = this.f2710e.g(i2);
            if (iVarG.l == i.a.UNRESTRICTED) {
                if (iVar == null || f2 > fA) {
                    boolean zU = u(iVarG, dVar);
                    z = zU;
                    f2 = fA;
                    iVar = iVarG;
                } else if (!z && u(iVarG, dVar)) {
                    f2 = fA;
                    iVar = iVarG;
                    z = true;
                }
            } else if (iVar == null && fA < 0.0f) {
                if (iVar2 == null || f3 > fA) {
                    boolean zU2 = u(iVarG, dVar);
                    z2 = zU2;
                    f3 = fA;
                    iVar2 = iVarG;
                } else if (!z2 && u(iVarG, dVar)) {
                    f3 = fA;
                    iVar2 = iVarG;
                    z2 = true;
                }
            }
        }
        return iVar != null ? iVar : iVar2;
    }

    @Override // b.e.a.d.a
    public i getKey() {
        return this.f2706a;
    }

    b h(i iVar, i iVar2, int i2, float f2, i iVar3, i iVar4, int i3) {
        if (iVar2 == iVar3) {
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar4, 1.0f);
            this.f2710e.f(iVar2, -2.0f);
            return this;
        }
        if (f2 == 0.5f) {
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar2, -1.0f);
            this.f2710e.f(iVar3, -1.0f);
            this.f2710e.f(iVar4, 1.0f);
            if (i2 > 0 || i3 > 0) {
                this.f2707b = (-i2) + i3;
            }
        } else if (f2 <= 0.0f) {
            this.f2710e.f(iVar, -1.0f);
            this.f2710e.f(iVar2, 1.0f);
            this.f2707b = i2;
        } else if (f2 >= 1.0f) {
            this.f2710e.f(iVar4, -1.0f);
            this.f2710e.f(iVar3, 1.0f);
            this.f2707b = -i3;
        } else {
            float f3 = 1.0f - f2;
            this.f2710e.f(iVar, f3 * 1.0f);
            this.f2710e.f(iVar2, f3 * (-1.0f));
            this.f2710e.f(iVar3, (-1.0f) * f2);
            this.f2710e.f(iVar4, 1.0f * f2);
            if (i2 > 0 || i3 > 0) {
                this.f2707b = ((-i2) * f3) + (i3 * f2);
            }
        }
        return this;
    }

    b i(i iVar, int i2) {
        this.f2706a = iVar;
        float f2 = i2;
        iVar.f2741h = f2;
        this.f2707b = f2;
        this.f2711f = true;
        return this;
    }

    @Override // b.e.a.d.a
    public boolean isEmpty() {
        return this.f2706a == null && this.f2707b == 0.0f && this.f2710e.k() == 0;
    }

    b j(i iVar, i iVar2, float f2) {
        this.f2710e.f(iVar, -1.0f);
        this.f2710e.f(iVar2, f2);
        return this;
    }

    public b k(i iVar, i iVar2, i iVar3, i iVar4, float f2) {
        this.f2710e.f(iVar, -1.0f);
        this.f2710e.f(iVar2, 1.0f);
        this.f2710e.f(iVar3, f2);
        this.f2710e.f(iVar4, -f2);
        return this;
    }

    public b l(float f2, float f3, float f4, i iVar, i iVar2, i iVar3, i iVar4) {
        this.f2707b = 0.0f;
        if (f3 == 0.0f || f2 == f4) {
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar2, -1.0f);
            this.f2710e.f(iVar4, 1.0f);
            this.f2710e.f(iVar3, -1.0f);
        } else if (f2 == 0.0f) {
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar2, -1.0f);
        } else if (f4 == 0.0f) {
            this.f2710e.f(iVar3, 1.0f);
            this.f2710e.f(iVar4, -1.0f);
        } else {
            float f5 = (f2 / f3) / (f4 / f3);
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar2, -1.0f);
            this.f2710e.f(iVar4, f5);
            this.f2710e.f(iVar3, -f5);
        }
        return this;
    }

    public b m(i iVar, int i2) {
        if (i2 < 0) {
            this.f2707b = i2 * (-1);
            this.f2710e.f(iVar, 1.0f);
        } else {
            this.f2707b = i2;
            this.f2710e.f(iVar, -1.0f);
        }
        return this;
    }

    public b n(i iVar, i iVar2, int i2) {
        boolean z = false;
        if (i2 != 0) {
            if (i2 < 0) {
                i2 *= -1;
                z = true;
            }
            this.f2707b = i2;
        }
        if (z) {
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar2, -1.0f);
        } else {
            this.f2710e.f(iVar, -1.0f);
            this.f2710e.f(iVar2, 1.0f);
        }
        return this;
    }

    public b o(i iVar, i iVar2, i iVar3, int i2) {
        boolean z = false;
        if (i2 != 0) {
            if (i2 < 0) {
                i2 *= -1;
                z = true;
            }
            this.f2707b = i2;
        }
        if (z) {
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar2, -1.0f);
            this.f2710e.f(iVar3, -1.0f);
        } else {
            this.f2710e.f(iVar, -1.0f);
            this.f2710e.f(iVar2, 1.0f);
            this.f2710e.f(iVar3, 1.0f);
        }
        return this;
    }

    public b p(i iVar, i iVar2, i iVar3, int i2) {
        boolean z = false;
        if (i2 != 0) {
            if (i2 < 0) {
                i2 *= -1;
                z = true;
            }
            this.f2707b = i2;
        }
        if (z) {
            this.f2710e.f(iVar, 1.0f);
            this.f2710e.f(iVar2, -1.0f);
            this.f2710e.f(iVar3, 1.0f);
        } else {
            this.f2710e.f(iVar, -1.0f);
            this.f2710e.f(iVar2, 1.0f);
            this.f2710e.f(iVar3, -1.0f);
        }
        return this;
    }

    public b q(i iVar, i iVar2, i iVar3, i iVar4, float f2) {
        this.f2710e.f(iVar3, 0.5f);
        this.f2710e.f(iVar4, 0.5f);
        this.f2710e.f(iVar, -0.5f);
        this.f2710e.f(iVar2, -0.5f);
        this.f2707b = -f2;
        return this;
    }

    void r() {
        float f2 = this.f2707b;
        if (f2 < 0.0f) {
            this.f2707b = f2 * (-1.0f);
            this.f2710e.j();
        }
    }

    boolean s() {
        i iVar = this.f2706a;
        return iVar != null && (iVar.l == i.a.UNRESTRICTED || this.f2707b >= 0.0f);
    }

    boolean t(i iVar) {
        return this.f2710e.d(iVar);
    }

    public String toString() {
        return z();
    }

    public i v(i iVar) {
        return w(null, iVar);
    }

    void x(i iVar) {
        i iVar2 = this.f2706a;
        if (iVar2 != null) {
            this.f2710e.f(iVar2, -1.0f);
            this.f2706a.f2739f = -1;
            this.f2706a = null;
        }
        float fC = this.f2710e.c(iVar, true) * (-1.0f);
        this.f2706a = iVar;
        if (fC == 1.0f) {
            return;
        }
        this.f2707b /= fC;
        this.f2710e.i(fC);
    }

    public void y() {
        this.f2706a = null;
        this.f2710e.clear();
        this.f2707b = 0.0f;
        this.f2711f = false;
    }

    String z() {
        boolean z;
        String str = (this.f2706a == null ? "0" : "" + this.f2706a) + " = ";
        if (this.f2707b != 0.0f) {
            str = str + this.f2707b;
            z = true;
        } else {
            z = false;
        }
        int iK = this.f2710e.k();
        for (int i2 = 0; i2 < iK; i2++) {
            i iVarG = this.f2710e.g(i2);
            if (iVarG != null) {
                float fA = this.f2710e.a(i2);
                if (fA != 0.0f) {
                    String string = iVarG.toString();
                    if (z) {
                        if (fA > 0.0f) {
                            str = str + " + ";
                        } else {
                            str = str + " - ";
                            fA *= -1.0f;
                        }
                    } else if (fA < 0.0f) {
                        str = str + "- ";
                        fA *= -1.0f;
                    }
                    str = fA == 1.0f ? str + string : str + fA + " " + string;
                    z = true;
                }
            }
        }
        if (z) {
            return str;
        }
        return str + "0.0";
    }

    public b(c cVar) {
        this.f2710e = new b.e.a.a(this, cVar);
    }
}
