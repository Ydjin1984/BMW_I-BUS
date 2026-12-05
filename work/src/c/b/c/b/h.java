package c.b.c.b;

import java.util.Collection;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: AbstractMultimap.java */
/* JADX INFO: loaded from: classes.dex */
abstract class h<K, V> implements r<K, V> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private transient Set<K> f4215b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private transient Map<K, Collection<V>> f4216c;

    h() {
    }

    @Override // c.b.c.b.r
    public Map<K, Collection<V>> a() {
        Map<K, Collection<V>> map = this.f4216c;
        if (map != null) {
            return map;
        }
        Map<K, Collection<V>> mapC = c();
        this.f4216c = mapC;
        return mapC;
    }

    abstract Map<K, Collection<V>> c();

    abstract Set<K> d();

    public boolean equals(Object obj) {
        return s.a(this, obj);
    }

    public Set<K> f() {
        Set<K> set = this.f4215b;
        if (set != null) {
            return set;
        }
        Set<K> setD = d();
        this.f4215b = setD;
        return setD;
    }

    public int hashCode() {
        return a().hashCode();
    }

    public String toString() {
        return a().toString();
    }
}
