package e.p;

import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: MutableCollectionsJVM.kt */
/* JADX INFO: loaded from: classes.dex */
class n extends m {
    public static <T> void j(List<T> list, Comparator<? super T> comparator) {
        e.t.d.i.f(list, "<this>");
        e.t.d.i.f(comparator, "comparator");
        if (list.size() > 1) {
            Collections.sort(list, comparator);
        }
    }
}
