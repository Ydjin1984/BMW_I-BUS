package c.b.c.b;

import java.util.AbstractSet;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: compiled from: Sets.java */
/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: compiled from: Sets.java */
    static abstract class a<E> extends AbstractSet<E> {
        a() {
        }

        @Override // java.util.AbstractSet, java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean removeAll(Collection<?> collection) {
            return v.c(this, collection);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean retainAll(Collection<?> collection) {
            return super.retainAll((Collection) c.b.c.a.c.b(collection));
        }
    }

    public static <E> HashSet<E> a() {
        return new HashSet<>();
    }

    public static <E> HashSet<E> b(int i2) {
        return new HashSet<>(q.a(i2));
    }

    static boolean c(Set<?> set, Collection<?> collection) {
        c.b.c.a.c.b(collection);
        if (collection instanceof t) {
            collection = ((t) collection).c();
        }
        return (!(collection instanceof Set) || collection.size() <= set.size()) ? d(set, collection.iterator()) : p.b(set.iterator(), collection);
    }

    static boolean d(Set<?> set, Iterator<?> it) {
        boolean zRemove = false;
        while (it.hasNext()) {
            zRemove |= set.remove(it.next());
        }
        return zRemove;
    }
}
