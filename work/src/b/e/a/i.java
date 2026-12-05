package b.e.a;

import java.util.Arrays;
import java.util.HashSet;

/* JADX INFO: compiled from: SolverVariable.java */
/* JADX INFO: loaded from: classes.dex */
public class i implements Comparable<i> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static int f2735b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2736c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f2737d;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f2741h;
    a l;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2738e = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f2739f = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2740g = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f2742i = false;
    float[] j = new float[9];
    float[] k = new float[9];
    b[] m = new b[16];
    int n = 0;
    public int o = 0;
    boolean p = false;
    int q = -1;
    float r = 0.0f;
    HashSet<b> s = null;

    /* JADX INFO: compiled from: SolverVariable.java */
    public enum a {
        UNRESTRICTED,
        CONSTANT,
        SLACK,
        ERROR,
        UNKNOWN
    }

    public i(a aVar, String str) {
        this.l = aVar;
    }

    static void c() {
        f2735b++;
    }

    public final void a(b bVar) {
        int i2 = 0;
        while (true) {
            int i3 = this.n;
            if (i2 >= i3) {
                b[] bVarArr = this.m;
                if (i3 >= bVarArr.length) {
                    this.m = (b[]) Arrays.copyOf(bVarArr, bVarArr.length * 2);
                }
                b[] bVarArr2 = this.m;
                int i4 = this.n;
                bVarArr2[i4] = bVar;
                this.n = i4 + 1;
                return;
            }
            if (this.m[i2] == bVar) {
                return;
            } else {
                i2++;
            }
        }
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public int compareTo(i iVar) {
        return this.f2738e - iVar.f2738e;
    }

    public final void d(b bVar) {
        int i2 = this.n;
        int i3 = 0;
        while (i3 < i2) {
            if (this.m[i3] == bVar) {
                while (i3 < i2 - 1) {
                    b[] bVarArr = this.m;
                    int i4 = i3 + 1;
                    bVarArr[i3] = bVarArr[i4];
                    i3 = i4;
                }
                this.n--;
                return;
            }
            i3++;
        }
    }

    public void e() {
        this.f2737d = null;
        this.l = a.UNKNOWN;
        this.f2740g = 0;
        this.f2738e = -1;
        this.f2739f = -1;
        this.f2741h = 0.0f;
        this.f2742i = false;
        this.p = false;
        this.q = -1;
        this.r = 0.0f;
        int i2 = this.n;
        for (int i3 = 0; i3 < i2; i3++) {
            this.m[i3] = null;
        }
        this.n = 0;
        this.o = 0;
        this.f2736c = false;
        Arrays.fill(this.k, 0.0f);
    }

    public void f(d dVar, float f2) {
        this.f2741h = f2;
        this.f2742i = true;
        this.p = false;
        this.q = -1;
        this.r = 0.0f;
        int i2 = this.n;
        this.f2739f = -1;
        for (int i3 = 0; i3 < i2; i3++) {
            this.m[i3].A(dVar, this, false);
        }
        this.n = 0;
    }

    public void g(a aVar, String str) {
        this.l = aVar;
    }

    public final void h(d dVar, b bVar) {
        int i2 = this.n;
        for (int i3 = 0; i3 < i2; i3++) {
            this.m[i3].B(dVar, bVar, false);
        }
        this.n = 0;
    }

    public String toString() {
        if (this.f2737d != null) {
            return "" + this.f2737d;
        }
        return "" + this.f2738e;
    }
}
