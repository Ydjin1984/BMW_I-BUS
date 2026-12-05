package e.p;

import java.util.Arrays;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: _ArraysJvm.kt */
/* JADX INFO: loaded from: classes.dex */
public class e extends d {
    public static <T> List<T> a(T[] tArr) {
        e.t.d.i.f(tArr, "<this>");
        List<T> listA = g.a(tArr);
        e.t.d.i.e(listA, "asList(this)");
        return listA;
    }

    public static final <T> void b(T[] tArr, Comparator<? super T> comparator) {
        e.t.d.i.f(tArr, "<this>");
        e.t.d.i.f(comparator, "comparator");
        if (tArr.length > 1) {
            Arrays.sort(tArr, comparator);
        }
    }
}
