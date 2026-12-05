package b.b.a.b;

import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: compiled from: SafeIterableMap.java */
/* JADX INFO: loaded from: classes.dex */
public class b<K, V> implements Iterable<Map.Entry<K, V>> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    c<K, V> f2614b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private c<K, V> f2615c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private WeakHashMap<f<K, V>, Boolean> f2616d = new WeakHashMap<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f2617e = 0;

    /* JADX INFO: compiled from: SafeIterableMap.java */
    static class a<K, V> extends e<K, V> {
        a(c<K, V> cVar, c<K, V> cVar2) {
            super(cVar, cVar2);
        }

        @Override // b.b.a.b.b.e
        c<K, V> b(c<K, V> cVar) {
            return cVar.f2621e;
        }

        @Override // b.b.a.b.b.e
        c<K, V> c(c<K, V> cVar) {
            return cVar.f2620d;
        }
    }

    /* JADX INFO: renamed from: b.b.a.b.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: SafeIterableMap.java */
    private static class C0045b<K, V> extends e<K, V> {
        C0045b(c<K, V> cVar, c<K, V> cVar2) {
            super(cVar, cVar2);
        }

        @Override // b.b.a.b.b.e
        c<K, V> b(c<K, V> cVar) {
            return cVar.f2620d;
        }

        @Override // b.b.a.b.b.e
        c<K, V> c(c<K, V> cVar) {
            return cVar.f2621e;
        }
    }

    /* JADX INFO: compiled from: SafeIterableMap.java */
    static class c<K, V> implements Map.Entry<K, V> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final K f2618b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final V f2619c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        c<K, V> f2620d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        c<K, V> f2621e;

        c(K k, V v) {
            this.f2618b = k;
            this.f2619c = v;
        }

        @Override // java.util.Map.Entry
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof c)) {
                return false;
            }
            c cVar = (c) obj;
            return this.f2618b.equals(cVar.f2618b) && this.f2619c.equals(cVar.f2619c);
        }

        @Override // java.util.Map.Entry
        public K getKey() {
            return this.f2618b;
        }

        @Override // java.util.Map.Entry
        public V getValue() {
            return this.f2619c;
        }

        @Override // java.util.Map.Entry
        public int hashCode() {
            return this.f2618b.hashCode() ^ this.f2619c.hashCode();
        }

        @Override // java.util.Map.Entry
        public V setValue(V v) {
            throw new UnsupportedOperationException("An entry modification is not supported");
        }

        public String toString() {
            return this.f2618b + "=" + this.f2619c;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: SafeIterableMap.java */
    public class d implements Iterator<Map.Entry<K, V>>, f<K, V> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private c<K, V> f2622b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f2623c = true;

        d() {
        }

        @Override // b.b.a.b.b.f
        public void a(c<K, V> cVar) {
            c<K, V> cVar2 = this.f2622b;
            if (cVar == cVar2) {
                c<K, V> cVar3 = cVar2.f2621e;
                this.f2622b = cVar3;
                this.f2623c = cVar3 == null;
            }
        }

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public Map.Entry<K, V> next() {
            if (this.f2623c) {
                this.f2623c = false;
                this.f2622b = b.this.f2614b;
            } else {
                c<K, V> cVar = this.f2622b;
                this.f2622b = cVar != null ? cVar.f2620d : null;
            }
            return this.f2622b;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.f2623c) {
                return b.this.f2614b != null;
            }
            c<K, V> cVar = this.f2622b;
            return (cVar == null || cVar.f2620d == null) ? false : true;
        }
    }

    /* JADX INFO: compiled from: SafeIterableMap.java */
    private static abstract class e<K, V> implements Iterator<Map.Entry<K, V>>, f<K, V> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        c<K, V> f2625b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        c<K, V> f2626c;

        e(c<K, V> cVar, c<K, V> cVar2) {
            this.f2625b = cVar2;
            this.f2626c = cVar;
        }

        private c<K, V> e() {
            c<K, V> cVar = this.f2626c;
            c<K, V> cVar2 = this.f2625b;
            if (cVar == cVar2 || cVar2 == null) {
                return null;
            }
            return c(cVar);
        }

        @Override // b.b.a.b.b.f
        public void a(c<K, V> cVar) {
            if (this.f2625b == cVar && cVar == this.f2626c) {
                this.f2626c = null;
                this.f2625b = null;
            }
            c<K, V> cVar2 = this.f2625b;
            if (cVar2 == cVar) {
                this.f2625b = b(cVar2);
            }
            if (this.f2626c == cVar) {
                this.f2626c = e();
            }
        }

        abstract c<K, V> b(c<K, V> cVar);

        abstract c<K, V> c(c<K, V> cVar);

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public Map.Entry<K, V> next() {
            c<K, V> cVar = this.f2626c;
            this.f2626c = e();
            return cVar;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.f2626c != null;
        }
    }

    /* JADX INFO: compiled from: SafeIterableMap.java */
    interface f<K, V> {
        void a(c<K, V> cVar);
    }

    public Iterator<Map.Entry<K, V>> a() {
        C0045b c0045b = new C0045b(this.f2615c, this.f2614b);
        this.f2616d.put(c0045b, Boolean.FALSE);
        return c0045b;
    }

    public Map.Entry<K, V> b() {
        return this.f2614b;
    }

    protected c<K, V> d(K k) {
        c<K, V> cVar = this.f2614b;
        while (cVar != null && !cVar.f2618b.equals(k)) {
            cVar = cVar.f2620d;
        }
        return cVar;
    }

    public b<K, V>.d e() {
        b<K, V>.d dVar = new d();
        this.f2616d.put(dVar, Boolean.FALSE);
        return dVar;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        if (size() != bVar.size()) {
            return false;
        }
        Iterator<Map.Entry<K, V>> it = iterator();
        Iterator<Map.Entry<K, V>> it2 = bVar.iterator();
        while (it.hasNext() && it2.hasNext()) {
            Map.Entry<K, V> next = it.next();
            Map.Entry<K, V> next2 = it2.next();
            if ((next == null && next2 != null) || (next != null && !next.equals(next2))) {
                return false;
            }
        }
        return (it.hasNext() || it2.hasNext()) ? false : true;
    }

    public Map.Entry<K, V> f() {
        return this.f2615c;
    }

    protected c<K, V> g(K k, V v) {
        c<K, V> cVar = new c<>(k, v);
        this.f2617e++;
        c<K, V> cVar2 = this.f2615c;
        if (cVar2 == null) {
            this.f2614b = cVar;
            this.f2615c = cVar;
            return cVar;
        }
        cVar2.f2620d = cVar;
        cVar.f2621e = cVar2;
        this.f2615c = cVar;
        return cVar;
    }

    public V h(K k, V v) {
        c<K, V> cVarD = d(k);
        if (cVarD != null) {
            return cVarD.f2619c;
        }
        g(k, v);
        return null;
    }

    public int hashCode() {
        Iterator<Map.Entry<K, V>> it = iterator();
        int iHashCode = 0;
        while (it.hasNext()) {
            iHashCode += it.next().hashCode();
        }
        return iHashCode;
    }

    public V i(K k) {
        c<K, V> cVarD = d(k);
        if (cVarD == null) {
            return null;
        }
        this.f2617e--;
        if (!this.f2616d.isEmpty()) {
            Iterator<f<K, V>> it = this.f2616d.keySet().iterator();
            while (it.hasNext()) {
                it.next().a(cVarD);
            }
        }
        c<K, V> cVar = cVarD.f2621e;
        if (cVar != null) {
            cVar.f2620d = cVarD.f2620d;
        } else {
            this.f2614b = cVarD.f2620d;
        }
        c<K, V> cVar2 = cVarD.f2620d;
        if (cVar2 != null) {
            cVar2.f2621e = cVar;
        } else {
            this.f2615c = cVar;
        }
        cVarD.f2620d = null;
        cVarD.f2621e = null;
        return cVarD.f2619c;
    }

    @Override // java.lang.Iterable
    public Iterator<Map.Entry<K, V>> iterator() {
        a aVar = new a(this.f2614b, this.f2615c);
        this.f2616d.put(aVar, Boolean.FALSE);
        return aVar;
    }

    public int size() {
        return this.f2617e;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("[");
        Iterator<Map.Entry<K, V>> it = iterator();
        while (it.hasNext()) {
            sb.append(it.next().toString());
            if (it.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append("]");
        return sb.toString();
    }
}
