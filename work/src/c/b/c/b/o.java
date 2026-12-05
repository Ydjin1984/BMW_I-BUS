package c.b.c.b;

import java.io.Serializable;

/* JADX INFO: compiled from: ImmutableEntry.java */
/* JADX INFO: loaded from: classes.dex */
class o<K, V> extends g<K, V> implements Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final K f4220b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final V f4221c;

    o(K k, V v) {
        this.f4220b = k;
        this.f4221c = v;
    }

    @Override // c.b.c.b.g, java.util.Map.Entry
    public final K getKey() {
        return this.f4220b;
    }

    @Override // c.b.c.b.g, java.util.Map.Entry
    public final V getValue() {
        return this.f4221c;
    }

    @Override // java.util.Map.Entry
    public final V setValue(V v) {
        throw new UnsupportedOperationException();
    }
}
