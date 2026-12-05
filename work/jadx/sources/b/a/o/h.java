package b.a.o;

import android.view.View;
import android.view.animation.Interpolator;
import b.g.l.f0;
import b.g.l.g0;
import b.g.l.h0;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: ViewPropertyAnimatorCompatSet.java */
/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Interpolator f2595c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    g0 f2596d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f2597e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f2594b = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final h0 f2598f = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final ArrayList<f0> f2593a = new ArrayList<>();

    /* JADX INFO: compiled from: ViewPropertyAnimatorCompatSet.java */
    class a extends h0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f2599a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f2600b = 0;

        a() {
        }

        @Override // b.g.l.g0
        public void a(View view) {
            int i2 = this.f2600b + 1;
            this.f2600b = i2;
            if (i2 == h.this.f2593a.size()) {
                g0 g0Var = h.this.f2596d;
                if (g0Var != null) {
                    g0Var.a(null);
                }
                d();
            }
        }

        @Override // b.g.l.h0, b.g.l.g0
        public void b(View view) {
            if (this.f2599a) {
                return;
            }
            this.f2599a = true;
            g0 g0Var = h.this.f2596d;
            if (g0Var != null) {
                g0Var.b(null);
            }
        }

        void d() {
            this.f2600b = 0;
            this.f2599a = false;
            h.this.b();
        }
    }

    public void a() {
        if (this.f2597e) {
            Iterator<f0> it = this.f2593a.iterator();
            while (it.hasNext()) {
                it.next().b();
            }
            this.f2597e = false;
        }
    }

    void b() {
        this.f2597e = false;
    }

    public h c(f0 f0Var) {
        if (!this.f2597e) {
            this.f2593a.add(f0Var);
        }
        return this;
    }

    public h d(f0 f0Var, f0 f0Var2) {
        this.f2593a.add(f0Var);
        f0Var2.i(f0Var.c());
        this.f2593a.add(f0Var2);
        return this;
    }

    public h e(long j) {
        if (!this.f2597e) {
            this.f2594b = j;
        }
        return this;
    }

    public h f(Interpolator interpolator) {
        if (!this.f2597e) {
            this.f2595c = interpolator;
        }
        return this;
    }

    public h g(g0 g0Var) {
        if (!this.f2597e) {
            this.f2596d = g0Var;
        }
        return this;
    }

    public void h() {
        if (this.f2597e) {
            return;
        }
        for (f0 f0Var : this.f2593a) {
            long j = this.f2594b;
            if (j >= 0) {
                f0Var.e(j);
            }
            Interpolator interpolator = this.f2595c;
            if (interpolator != null) {
                f0Var.f(interpolator);
            }
            if (this.f2596d != null) {
                f0Var.g(this.f2598f);
            }
            f0Var.k();
        }
        this.f2597e = true;
    }
}
