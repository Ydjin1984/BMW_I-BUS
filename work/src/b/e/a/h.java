package b.e.a;

import java.util.Arrays;
import java.util.Comparator;

/* JADX INFO: compiled from: PriorityGoalRow.java */
/* JADX INFO: loaded from: classes.dex */
public class h extends b.e.a.b {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f2728g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private i[] f2729h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private i[] f2730i;
    private int j;
    b k;
    c l;

    /* JADX INFO: compiled from: PriorityGoalRow.java */
    class a implements Comparator<i> {
        a() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(i iVar, i iVar2) {
            return iVar.f2738e - iVar2.f2738e;
        }
    }

    /* JADX INFO: compiled from: PriorityGoalRow.java */
    class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        i f2732a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        h f2733b;

        public b(h hVar) {
            this.f2733b = hVar;
        }

        public boolean a(i iVar, float f2) {
            boolean z = true;
            if (!this.f2732a.f2736c) {
                for (int i2 = 0; i2 < 9; i2++) {
                    float f3 = iVar.k[i2];
                    if (f3 != 0.0f) {
                        float f4 = f3 * f2;
                        if (Math.abs(f4) < 1.0E-4f) {
                            f4 = 0.0f;
                        }
                        this.f2732a.k[i2] = f4;
                    } else {
                        this.f2732a.k[i2] = 0.0f;
                    }
                }
                return true;
            }
            for (int i3 = 0; i3 < 9; i3++) {
                float[] fArr = this.f2732a.k;
                fArr[i3] = fArr[i3] + (iVar.k[i3] * f2);
                if (Math.abs(fArr[i3]) < 1.0E-4f) {
                    this.f2732a.k[i3] = 0.0f;
                } else {
                    z = false;
                }
            }
            if (z) {
                h.this.G(this.f2732a);
            }
            return false;
        }

        public void b(i iVar) {
            this.f2732a = iVar;
        }

        public final boolean c() {
            for (int i2 = 8; i2 >= 0; i2--) {
                float f2 = this.f2732a.k[i2];
                if (f2 > 0.0f) {
                    return false;
                }
                if (f2 < 0.0f) {
                    return true;
                }
            }
            return false;
        }

        public final boolean d(i iVar) {
            for (int i2 = 8; i2 >= 0; i2--) {
                float f2 = iVar.k[i2];
                float f3 = this.f2732a.k[i2];
                if (f3 != f2) {
                    if (f3 < f2) {
                        return true;
                    }
                }
            }
            return false;
        }

        public void e() {
            Arrays.fill(this.f2732a.k, 0.0f);
        }

        public String toString() {
            String str = "[ ";
            if (this.f2732a != null) {
                for (int i2 = 0; i2 < 9; i2++) {
                    str = str + this.f2732a.k[i2] + " ";
                }
            }
            return str + "] " + this.f2732a;
        }
    }

    public h(c cVar) {
        super(cVar);
        this.f2728g = 128;
        this.f2729h = new i[128];
        this.f2730i = new i[128];
        this.j = 0;
        this.k = new b(this);
        this.l = cVar;
    }

    private final void F(i iVar) {
        int i2;
        int i3 = this.j + 1;
        i[] iVarArr = this.f2729h;
        if (i3 > iVarArr.length) {
            i[] iVarArr2 = (i[]) Arrays.copyOf(iVarArr, iVarArr.length * 2);
            this.f2729h = iVarArr2;
            this.f2730i = (i[]) Arrays.copyOf(iVarArr2, iVarArr2.length * 2);
        }
        i[] iVarArr3 = this.f2729h;
        int i4 = this.j;
        iVarArr3[i4] = iVar;
        int i5 = i4 + 1;
        this.j = i5;
        if (i5 > 1 && iVarArr3[i5 - 1].f2738e > iVar.f2738e) {
            int i6 = 0;
            while (true) {
                i2 = this.j;
                if (i6 >= i2) {
                    break;
                }
                this.f2730i[i6] = this.f2729h[i6];
                i6++;
            }
            Arrays.sort(this.f2730i, 0, i2, new a());
            for (int i7 = 0; i7 < this.j; i7++) {
                this.f2729h[i7] = this.f2730i[i7];
            }
        }
        iVar.f2736c = true;
        iVar.a(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void G(i iVar) {
        int i2 = 0;
        while (i2 < this.j) {
            if (this.f2729h[i2] == iVar) {
                while (true) {
                    int i3 = this.j;
                    if (i2 >= i3 - 1) {
                        this.j = i3 - 1;
                        iVar.f2736c = false;
                        return;
                    } else {
                        i[] iVarArr = this.f2729h;
                        int i4 = i2 + 1;
                        iVarArr[i2] = iVarArr[i4];
                        i2 = i4;
                    }
                }
            } else {
                i2++;
            }
        }
    }

    @Override // b.e.a.b
    public void B(d dVar, b.e.a.b bVar, boolean z) {
        i iVar = bVar.f2706a;
        if (iVar == null) {
            return;
        }
        b.e.a.b.a aVar = bVar.f2710e;
        int iK = aVar.k();
        for (int i2 = 0; i2 < iK; i2++) {
            i iVarG = aVar.g(i2);
            float fA = aVar.a(i2);
            this.k.b(iVarG);
            if (this.k.a(iVar, fA)) {
                F(iVarG);
            }
            this.f2707b += bVar.f2707b * fA;
        }
        G(iVar);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002e  */
    @Override // b.e.a.b, b.e.a.d.a
    public i a(d dVar, boolean[] zArr) {
        int i2 = -1;
        for (int i3 = 0; i3 < this.j; i3++) {
            i iVar = this.f2729h[i3];
            if (!zArr[iVar.f2738e]) {
                this.k.b(iVar);
                if (i2 == -1) {
                    if (this.k.c()) {
                        i2 = i3;
                    }
                } else if (this.k.d(this.f2729h[i2])) {
                    i2 = i3;
                }
            }
        }
        if (i2 == -1) {
            return null;
        }
        return this.f2729h[i2];
    }

    @Override // b.e.a.b, b.e.a.d.a
    public void b(i iVar) {
        this.k.b(iVar);
        this.k.e();
        iVar.k[iVar.f2740g] = 1.0f;
        F(iVar);
    }

    @Override // b.e.a.b, b.e.a.d.a
    public void clear() {
        this.j = 0;
        this.f2707b = 0.0f;
    }

    @Override // b.e.a.b, b.e.a.d.a
    public boolean isEmpty() {
        return this.j == 0;
    }

    @Override // b.e.a.b
    public String toString() {
        String str = " goal -> (" + this.f2707b + ") : ";
        for (int i2 = 0; i2 < this.j; i2++) {
            this.k.b(this.f2729h[i2]);
            str = str + this.k + " ";
        }
        return str;
    }
}
