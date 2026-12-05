package e.p;

import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: Maps.kt */
/* JADX INFO: loaded from: classes.dex */
public class b0 extends a0 {
    public static <K, V> Map<K, V> g() {
        u uVar = u.f7263b;
        e.t.d.i.d(uVar, "null cannot be cast to non-null type kotlin.collections.Map<K of kotlin.collections.MapsKt__MapsKt.emptyMap, V of kotlin.collections.MapsKt__MapsKt.emptyMap>");
        return uVar;
    }

    public static <K, V> V h(Map<K, ? extends V> map, K k) {
        e.t.d.i.f(map, "<this>");
        return (V) z.a(map, k);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <K, V> Map<K, V> i(Map<K, ? extends V> map) {
        e.t.d.i.f(map, "<this>");
        int size = map.size();
        if (size != 0) {
            return size != 1 ? map : a0.e(map);
        }
        return g();
    }

    public static final <K, V> void j(Map<? super K, ? super V> map, Iterable<? extends e.i<? extends K, ? extends V>> iterable) {
        e.t.d.i.f(map, "<this>");
        e.t.d.i.f(iterable, "pairs");
        for (e.i<? extends K, ? extends V> iVar : iterable) {
            map.put(iVar.a(), iVar.c());
        }
    }

    public static final <K, V> void k(Map<? super K, ? super V> map, e.x.b<? extends e.i<? extends K, ? extends V>> bVar) {
        e.t.d.i.f(map, "<this>");
        e.t.d.i.f(bVar, "pairs");
        for (e.i<? extends K, ? extends V> iVar : bVar) {
            map.put(iVar.a(), iVar.c());
        }
    }

    public static <K, V> Map<K, V> l(Iterable<? extends e.i<? extends K, ? extends V>> iterable) {
        e.t.d.i.f(iterable, "<this>");
        if (!(iterable instanceof Collection)) {
            return i(y.m(iterable, new LinkedHashMap()));
        }
        Collection collection = (Collection) iterable;
        int size = collection.size();
        if (size == 0) {
            return g();
        }
        if (size != 1) {
            return y.m(iterable, new LinkedHashMap(a0.c(collection.size())));
        }
        return a0.d(iterable instanceof List ? (e.i<? extends K, ? extends V>) ((List) iterable).get(0) : iterable.iterator().next());
    }

    public static <K, V, M extends Map<? super K, ? super V>> M m(Iterable<? extends e.i<? extends K, ? extends V>> iterable, M m) {
        e.t.d.i.f(iterable, "<this>");
        e.t.d.i.f(m, "destination");
        j(m, iterable);
        return m;
    }

    public static <K, V> Map<K, V> n(Map<? extends K, ? extends V> map) {
        e.t.d.i.f(map, "<this>");
        int size = map.size();
        if (size != 0) {
            return size != 1 ? q(map) : a0.e(map);
        }
        return g();
    }

    public static <K, V> Map<K, V> o(e.x.b<? extends e.i<? extends K, ? extends V>> bVar) {
        e.t.d.i.f(bVar, "<this>");
        return i(p(bVar, new LinkedHashMap()));
    }

    public static final <K, V, M extends Map<? super K, ? super V>> M p(e.x.b<? extends e.i<? extends K, ? extends V>> bVar, M m) {
        e.t.d.i.f(bVar, "<this>");
        e.t.d.i.f(m, "destination");
        k(m, bVar);
        return m;
    }

    public static <K, V> Map<K, V> q(Map<? extends K, ? extends V> map) {
        e.t.d.i.f(map, "<this>");
        return new LinkedHashMap(map);
    }
}
