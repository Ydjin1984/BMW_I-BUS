package e.p;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: CollectionsJVM.kt */
/* JADX INFO: loaded from: classes.dex */
public class i {
    public static final <T> Object[] a(T[] tArr, boolean z) {
        e.t.d.i.f(tArr, "<this>");
        if (z && e.t.d.i.a(tArr.getClass(), Object[].class)) {
            return tArr;
        }
        Object[] objArrCopyOf = Arrays.copyOf(tArr, tArr.length, Object[].class);
        e.t.d.i.e(objArrCopyOf, "copyOf(this, this.size, Array<Any?>::class.java)");
        return objArrCopyOf;
    }

    public static <T> List<T> b(T t) {
        List<T> listSingletonList = Collections.singletonList(t);
        e.t.d.i.e(listSingletonList, "singletonList(element)");
        return listSingletonList;
    }
}
