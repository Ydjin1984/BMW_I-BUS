package org.acra.d;

import e.t.d.i;
import java.lang.ref.WeakReference;
import java.util.AbstractCollection;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: WeakStack.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a<T> extends AbstractCollection<T> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final List<WeakReference<T>> f7836b = new ArrayList();

    /* JADX INFO: renamed from: org.acra.d.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: WeakStack.kt */
    private static final class C0200a<T> implements Iterator<T> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Iterator<WeakReference<T>> f7837b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private T f7838c;

        /* JADX WARN: Multi-variable type inference failed */
        public C0200a(Iterator<? extends WeakReference<T>> it) {
            i.f(it, "iterator");
            this.f7837b = it;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.f7838c != null) {
                return true;
            }
            while (this.f7837b.hasNext()) {
                T t = this.f7837b.next().get();
                if (t != null) {
                    this.f7838c = t;
                    return true;
                }
            }
            return false;
        }

        @Override // java.util.Iterator
        public T next() {
            T t = this.f7838c;
            this.f7838c = null;
            while (t == null) {
                t = this.f7837b.next().get();
            }
            return t;
        }

        @Override // java.util.Iterator
        public void remove() {
            this.f7837b.remove();
        }
    }

    private final void a() {
        for (WeakReference<T> weakReference : this.f7836b) {
            if (weakReference.get() == null) {
                this.f7836b.remove(weakReference);
            }
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public boolean add(T t) {
        return this.f7836b.add(new WeakReference<>(t));
    }

    public int b() {
        a();
        return this.f7836b.size();
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public void clear() {
        this.f7836b.clear();
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public boolean contains(Object obj) {
        if (obj == null) {
            return false;
        }
        Iterator<WeakReference<T>> it = this.f7836b.iterator();
        while (it.hasNext()) {
            if (i.a(obj, it.next().get())) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    public Iterator<T> iterator() {
        return new C0200a(this.f7836b.iterator());
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public boolean remove(Object obj) {
        if (obj != null) {
            int size = this.f7836b.size();
            for (int i2 = 0; i2 < size; i2++) {
                if (i.a(obj, this.f7836b.get(i2).get())) {
                    this.f7836b.remove(i2);
                    return true;
                }
            }
        }
        return false;
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public final /* bridge */ int size() {
        return b();
    }
}
