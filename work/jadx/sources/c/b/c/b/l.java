package c.b.c.b;

import java.util.Collection;

/* JADX INFO: compiled from: Collections2.java */
/* JADX INFO: loaded from: classes.dex */
public final class l {
    static boolean a(Collection<?> collection, Object obj) {
        c.b.c.a.c.b(collection);
        try {
            return collection.contains(obj);
        } catch (ClassCastException | NullPointerException unused) {
            return false;
        }
    }
}
