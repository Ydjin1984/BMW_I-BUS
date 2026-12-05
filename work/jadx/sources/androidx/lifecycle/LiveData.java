package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public abstract class LiveData<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final Object f1710a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final Object f1711b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b.b.a.b.b<q<? super T>, LiveData<T>.c> f1712c = new b.b.a.b.b<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f1713d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f1714e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private volatile Object f1715f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    volatile Object f1716g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f1717h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f1718i;
    private boolean j;
    private final Runnable k;

    class LifecycleBoundObserver extends LiveData<T>.c implements i {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final k f1719e;

        LifecycleBoundObserver(k kVar, q<? super T> qVar) {
            super(qVar);
            this.f1719e = kVar;
        }

        @Override // androidx.lifecycle.i
        public void d(k kVar, g.b bVar) {
            g.c cVarB = this.f1719e.a().b();
            if (cVarB == g.c.DESTROYED) {
                LiveData.this.m(this.f1723a);
                return;
            }
            g.c cVar = null;
            while (cVar != cVarB) {
                h(k());
                cVar = cVarB;
                cVarB = this.f1719e.a().b();
            }
        }

        @Override // androidx.lifecycle.LiveData.c
        void i() {
            this.f1719e.a().c(this);
        }

        @Override // androidx.lifecycle.LiveData.c
        boolean j(k kVar) {
            return this.f1719e == kVar;
        }

        @Override // androidx.lifecycle.LiveData.c
        boolean k() {
            return this.f1719e.a().b().a(g.c.STARTED);
        }
    }

    class a implements Runnable {
        a() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public void run() {
            Object obj;
            synchronized (LiveData.this.f1711b) {
                obj = LiveData.this.f1716g;
                LiveData.this.f1716g = LiveData.f1710a;
            }
            LiveData.this.n(obj);
        }
    }

    private class b extends LiveData<T>.c {
        b(q<? super T> qVar) {
            super(qVar);
        }

        @Override // androidx.lifecycle.LiveData.c
        boolean k() {
            return true;
        }
    }

    private abstract class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final q<? super T> f1723a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f1724b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f1725c = -1;

        c(q<? super T> qVar) {
            this.f1723a = qVar;
        }

        void h(boolean z) {
            if (z == this.f1724b) {
                return;
            }
            this.f1724b = z;
            LiveData.this.c(z ? 1 : -1);
            if (this.f1724b) {
                LiveData.this.e(this);
            }
        }

        void i() {
        }

        boolean j(k kVar) {
            return false;
        }

        abstract boolean k();
    }

    public LiveData() {
        Object obj = f1710a;
        this.f1716g = obj;
        this.k = new a();
        this.f1715f = obj;
        this.f1717h = -1;
    }

    static void b(String str) {
        if (b.b.a.a.a.d().b()) {
            return;
        }
        throw new IllegalStateException("Cannot invoke " + str + " on a background thread");
    }

    private void d(LiveData<T>.c cVar) {
        if (cVar.f1724b) {
            if (!cVar.k()) {
                cVar.h(false);
                return;
            }
            int i2 = cVar.f1725c;
            int i3 = this.f1717h;
            if (i2 >= i3) {
                return;
            }
            cVar.f1725c = i3;
            cVar.f1723a.a((Object) this.f1715f);
        }
    }

    void c(int i2) {
        int i3 = this.f1713d;
        this.f1713d = i2 + i3;
        if (this.f1714e) {
            return;
        }
        this.f1714e = true;
        while (true) {
            try {
                int i4 = this.f1713d;
                if (i3 == i4) {
                    this.f1714e = false;
                    return;
                }
                boolean z = i3 == 0 && i4 > 0;
                boolean z2 = i3 > 0 && i4 == 0;
                if (z) {
                    j();
                } else if (z2) {
                    k();
                }
                i3 = i4;
            } catch (Throwable th) {
                this.f1714e = false;
                throw th;
            }
        }
    }

    void e(LiveData<T>.c cVar) {
        if (this.f1718i) {
            this.j = true;
            return;
        }
        this.f1718i = true;
        do {
            this.j = false;
            if (cVar != null) {
                d(cVar);
                cVar = null;
            } else {
                b.b.a.b.b<q<? super T>, LiveData<T>.c>.d dVarE = this.f1712c.e();
                while (dVarE.hasNext()) {
                    d((c) dVarE.next().getValue());
                    if (this.j) {
                        break;
                    }
                }
            }
        } while (this.j);
        this.f1718i = false;
    }

    public T f() {
        T t = (T) this.f1715f;
        if (t != f1710a) {
            return t;
        }
        return null;
    }

    public boolean g() {
        return this.f1713d > 0;
    }

    public void h(k kVar, q<? super T> qVar) {
        b("observe");
        if (kVar.a().b() == g.c.DESTROYED) {
            return;
        }
        LifecycleBoundObserver lifecycleBoundObserver = new LifecycleBoundObserver(kVar, qVar);
        LiveData<T>.c cVarH = this.f1712c.h(qVar, lifecycleBoundObserver);
        if (cVarH != null && !cVarH.j(kVar)) {
            throw new IllegalArgumentException("Cannot add the same observer with different lifecycles");
        }
        if (cVarH != null) {
            return;
        }
        kVar.a().a(lifecycleBoundObserver);
    }

    public void i(q<? super T> qVar) {
        b("observeForever");
        b bVar = new b(qVar);
        LiveData<T>.c cVarH = this.f1712c.h(qVar, bVar);
        if (cVarH instanceof LifecycleBoundObserver) {
            throw new IllegalArgumentException("Cannot add the same observer with different lifecycles");
        }
        if (cVarH != null) {
            return;
        }
        bVar.h(true);
    }

    protected void j() {
    }

    protected void k() {
    }

    protected void l(T t) {
        boolean z;
        synchronized (this.f1711b) {
            z = this.f1716g == f1710a;
            this.f1716g = t;
        }
        if (z) {
            b.b.a.a.a.d().c(this.k);
        }
    }

    public void m(q<? super T> qVar) {
        b("removeObserver");
        LiveData<T>.c cVarI = this.f1712c.i(qVar);
        if (cVarI == null) {
            return;
        }
        cVarI.i();
        cVarI.h(false);
    }

    protected void n(T t) {
        b("setValue");
        this.f1717h++;
        this.f1715f = t;
        e(null);
    }
}
