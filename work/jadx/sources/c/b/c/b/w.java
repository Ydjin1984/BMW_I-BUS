package c.b.c.b;

import java.util.Iterator;

/* JADX INFO: compiled from: TransformedIterator.java */
/* JADX INFO: loaded from: classes.dex */
abstract class w<F, T> implements Iterator<T> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final Iterator<? extends F> f4227b;

    w(Iterator<? extends F> it) {
        this.f4227b = (Iterator) c.b.c.a.c.b(it);
    }

    abstract T a(F f2);

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f4227b.hasNext();
    }

    @Override // java.util.Iterator
    public final T next() {
        return a(this.f4227b.next());
    }

    @Override // java.util.Iterator
    public final void remove() {
        this.f4227b.remove();
    }
}
