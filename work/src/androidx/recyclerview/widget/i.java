package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: GapWorker.java */
/* JADX INFO: loaded from: classes.dex */
final class i implements Runnable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final ThreadLocal<i> f2310b = new ThreadLocal<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static Comparator<c> f2311c = new a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    long f2313e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    long f2314f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    ArrayList<RecyclerView> f2312d = new ArrayList<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ArrayList<c> f2315g = new ArrayList<>();

    /* JADX INFO: compiled from: GapWorker.java */
    static class a implements Comparator<c> {
        a() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(c cVar, c cVar2) {
            RecyclerView recyclerView = cVar.f2323d;
            if ((recyclerView == null) != (cVar2.f2323d == null)) {
                return recyclerView == null ? 1 : -1;
            }
            boolean z = cVar.f2320a;
            if (z != cVar2.f2320a) {
                return z ? -1 : 1;
            }
            int i2 = cVar2.f2321b - cVar.f2321b;
            if (i2 != 0) {
                return i2;
            }
            int i3 = cVar.f2322c - cVar2.f2322c;
            if (i3 != 0) {
                return i3;
            }
            return 0;
        }
    }

    /* JADX INFO: compiled from: GapWorker.java */
    @SuppressLint({"VisibleForTests"})
    static class b implements RecyclerView.o.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2316a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2317b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int[] f2318c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2319d;

        b() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.o.c
        public void a(int i2, int i3) {
            if (i2 < 0) {
                throw new IllegalArgumentException("Layout positions must be non-negative");
            }
            if (i3 < 0) {
                throw new IllegalArgumentException("Pixel distance must be non-negative");
            }
            int i4 = this.f2319d * 2;
            int[] iArr = this.f2318c;
            if (iArr == null) {
                int[] iArr2 = new int[4];
                this.f2318c = iArr2;
                Arrays.fill(iArr2, -1);
            } else if (i4 >= iArr.length) {
                int[] iArr3 = new int[i4 * 2];
                this.f2318c = iArr3;
                System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
            }
            int[] iArr4 = this.f2318c;
            iArr4[i4] = i2;
            iArr4[i4 + 1] = i3;
            this.f2319d++;
        }

        void b() {
            int[] iArr = this.f2318c;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
            this.f2319d = 0;
        }

        void c(RecyclerView recyclerView, boolean z) {
            this.f2319d = 0;
            int[] iArr = this.f2318c;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
            RecyclerView.o oVar = recyclerView.w;
            if (recyclerView.v == null || oVar == null || !oVar.u0()) {
                return;
            }
            if (z) {
                if (!recyclerView.n.p()) {
                    oVar.p(recyclerView.v.g(), this);
                }
            } else if (!recyclerView.n0()) {
                oVar.o(this.f2316a, this.f2317b, recyclerView.r0, this);
            }
            int i2 = this.f2319d;
            if (i2 > oVar.m) {
                oVar.m = i2;
                oVar.n = z;
                recyclerView.l.K();
            }
        }

        boolean d(int i2) {
            if (this.f2318c != null) {
                int i3 = this.f2319d * 2;
                for (int i4 = 0; i4 < i3; i4 += 2) {
                    if (this.f2318c[i4] == i2) {
                        return true;
                    }
                }
            }
            return false;
        }

        void e(int i2, int i3) {
            this.f2316a = i2;
            this.f2317b = i3;
        }
    }

    /* JADX INFO: compiled from: GapWorker.java */
    static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f2320a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2321b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2322c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public RecyclerView f2323d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2324e;

        c() {
        }

        public void a() {
            this.f2320a = false;
            this.f2321b = 0;
            this.f2322c = 0;
            this.f2323d = null;
            this.f2324e = 0;
        }
    }

    i() {
    }

    private void b() {
        c cVar;
        int size = this.f2312d.size();
        int i2 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            RecyclerView recyclerView = this.f2312d.get(i3);
            if (recyclerView.getWindowVisibility() == 0) {
                recyclerView.q0.c(recyclerView, false);
                i2 += recyclerView.q0.f2319d;
            }
        }
        this.f2315g.ensureCapacity(i2);
        int i4 = 0;
        for (int i5 = 0; i5 < size; i5++) {
            RecyclerView recyclerView2 = this.f2312d.get(i5);
            if (recyclerView2.getWindowVisibility() == 0) {
                b bVar = recyclerView2.q0;
                int iAbs = Math.abs(bVar.f2316a) + Math.abs(bVar.f2317b);
                for (int i6 = 0; i6 < bVar.f2319d * 2; i6 += 2) {
                    if (i4 >= this.f2315g.size()) {
                        cVar = new c();
                        this.f2315g.add(cVar);
                    } else {
                        cVar = this.f2315g.get(i4);
                    }
                    int[] iArr = bVar.f2318c;
                    int i7 = iArr[i6 + 1];
                    cVar.f2320a = i7 <= iAbs;
                    cVar.f2321b = iAbs;
                    cVar.f2322c = i7;
                    cVar.f2323d = recyclerView2;
                    cVar.f2324e = iArr[i6];
                    i4++;
                }
            }
        }
        Collections.sort(this.f2315g, f2311c);
    }

    private void c(c cVar, long j) {
        RecyclerView.d0 d0VarI = i(cVar.f2323d, cVar.f2324e, cVar.f2320a ? Long.MAX_VALUE : j);
        if (d0VarI == null || d0VarI.f2105c == null || !d0VarI.s() || d0VarI.t()) {
            return;
        }
        h(d0VarI.f2105c.get(), j);
    }

    private void d(long j) {
        for (int i2 = 0; i2 < this.f2315g.size(); i2++) {
            c cVar = this.f2315g.get(i2);
            if (cVar.f2323d == null) {
                return;
            }
            c(cVar, j);
            cVar.a();
        }
    }

    static boolean e(RecyclerView recyclerView, int i2) {
        int iJ = recyclerView.o.j();
        for (int i3 = 0; i3 < iJ; i3++) {
            RecyclerView.d0 d0VarG0 = RecyclerView.g0(recyclerView.o.i(i3));
            if (d0VarG0.f2106d == i2 && !d0VarG0.t()) {
                return true;
            }
        }
        return false;
    }

    private void h(RecyclerView recyclerView, long j) {
        if (recyclerView == null) {
            return;
        }
        if (recyclerView.N && recyclerView.o.j() != 0) {
            recyclerView.W0();
        }
        b bVar = recyclerView.q0;
        bVar.c(recyclerView, true);
        if (bVar.f2319d != 0) {
            try {
                b.g.h.e.a("RV Nested Prefetch");
                recyclerView.r0.f(recyclerView.v);
                for (int i2 = 0; i2 < bVar.f2319d * 2; i2 += 2) {
                    i(recyclerView, bVar.f2318c[i2], j);
                }
                b.g.h.e.b();
            } catch (Throwable th) {
                b.g.h.e.b();
                throw th;
            }
        }
    }

    private RecyclerView.d0 i(RecyclerView recyclerView, int i2, long j) {
        if (e(recyclerView, i2)) {
            return null;
        }
        RecyclerView.v vVar = recyclerView.l;
        try {
            recyclerView.I0();
            RecyclerView.d0 d0VarI = vVar.I(i2, false, j);
            if (d0VarI != null) {
                if (!d0VarI.s() || d0VarI.t()) {
                    vVar.a(d0VarI, false);
                } else {
                    vVar.B(d0VarI.f2104b);
                }
            }
            return d0VarI;
        } finally {
            recyclerView.K0(false);
        }
    }

    public void a(RecyclerView recyclerView) {
        this.f2312d.add(recyclerView);
    }

    void f(RecyclerView recyclerView, int i2, int i3) {
        if (recyclerView.isAttachedToWindow() && this.f2313e == 0) {
            this.f2313e = recyclerView.getNanoTime();
            recyclerView.post(this);
        }
        recyclerView.q0.e(i2, i3);
    }

    void g(long j) {
        b();
        d(j);
    }

    public void j(RecyclerView recyclerView) {
        this.f2312d.remove(recyclerView);
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            b.g.h.e.a("RV Prefetch");
            if (!this.f2312d.isEmpty()) {
                int size = this.f2312d.size();
                long jMax = 0;
                for (int i2 = 0; i2 < size; i2++) {
                    RecyclerView recyclerView = this.f2312d.get(i2);
                    if (recyclerView.getWindowVisibility() == 0) {
                        jMax = Math.max(recyclerView.getDrawingTime(), jMax);
                    }
                }
                if (jMax != 0) {
                    g(TimeUnit.MILLISECONDS.toNanos(jMax) + this.f2314f);
                }
            }
        } finally {
            this.f2313e = 0L;
            b.g.h.e.b();
        }
    }
}
