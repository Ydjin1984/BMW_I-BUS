package e.p;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: _Arrays.kt */
/* JADX INFO: loaded from: classes.dex */
public class f extends e {
    public static final <T> boolean c(T[] tArr, T t) {
        e.t.d.i.f(tArr, "<this>");
        return d(tArr, t) >= 0;
    }

    public static final <T> int d(T[] tArr, T t) {
        e.t.d.i.f(tArr, "<this>");
        int i2 = 0;
        if (t == null) {
            int length = tArr.length;
            while (i2 < length) {
                if (tArr[i2] == null) {
                    return i2;
                }
                i2++;
            }
            return -1;
        }
        int length2 = tArr.length;
        while (i2 < length2) {
            if (e.t.d.i.a(t, tArr[i2])) {
                return i2;
            }
            i2++;
        }
        return -1;
    }

    public static char e(char[] cArr) {
        e.t.d.i.f(cArr, "<this>");
        int length = cArr.length;
        if (length == 0) {
            throw new NoSuchElementException("Array is empty.");
        }
        if (length == 1) {
            return cArr[0];
        }
        throw new IllegalArgumentException("Array has more than one element.");
    }

    public static <T> T f(T[] tArr) {
        e.t.d.i.f(tArr, "<this>");
        if (tArr.length == 1) {
            return tArr[0];
        }
        return null;
    }

    public static final <T> T[] g(T[] tArr, Comparator<? super T> comparator) {
        e.t.d.i.f(tArr, "<this>");
        e.t.d.i.f(comparator, "comparator");
        if (tArr.length == 0) {
            return tArr;
        }
        T[] tArr2 = (T[]) Arrays.copyOf(tArr, tArr.length);
        e.t.d.i.e(tArr2, "copyOf(this, size)");
        e.b(tArr2, comparator);
        return tArr2;
    }

    public static <T> List<T> h(T[] tArr, Comparator<? super T> comparator) {
        e.t.d.i.f(tArr, "<this>");
        e.t.d.i.f(comparator, "comparator");
        return e.a(g(tArr, comparator));
    }

    public static <T> List<T> i(T[] tArr) {
        e.t.d.i.f(tArr, "<this>");
        int length = tArr.length;
        if (length != 0) {
            return length != 1 ? j(tArr) : i.b(tArr[0]);
        }
        return j.d();
    }

    public static final <T> List<T> j(T[] tArr) {
        e.t.d.i.f(tArr, "<this>");
        return new ArrayList(j.c(tArr));
    }
}
