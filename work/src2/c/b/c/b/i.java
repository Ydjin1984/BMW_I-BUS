package c.b.c.b;

import java.util.Collection;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: AbstractSetMultimap.java */
/* JADX INFO: loaded from: classes.dex */
abstract class i<K, V> extends f<K, V> implements r {
    protected i(Map<K, Collection<V>> map) {
        super(map);
    }

    @Override // c.b.c.b.h, c.b.c.b.r
    public Map<K, Collection<V>> a() {
        return super.a();
    }

    @Override // c.b.c.b.h
    public boolean equals(Object obj) {
        return super.equals(obj);
    }

    @Override // c.b.c.b.f
    Collection<V> r(K k, Collection<V> collection) {
        return new f.d(k, (Set) collection);
    }
}
