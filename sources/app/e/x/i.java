package e.x;

import e.t.c.l;
import java.util.Iterator;

/* JADX INFO: compiled from: Sequences.kt */
/* JADX INFO: loaded from: classes.dex */
public final class i<T, R> implements b<R> {
    private final b<T> f7312a;
    private final l<T, R> f7313b;

    /* JADX INFO: compiled from: Sequences.kt */
    public static final class a implements Iterator<R> {
        private final Iterator<T> f7314b;
        final /* synthetic */ i<T, R> f7315c;

        a(i<T, R> iVar) {
            this.f7315c = iVar;
            this.f7314b = ((i) iVar).f7312a.iterator();
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.f7314b.hasNext();
        }

        @Override // java.util.Iterator
        public R next() {
            return (R) ((i) this.f7315c).f7313b.f(this.f7314b.next());
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }
    public i(b<? extends T> bVar, l<? super T, ? extends R> lVar) {
        e.t.d.i.f(bVar, "sequence");
        e.t.d.i.f(lVar, "transformer");
        this.f7312a = bVar;
        this.f7313b = lVar;
    }

    @Override // e.x.b
    public Iterator<R> iterator() {
        return new a(this);
    }
}
