package e.p;

import java.util.Map;
import java.util.NoSuchElementException;

/* JADX INFO: compiled from: MapWithDefault.kt */
/* JADX INFO: loaded from: classes.dex */
class z {
    public static final <K, V> V a(Map<K, ? extends V> map, K k) {
        e.t.d.i.f(map, "<this>");
        if (map instanceof x) {
            return (V) ((x) map).f(k);
        }
        V v = map.get(k);
        if (v != null || map.containsKey(k)) {
            return v;
        }
        throw new NoSuchElementException("Key " + k + " is missing in the map.");
    }

    public static <K, V> Map<K, V> b(Map<K, V> map, e.t.c.l<? super K, ? extends V> lVar) {
        e.t.d.i.f(map, "<this>");
        e.t.d.i.f(lVar, "defaultValue");
        return map instanceof e0 ? b(((e0) map).c(), lVar) : new f0(map, lVar);
    }
}
