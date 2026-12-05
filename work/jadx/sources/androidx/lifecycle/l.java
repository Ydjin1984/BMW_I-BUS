package androidx.lifecycle;

import android.annotation.SuppressLint;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: LifecycleRegistry.java */
/* JADX INFO: loaded from: classes.dex */
public class l extends g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private b.b.a.b.a<j, a> f1752b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private g.c f1753c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final WeakReference<k> f1754d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f1755e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f1756f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f1757g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ArrayList<g.c> f1758h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final boolean f1759i;

    /* JADX INFO: compiled from: LifecycleRegistry.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        g.c f1760a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        i f1761b;

        a(j jVar, g.c cVar) {
            this.f1761b = n.f(jVar);
            this.f1760a = cVar;
        }

        void a(k kVar, g.b bVar) {
            g.c cVarC = bVar.c();
            this.f1760a = l.k(this.f1760a, cVarC);
            this.f1761b.d(kVar, bVar);
            this.f1760a = cVarC;
        }
    }

    public l(k kVar) {
        this(kVar, true);
    }

    private void d(k kVar) {
        Iterator<Map.Entry<j, a>> itA = this.f1752b.a();
        while (itA.hasNext() && !this.f1757g) {
            Map.Entry<j, a> next = itA.next();
            a value = next.getValue();
            while (value.f1760a.compareTo(this.f1753c) > 0 && !this.f1757g && this.f1752b.contains(next.getKey())) {
                g.b bVarA = g.b.a(value.f1760a);
                if (bVarA == null) {
                    throw new IllegalStateException("no event down from " + value.f1760a);
                }
                n(bVarA.c());
                value.a(kVar, bVarA);
                m();
            }
        }
    }

    private g.c e(j jVar) {
        Map.Entry<j, a> entryJ = this.f1752b.j(jVar);
        g.c cVar = null;
        g.c cVar2 = entryJ != null ? entryJ.getValue().f1760a : null;
        if (!this.f1758h.isEmpty()) {
            ArrayList<g.c> arrayList = this.f1758h;
            cVar = arrayList.get(arrayList.size() - 1);
        }
        return k(k(this.f1753c, cVar2), cVar);
    }

    @SuppressLint({"RestrictedApi"})
    private void f(String str) {
        if (!this.f1759i || b.b.a.a.a.d().b()) {
            return;
        }
        throw new IllegalStateException("Method " + str + " must be called on the main thread");
    }

    private void g(k kVar) {
        b.b.a.b.b<j, a>.d dVarE = this.f1752b.e();
        while (dVarE.hasNext() && !this.f1757g) {
            Map.Entry next = dVarE.next();
            a aVar = (a) next.getValue();
            while (aVar.f1760a.compareTo(this.f1753c) < 0 && !this.f1757g && this.f1752b.contains((j) next.getKey())) {
                n(aVar.f1760a);
                g.b bVarD = g.b.d(aVar.f1760a);
                if (bVarD == null) {
                    throw new IllegalStateException("no event up from " + aVar.f1760a);
                }
                aVar.a(kVar, bVarD);
                m();
            }
        }
    }

    private boolean i() {
        if (this.f1752b.size() == 0) {
            return true;
        }
        g.c cVar = this.f1752b.b().getValue().f1760a;
        g.c cVar2 = this.f1752b.f().getValue().f1760a;
        return cVar == cVar2 && this.f1753c == cVar2;
    }

    static g.c k(g.c cVar, g.c cVar2) {
        return (cVar2 == null || cVar2.compareTo(cVar) >= 0) ? cVar : cVar2;
    }

    private void l(g.c cVar) {
        if (this.f1753c == cVar) {
            return;
        }
        this.f1753c = cVar;
        if (this.f1756f || this.f1755e != 0) {
            this.f1757g = true;
            return;
        }
        this.f1756f = true;
        p();
        this.f1756f = false;
    }

    private void m() {
        ArrayList<g.c> arrayList = this.f1758h;
        arrayList.remove(arrayList.size() - 1);
    }

    private void n(g.c cVar) {
        this.f1758h.add(cVar);
    }

    private void p() {
        k kVar = this.f1754d.get();
        if (kVar == null) {
            throw new IllegalStateException("LifecycleOwner of this LifecycleRegistry is alreadygarbage collected. It is too late to change lifecycle state.");
        }
        while (!i()) {
            this.f1757g = false;
            if (this.f1753c.compareTo(this.f1752b.b().getValue().f1760a) < 0) {
                d(kVar);
            }
            Map.Entry<j, a> entryF = this.f1752b.f();
            if (!this.f1757g && entryF != null && this.f1753c.compareTo(entryF.getValue().f1760a) > 0) {
                g(kVar);
            }
        }
        this.f1757g = false;
    }

    @Override // androidx.lifecycle.g
    public void a(j jVar) {
        k kVar;
        f("addObserver");
        g.c cVar = this.f1753c;
        g.c cVar2 = g.c.DESTROYED;
        if (cVar != cVar2) {
            cVar2 = g.c.INITIALIZED;
        }
        a aVar = new a(jVar, cVar2);
        if (this.f1752b.h(jVar, aVar) == null && (kVar = this.f1754d.get()) != null) {
            boolean z = this.f1755e != 0 || this.f1756f;
            g.c cVarE = e(jVar);
            this.f1755e++;
            while (aVar.f1760a.compareTo(cVarE) < 0 && this.f1752b.contains(jVar)) {
                n(aVar.f1760a);
                g.b bVarD = g.b.d(aVar.f1760a);
                if (bVarD == null) {
                    throw new IllegalStateException("no event up from " + aVar.f1760a);
                }
                aVar.a(kVar, bVarD);
                m();
                cVarE = e(jVar);
            }
            if (!z) {
                p();
            }
            this.f1755e--;
        }
    }

    @Override // androidx.lifecycle.g
    public g.c b() {
        return this.f1753c;
    }

    @Override // androidx.lifecycle.g
    public void c(j jVar) {
        f("removeObserver");
        this.f1752b.i(jVar);
    }

    public void h(g.b bVar) {
        f("handleLifecycleEvent");
        l(bVar.c());
    }

    @Deprecated
    public void j(g.c cVar) {
        f("markState");
        o(cVar);
    }

    public void o(g.c cVar) {
        f("setCurrentState");
        l(cVar);
    }

    private l(k kVar, boolean z) {
        this.f1752b = new b.b.a.b.a<>();
        this.f1755e = 0;
        this.f1756f = false;
        this.f1757g = false;
        this.f1758h = new ArrayList<>();
        this.f1754d = new WeakReference<>(kVar);
        this.f1753c = g.c.INITIALIZED;
        this.f1759i = z;
    }
}
