package b.e.a.m.m;

import java.util.ArrayList;

/* JADX INFO: compiled from: RunGroup.java */
/* JADX INFO: loaded from: classes.dex */
class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static int f2879a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    p f2882d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    p f2883e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f2885g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f2886h;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2880b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2881c = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    ArrayList<p> f2884f = new ArrayList<>();

    public m(p pVar, int i2) {
        this.f2882d = null;
        this.f2883e = null;
        this.f2885g = 0;
        int i3 = f2879a;
        this.f2885g = i3;
        f2879a = i3 + 1;
        this.f2882d = pVar;
        this.f2883e = pVar;
        this.f2886h = i2;
    }

    private long c(f fVar, long j) {
        p pVar = fVar.f2861d;
        if (pVar instanceof k) {
            return j;
        }
        int size = fVar.k.size();
        long jMin = j;
        for (int i2 = 0; i2 < size; i2++) {
            d dVar = fVar.k.get(i2);
            if (dVar instanceof f) {
                f fVar2 = (f) dVar;
                if (fVar2.f2861d != pVar) {
                    jMin = Math.min(jMin, c(fVar2, ((long) fVar2.f2863f) + j));
                }
            }
        }
        if (fVar != pVar.f2911i) {
            return jMin;
        }
        long j2 = j - pVar.j();
        return Math.min(Math.min(jMin, c(pVar.f2910h, j2)), j2 - ((long) pVar.f2910h.f2863f));
    }

    private long d(f fVar, long j) {
        p pVar = fVar.f2861d;
        if (pVar instanceof k) {
            return j;
        }
        int size = fVar.k.size();
        long jMax = j;
        for (int i2 = 0; i2 < size; i2++) {
            d dVar = fVar.k.get(i2);
            if (dVar instanceof f) {
                f fVar2 = (f) dVar;
                if (fVar2.f2861d != pVar) {
                    jMax = Math.max(jMax, d(fVar2, ((long) fVar2.f2863f) + j));
                }
            }
        }
        if (fVar != pVar.f2910h) {
            return jMax;
        }
        long j2 = j + pVar.j();
        return Math.max(Math.max(jMax, d(pVar.f2911i, j2)), j2 - ((long) pVar.f2911i.f2863f));
    }

    public void a(p pVar) {
        this.f2884f.add(pVar);
        this.f2883e = pVar;
    }

    public long b(b.e.a.m.f fVar, int i2) {
        long j;
        int i3;
        p pVar = this.f2882d;
        if (pVar instanceof c) {
            if (((c) pVar).f2908f != i2) {
                return 0L;
            }
        } else if (i2 == 0) {
            if (!(pVar instanceof l)) {
                return 0L;
            }
        } else if (!(pVar instanceof n)) {
            return 0L;
        }
        f fVar2 = (i2 == 0 ? fVar.f2824f : fVar.f2825g).f2910h;
        f fVar3 = (i2 == 0 ? fVar.f2824f : fVar.f2825g).f2911i;
        boolean zContains = pVar.f2910h.l.contains(fVar2);
        boolean zContains2 = this.f2882d.f2911i.l.contains(fVar3);
        long j2 = this.f2882d.j();
        if (zContains && zContains2) {
            long jD = d(this.f2882d.f2910h, 0L);
            long jC = c(this.f2882d.f2911i, 0L);
            long j3 = jD - j2;
            p pVar2 = this.f2882d;
            int i4 = pVar2.f2911i.f2863f;
            if (j3 >= (-i4)) {
                j3 += (long) i4;
            }
            int i5 = pVar2.f2910h.f2863f;
            long j4 = ((-jC) - j2) - ((long) i5);
            if (j4 >= i5) {
                j4 -= (long) i5;
            }
            float fO = pVar2.f2904b.o(i2);
            float f2 = fO > 0.0f ? (long) ((j4 / fO) + (j3 / (1.0f - fO))) : 0L;
            long j5 = ((long) ((f2 * fO) + 0.5f)) + j2 + ((long) ((f2 * (1.0f - fO)) + 0.5f));
            p pVar3 = this.f2882d;
            j = ((long) pVar3.f2910h.f2863f) + j5;
            i3 = pVar3.f2911i.f2863f;
        } else {
            if (zContains) {
                f fVar4 = this.f2882d.f2910h;
                return Math.max(d(fVar4, fVar4.f2863f), ((long) this.f2882d.f2910h.f2863f) + j2);
            }
            if (zContains2) {
                f fVar5 = this.f2882d.f2911i;
                return Math.max(-c(fVar5, fVar5.f2863f), ((long) (-this.f2882d.f2911i.f2863f)) + j2);
            }
            p pVar4 = this.f2882d;
            j = ((long) pVar4.f2910h.f2863f) + pVar4.j();
            i3 = this.f2882d.f2911i.f2863f;
        }
        return j - ((long) i3);
    }
}
