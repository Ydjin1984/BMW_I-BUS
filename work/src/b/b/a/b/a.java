package b.b.a.b;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: FastSafeIterableMap.java */
/* JADX INFO: loaded from: classes.dex */
public class a<K, V> extends b<K, V> {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private HashMap<K, b.c<K, V>> f2613f = new HashMap<>();

    public boolean contains(K k) {
        return this.f2613f.containsKey(k);
    }

    @Override // b.b.a.b.b
    protected b.c<K, V> d(K k) {
        return this.f2613f.get(k);
    }

    @Override // b.b.a.b.b
    public V h(K k, V v) {
        b.c<K, V> cVarD = d(k);
        if (cVarD != null) {
            return cVarD.f2619c;
        }
        this.f2613f.put(k, g(k, v));
        return null;
    }

    @Override // b.b.a.b.b
    public V i(K k) {
        V v = (V) super.i(k);
        this.f2613f.remove(k);
        return v;
    }

    public Map.Entry<K, V> j(K k) {
        if (contains(k)) {
            return this.f2613f.get(k).f2621e;
        }
        return null;
    }
}
