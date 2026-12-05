package c.b.c.b;

import java.io.Serializable;
import java.util.AbstractCollection;
import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.Spliterator;
import java.util.function.Function;

/* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
/* JADX INFO: loaded from: classes.dex */
abstract class f<K, V> extends h<K, V> implements Serializable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private transient Map<K, Collection<V>> f4194d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private transient int f4195e;

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
    class a extends q.e<K, Collection<V>> {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final transient Map<K, Collection<V>> f4196d;

        /* JADX INFO: renamed from: c.b.c.b.f$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
        class C0089a extends q.b<K, Collection<V>> {
            C0089a() {
            }

            @Override // c.b.c.b.q.b
            Map<K, Collection<V>> a() {
                return a.this;
            }

            @Override // c.b.c.b.q.b, java.util.AbstractCollection, java.util.Collection, java.util.Set
            public boolean contains(Object obj) {
                return l.a(a.this.f4196d.entrySet(), obj);
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
            public Iterator<Map.Entry<K, Collection<V>>> iterator() {
                return a.this.new b();
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
            public boolean remove(Object obj) {
                if (!contains(obj)) {
                    return false;
                }
                Map.Entry entry = (Map.Entry) obj;
                Objects.requireNonNull(entry);
                f.this.q(entry.getKey());
                return true;
            }

            @Override // java.util.Collection, java.lang.Iterable, java.util.Set
            public Spliterator<Map.Entry<K, Collection<V>>> spliterator() {
                Spliterator<Map.Entry<K, Collection<V>>> spliterator = a.this.f4196d.entrySet().spliterator();
                final a aVar = a.this;
                return k.a(spliterator, new Function() { // from class: c.b.c.b.c
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return aVar.g((Map.Entry) obj);
                    }
                });
            }
        }

        /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
        class b implements Iterator<Map.Entry<K, Collection<V>>> {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final Iterator<Map.Entry<K, Collection<V>>> f4199b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            Collection<V> f4200c;

            b() {
                this.f4199b = a.this.f4196d.entrySet().iterator();
            }

            @Override // java.util.Iterator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public Map.Entry<K, Collection<V>> next() {
                Map.Entry<K, Collection<V>> next = this.f4199b.next();
                this.f4200c = next.getValue();
                return a.this.g(next);
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                return this.f4199b.hasNext();
            }

            @Override // java.util.Iterator
            public void remove() {
                c.b.c.a.c.c(this.f4200c != null, "no calls to next() since the last call to remove()");
                this.f4199b.remove();
                f.l(f.this, this.f4200c.size());
                this.f4200c.clear();
                this.f4200c = null;
            }
        }

        a(Map<K, Collection<V>> map) {
            this.f4196d = map;
        }

        @Override // c.b.c.b.q.e
        protected Set<Map.Entry<K, Collection<V>>> a() {
            return new C0089a();
        }

        @Override // java.util.AbstractMap, java.util.Map
        public void clear() {
            if (this.f4196d == f.this.f4194d) {
                f.this.n();
            } else {
                p.a(new b());
            }
        }

        @Override // java.util.AbstractMap, java.util.Map
        public boolean containsKey(Object obj) {
            return q.d(this.f4196d, obj);
        }

        @Override // java.util.AbstractMap, java.util.Map
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public Collection<V> get(Object obj) {
            Collection<V> collection = (Collection) q.e(this.f4196d, obj);
            if (collection == null) {
                return null;
            }
            return f.this.r(obj, collection);
        }

        @Override // java.util.AbstractMap, java.util.Map
        /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
        public Collection<V> remove(Object obj) {
            Collection<V> collectionRemove = this.f4196d.remove(obj);
            if (collectionRemove == null) {
                return null;
            }
            Collection<V> collectionO = f.this.o();
            collectionO.addAll(collectionRemove);
            f.l(f.this, collectionRemove.size());
            collectionRemove.clear();
            return collectionO;
        }

        @Override // java.util.AbstractMap, java.util.Map
        public boolean equals(Object obj) {
            return this == obj || this.f4196d.equals(obj);
        }

        Map.Entry<K, Collection<V>> g(Map.Entry<K, Collection<V>> entry) {
            K key = entry.getKey();
            return q.b(key, f.this.r(key, entry.getValue()));
        }

        @Override // java.util.AbstractMap, java.util.Map
        public int hashCode() {
            return this.f4196d.hashCode();
        }

        @Override // java.util.AbstractMap, java.util.Map
        public Set<K> keySet() {
            return f.this.f();
        }

        @Override // java.util.AbstractMap, java.util.Map
        public int size() {
            return this.f4196d.size();
        }

        @Override // java.util.AbstractMap
        public String toString() {
            return this.f4196d.toString();
        }
    }

    /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
    private class b extends q.c<K, Collection<V>> {

        /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
        class a implements Iterator<K> {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            Map.Entry<K, Collection<V>> f4203b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ Iterator f4204c;

            a(Iterator it) {
                this.f4204c = it;
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                return this.f4204c.hasNext();
            }

            @Override // java.util.Iterator
            public K next() {
                Map.Entry<K, Collection<V>> entry = (Map.Entry) this.f4204c.next();
                this.f4203b = entry;
                return entry.getKey();
            }

            @Override // java.util.Iterator
            public void remove() {
                c.b.c.a.c.c(this.f4203b != null, "no calls to next() since the last call to remove()");
                Collection<V> value = this.f4203b.getValue();
                this.f4204c.remove();
                f.l(f.this, value.size());
                value.clear();
                this.f4203b = null;
            }
        }

        b(Map<K, Collection<V>> map) {
            super(map);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            p.a(iterator());
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean containsAll(Collection<?> collection) {
            return b().keySet().containsAll(collection);
        }

        @Override // java.util.AbstractSet, java.util.Collection, java.util.Set
        public boolean equals(Object obj) {
            return this == obj || b().keySet().equals(obj);
        }

        @Override // java.util.AbstractSet, java.util.Collection, java.util.Set
        public int hashCode() {
            return b().keySet().hashCode();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<K> iterator() {
            return new a(b().entrySet().iterator());
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(Object obj) {
            int size;
            Collection<V> collectionRemove = b().remove(obj);
            if (collectionRemove != null) {
                size = collectionRemove.size();
                collectionRemove.clear();
                f.l(f.this, size);
            } else {
                size = 0;
            }
            return size > 0;
        }

        @Override // java.util.Collection, java.lang.Iterable, java.util.Set
        public Spliterator<K> spliterator() {
            return b().keySet().spliterator();
        }
    }

    /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
    class c extends AbstractCollection<V> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final K f4206b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        Collection<V> f4207c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final f<K, V>.c f4208d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final Collection<V> f4209e;

        /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
        class a implements Iterator<V> {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final Iterator<V> f4211b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final Collection<V> f4212c;

            a() {
                Collection<V> collection = c.this.f4207c;
                this.f4212c = collection;
                this.f4211b = f.p(collection);
            }

            void a() {
                c.this.d();
                if (c.this.f4207c != this.f4212c) {
                    throw new ConcurrentModificationException();
                }
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                a();
                return this.f4211b.hasNext();
            }

            @Override // java.util.Iterator
            public V next() {
                a();
                return this.f4211b.next();
            }

            @Override // java.util.Iterator
            public void remove() {
                this.f4211b.remove();
                f.j(f.this);
                c.this.e();
            }
        }

        c(K k, Collection<V> collection, f<K, V>.c cVar) {
            this.f4206b = k;
            this.f4207c = collection;
            this.f4208d = cVar;
            this.f4209e = cVar == null ? null : cVar.b();
        }

        void a() {
            f<K, V>.c cVar = this.f4208d;
            if (cVar != null) {
                cVar.a();
            } else {
                f.this.f4194d.put(this.f4206b, this.f4207c);
            }
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public boolean add(V v) {
            d();
            boolean zIsEmpty = this.f4207c.isEmpty();
            boolean zAdd = this.f4207c.add(v);
            if (zAdd) {
                f.i(f.this);
                if (zIsEmpty) {
                    a();
                }
            }
            return zAdd;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public boolean addAll(Collection<? extends V> collection) {
            if (collection.isEmpty()) {
                return false;
            }
            int size = size();
            boolean zAddAll = this.f4207c.addAll(collection);
            if (zAddAll) {
                f.k(f.this, this.f4207c.size() - size);
                if (size == 0) {
                    a();
                }
            }
            return zAddAll;
        }

        Collection<V> b() {
            return this.f4207c;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public void clear() {
            int size = size();
            if (size == 0) {
                return;
            }
            this.f4207c.clear();
            f.l(f.this, size);
            e();
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public boolean contains(Object obj) {
            d();
            return this.f4207c.contains(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public boolean containsAll(Collection<?> collection) {
            d();
            return this.f4207c.containsAll(collection);
        }

        void d() {
            Collection<V> collection;
            f<K, V>.c cVar = this.f4208d;
            if (cVar != null) {
                cVar.d();
                if (this.f4208d.b() != this.f4209e) {
                    throw new ConcurrentModificationException();
                }
            } else {
                if (!this.f4207c.isEmpty() || (collection = (Collection) f.this.f4194d.get(this.f4206b)) == null) {
                    return;
                }
                this.f4207c = collection;
            }
        }

        void e() {
            f<K, V>.c cVar = this.f4208d;
            if (cVar != null) {
                cVar.e();
            } else if (this.f4207c.isEmpty()) {
                f.this.f4194d.remove(this.f4206b);
            }
        }

        @Override // java.util.Collection
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            d();
            return this.f4207c.equals(obj);
        }

        @Override // java.util.Collection
        public int hashCode() {
            d();
            return this.f4207c.hashCode();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
        public Iterator<V> iterator() {
            d();
            return new a();
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public boolean remove(Object obj) {
            d();
            boolean zRemove = this.f4207c.remove(obj);
            if (zRemove) {
                f.j(f.this);
                e();
            }
            return zRemove;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public boolean retainAll(Collection<?> collection) {
            c.b.c.a.c.b(collection);
            int size = size();
            boolean zRetainAll = this.f4207c.retainAll(collection);
            if (zRetainAll) {
                f.k(f.this, this.f4207c.size() - size);
                e();
            }
            return zRetainAll;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public int size() {
            d();
            return this.f4207c.size();
        }

        @Override // java.util.Collection, java.lang.Iterable
        public Spliterator<V> spliterator() {
            d();
            return this.f4207c.spliterator();
        }

        @Override // java.util.AbstractCollection
        public String toString() {
            d();
            return this.f4207c.toString();
        }
    }

    /* JADX INFO: compiled from: AbstractMapBasedMultimap.java */
    class d extends f<K, V>.c implements Set<V> {
        d(K k, Set<V> set) {
            super(k, set, null);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean removeAll(Collection<?> collection) {
            if (collection.isEmpty()) {
                return false;
            }
            int size = size();
            boolean zC = v.c((Set) this.f4207c, collection);
            if (zC) {
                f.k(f.this, this.f4207c.size() - size);
                e();
            }
            return zC;
        }
    }

    protected f(Map<K, Collection<V>> map) {
        c.b.c.a.c.a(map.isEmpty());
        this.f4194d = map;
    }

    static /* synthetic */ int i(f fVar) {
        int i2 = fVar.f4195e;
        fVar.f4195e = i2 + 1;
        return i2;
    }

    static /* synthetic */ int j(f fVar) {
        int i2 = fVar.f4195e;
        fVar.f4195e = i2 - 1;
        return i2;
    }

    static /* synthetic */ int k(f fVar, int i2) {
        int i3 = fVar.f4195e + i2;
        fVar.f4195e = i3;
        return i3;
    }

    static /* synthetic */ int l(f fVar, int i2) {
        int i3 = fVar.f4195e - i2;
        fVar.f4195e = i3;
        return i3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static <E> Iterator<E> p(Collection<E> collection) {
        return collection instanceof List ? ((List) collection).listIterator() : collection.iterator();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void q(Object obj) {
        Collection collection = (Collection) q.f(this.f4194d, obj);
        if (collection != null) {
            int size = collection.size();
            collection.clear();
            this.f4195e -= size;
        }
    }

    @Override // c.b.c.b.h
    Map<K, Collection<V>> c() {
        return new a(this.f4194d);
    }

    @Override // c.b.c.b.h
    Set<K> d() {
        return new b(this.f4194d);
    }

    public void n() {
        Iterator<Collection<V>> it = this.f4194d.values().iterator();
        while (it.hasNext()) {
            it.next().clear();
        }
        this.f4194d.clear();
        this.f4195e = 0;
    }

    abstract Collection<V> o();

    abstract Collection<V> r(K k, Collection<V> collection);
}
