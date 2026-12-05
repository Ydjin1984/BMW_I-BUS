package c.b.c.b;

import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: compiled from: Iterators.java */
/* JADX INFO: loaded from: classes.dex */
public final class p {
    static void a(Iterator<?> it) {
        c.b.c.a.c.b(it);
        while (it.hasNext()) {
            it.next();
            it.remove();
        }
    }

    public static boolean b(Iterator<?> it, Collection<?> collection) {
        c.b.c.a.c.b(collection);
        boolean z = false;
        while (it.hasNext()) {
            if (collection.contains(it.next())) {
                it.remove();
                z = true;
            }
        }
        return z;
    }
}
