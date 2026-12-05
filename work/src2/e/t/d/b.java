package e.t.d;

import java.util.Iterator;

/* JADX INFO: compiled from: ArrayIterator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b {
    public static final <T> Iterator<T> a(T[] tArr) {
        i.f(tArr, "array");
        return new a(tArr);
    }
}
