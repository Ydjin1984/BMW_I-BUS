package e.u;

import e.t.d.i;
import e.w.f;

/* JADX INFO: compiled from: ObservableProperty.kt */
/* JADX INFO: loaded from: classes.dex */
public abstract class b<V> implements c<Object, V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private V f7298a;

    public b(V v) {
        this.f7298a = v;
    }

    @Override // e.u.c
    public void a(Object obj, f<?> fVar, V v) {
        i.f(fVar, "property");
        V v2 = this.f7298a;
        if (d(fVar, v2, v)) {
            this.f7298a = v;
            c(fVar, v2, v);
        }
    }

    @Override // e.u.c
    public V b(Object obj, f<?> fVar) {
        i.f(fVar, "property");
        return this.f7298a;
    }

    protected abstract void c(f<?> fVar, V v, V v2);

    protected boolean d(f<?> fVar, V v, V v2) {
        i.f(fVar, "property");
        return true;
    }
}
