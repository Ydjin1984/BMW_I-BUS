package e.t.d;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: compiled from: ArrayIterator.kt */
/* JADX INFO: loaded from: classes.dex */
final class a<T> implements Iterator<T> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final T[] f7271b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7272c;

    public a(T[] tArr) {
        i.f(tArr, "array");
        this.f7271b = tArr;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.f7272c < this.f7271b.length;
    }

    @Override // java.util.Iterator
    public T next() {
        try {
            T[] tArr = this.f7271b;
            int i2 = this.f7272c;
            this.f7272c = i2 + 1;
            return tArr[i2];
        } catch (ArrayIndexOutOfBoundsException e2) {
            this.f7272c--;
            throw new NoSuchElementException(e2.getMessage());
        }
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
