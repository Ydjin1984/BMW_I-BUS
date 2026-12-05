package androidx.recyclerview.widget;

import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: ChildHelper.java */
/* JADX INFO: loaded from: classes.dex */
class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final b f2226a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final a f2227b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final List<View> f2228c = new ArrayList();

    /* JADX INFO: compiled from: ChildHelper.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        long f2229a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        a f2230b;

        a() {
        }

        private void c() {
            if (this.f2230b == null) {
                this.f2230b = new a();
            }
        }

        void a(int i2) {
            if (i2 < 64) {
                this.f2229a &= (1 << i2) ^ (-1);
                return;
            }
            a aVar = this.f2230b;
            if (aVar != null) {
                aVar.a(i2 - 64);
            }
        }

        int b(int i2) {
            a aVar = this.f2230b;
            if (aVar == null) {
                return i2 >= 64 ? Long.bitCount(this.f2229a) : Long.bitCount(this.f2229a & ((1 << i2) - 1));
            }
            return i2 < 64 ? Long.bitCount(this.f2229a & ((1 << i2) - 1)) : aVar.b(i2 - 64) + Long.bitCount(this.f2229a);
        }

        boolean d(int i2) {
            if (i2 < 64) {
                return (this.f2229a & (1 << i2)) != 0;
            }
            c();
            return this.f2230b.d(i2 - 64);
        }

        void e(int i2, boolean z) {
            if (i2 >= 64) {
                c();
                this.f2230b.e(i2 - 64, z);
                return;
            }
            long j = this.f2229a;
            boolean z2 = (Long.MIN_VALUE & j) != 0;
            long j2 = (1 << i2) - 1;
            this.f2229a = ((j & (j2 ^ (-1))) << 1) | (j & j2);
            if (z) {
                h(i2);
            } else {
                a(i2);
            }
            if (z2 || this.f2230b != null) {
                c();
                this.f2230b.e(0, z2);
            }
        }

        boolean f(int i2) {
            if (i2 >= 64) {
                c();
                return this.f2230b.f(i2 - 64);
            }
            long j = 1 << i2;
            long j2 = this.f2229a;
            boolean z = (j2 & j) != 0;
            long j3 = j2 & (j ^ (-1));
            this.f2229a = j3;
            long j4 = j - 1;
            this.f2229a = (j3 & j4) | Long.rotateRight((j4 ^ (-1)) & j3, 1);
            a aVar = this.f2230b;
            if (aVar != null) {
                if (aVar.d(0)) {
                    h(63);
                }
                this.f2230b.f(0);
            }
            return z;
        }

        void g() {
            this.f2229a = 0L;
            a aVar = this.f2230b;
            if (aVar != null) {
                aVar.g();
            }
        }

        void h(int i2) {
            if (i2 < 64) {
                this.f2229a |= 1 << i2;
            } else {
                c();
                this.f2230b.h(i2 - 64);
            }
        }

        public String toString() {
            if (this.f2230b == null) {
                return Long.toBinaryString(this.f2229a);
            }
            return this.f2230b.toString() + "xx" + Long.toBinaryString(this.f2229a);
        }
    }

    /* JADX INFO: compiled from: ChildHelper.java */
    interface b {
        View a(int i2);

        void b(View view);

        void c(int i2);

        void d();

        RecyclerView.d0 e(View view);

        void f(int i2);

        void g(View view);

        void h(View view, int i2, ViewGroup.LayoutParams layoutParams);

        void i(View view, int i2);

        int j(View view);

        int k();
    }

    d(b bVar) {
        this.f2226a = bVar;
    }

    private int h(int i2) {
        if (i2 < 0) {
            return -1;
        }
        int iK = this.f2226a.k();
        int i3 = i2;
        while (i3 < iK) {
            int iB = i2 - (i3 - this.f2227b.b(i3));
            if (iB == 0) {
                while (this.f2227b.d(i3)) {
                    i3++;
                }
                return i3;
            }
            i3 += iB;
        }
        return -1;
    }

    private void l(View view) {
        this.f2228c.add(view);
        this.f2226a.b(view);
    }

    private boolean t(View view) {
        if (!this.f2228c.remove(view)) {
            return false;
        }
        this.f2226a.g(view);
        return true;
    }

    void a(View view, int i2, boolean z) {
        int iK = i2 < 0 ? this.f2226a.k() : h(i2);
        this.f2227b.e(iK, z);
        if (z) {
            l(view);
        }
        this.f2226a.i(view, iK);
    }

    void b(View view, boolean z) {
        a(view, -1, z);
    }

    void c(View view, int i2, ViewGroup.LayoutParams layoutParams, boolean z) {
        int iK = i2 < 0 ? this.f2226a.k() : h(i2);
        this.f2227b.e(iK, z);
        if (z) {
            l(view);
        }
        this.f2226a.h(view, iK, layoutParams);
    }

    void d(int i2) {
        int iH = h(i2);
        this.f2227b.f(iH);
        this.f2226a.f(iH);
    }

    View e(int i2) {
        int size = this.f2228c.size();
        for (int i3 = 0; i3 < size; i3++) {
            View view = this.f2228c.get(i3);
            RecyclerView.d0 d0VarE = this.f2226a.e(view);
            if (d0VarE.m() == i2 && !d0VarE.t() && !d0VarE.v()) {
                return view;
            }
        }
        return null;
    }

    View f(int i2) {
        return this.f2226a.a(h(i2));
    }

    int g() {
        return this.f2226a.k() - this.f2228c.size();
    }

    View i(int i2) {
        return this.f2226a.a(i2);
    }

    int j() {
        return this.f2226a.k();
    }

    void k(View view) {
        int iJ = this.f2226a.j(view);
        if (iJ >= 0) {
            this.f2227b.h(iJ);
            l(view);
        } else {
            throw new IllegalArgumentException("view is not a child, cannot hide " + view);
        }
    }

    int m(View view) {
        int iJ = this.f2226a.j(view);
        if (iJ == -1 || this.f2227b.d(iJ)) {
            return -1;
        }
        return iJ - this.f2227b.b(iJ);
    }

    boolean n(View view) {
        return this.f2228c.contains(view);
    }

    void o() {
        this.f2227b.g();
        for (int size = this.f2228c.size() - 1; size >= 0; size--) {
            this.f2226a.g(this.f2228c.get(size));
            this.f2228c.remove(size);
        }
        this.f2226a.d();
    }

    void p(View view) {
        int iJ = this.f2226a.j(view);
        if (iJ < 0) {
            return;
        }
        if (this.f2227b.f(iJ)) {
            t(view);
        }
        this.f2226a.c(iJ);
    }

    void q(int i2) {
        int iH = h(i2);
        View viewA = this.f2226a.a(iH);
        if (viewA == null) {
            return;
        }
        if (this.f2227b.f(iH)) {
            t(viewA);
        }
        this.f2226a.c(iH);
    }

    boolean r(View view) {
        int iJ = this.f2226a.j(view);
        if (iJ == -1) {
            t(view);
            return true;
        }
        if (!this.f2227b.d(iJ)) {
            return false;
        }
        this.f2227b.f(iJ);
        t(view);
        this.f2226a.c(iJ);
        return true;
    }

    void s(View view) {
        int iJ = this.f2226a.j(view);
        if (iJ < 0) {
            throw new IllegalArgumentException("view is not a child, cannot hide " + view);
        }
        if (this.f2227b.d(iJ)) {
            this.f2227b.a(iJ);
            t(view);
        } else {
            throw new RuntimeException("trying to unhide a view that was not hidden" + view);
        }
    }

    public String toString() {
        return this.f2227b.toString() + ", hidden list:" + this.f2228c.size();
    }
}
