package e.x;

import java.util.Iterator;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: SequencesJVM.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a<T> implements b<T> {
    private final AtomicReference<b<T>> f7309a;

    public a(b<? extends T> bVar) {
        e.t.d.i.f(bVar, "sequence");
        this.f7309a = new AtomicReference<>(bVar);
    }

    @Override // e.x.b
    public Iterator<T> iterator() {
        b<T> andSet = this.f7309a.getAndSet(null);
        if (andSet != null) {
            return andSet.iterator();
        }
        throw new IllegalStateException("This sequence can be consumed only once.");
    }
}
