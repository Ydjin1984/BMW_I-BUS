package e.p;

import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: MutableCollections.kt */
/* JADX INFO: loaded from: classes.dex */
public class o extends n {
    public static <T> boolean k(Collection<? super T> collection, Iterable<? extends T> iterable) {
        e.t.d.i.f(collection, "<this>");
        e.t.d.i.f(iterable, "elements");
        if (iterable instanceof Collection) {
            return collection.addAll((Collection) iterable);
        }
        boolean z = false;
        Iterator<? extends T> it = iterable.iterator();
        while (it.hasNext()) {
            if (collection.add(it.next())) {
                z = true;
            }
        }
        return z;
    }

    public static <T> boolean l(Collection<? super T> collection, T[] tArr) {
        e.t.d.i.f(collection, "<this>");
        e.t.d.i.f(tArr, "elements");
        return collection.addAll(e.a(tArr));
    }
}
