package e.p;

import java.util.Collection;
import java.util.List;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: Collections.kt */
/* JADX INFO: loaded from: classes.dex */
public class j extends i {
    public static final <T> Collection<T> c(T[] tArr) {
        e.t.d.i.f(tArr, "<this>");
        return new a(tArr, false);
    }

    public static <T> List<T> d() {
        return t.f7262b;
    }

    public static final <T> int e(List<? extends T> list) {
        e.t.d.i.f(list, "<this>");
        return list.size() - 1;
    }

    public static <T> List<T> f(T... tArr) {
        e.t.d.i.f(tArr, "elements");
        return tArr.length > 0 ? e.a(tArr) : d();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static <T> List<T> g(List<? extends T> list) {
        e.t.d.i.f(list, "<this>");
        int size = list.size();
        if (size != 0) {
            return size != 1 ? list : i.b(list.get(0));
        }
        return d();
    }

    public static void h() {
        throw new ArithmeticException("Index overflow has happened.");
    }
}
