package e.x;

import e.t.c.l;
import java.util.Iterator;

/* JADX INFO: compiled from: Sequences.kt */
/* JADX INFO: loaded from: classes.dex */
public final class i<T, R> implements b<R> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final b<T> f7312a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final l<T, R> f7313b;

    /* JADX INFO: compiled from: Sequences.kt */
    public static final class a implements Iterator<R> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Iterator<T> f7314b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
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

    /* JADX WARN: Multi-variable type inference failed */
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
