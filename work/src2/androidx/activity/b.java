package androidx.activity;

import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: OnBackPressedCallback.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    private boolean f112a;
    private CopyOnWriteArrayList<a> f113b = new CopyOnWriteArrayList<>();

    public b(boolean z) {
        this.f112a = z;
    }

    void a(a aVar) {
        this.f113b.add(aVar);
    }

    public abstract void b();

    public final boolean c() {
        return this.f112a;
    }

    public final void d() {
        Iterator<a> it = this.f113b.iterator();
        while (it.hasNext()) {
            it.next().cancel();
        }
    }

    void e(a aVar) {
        this.f113b.remove(aVar);
    }

    public final void f(boolean z) {
        this.f112a = z;
    }
}
