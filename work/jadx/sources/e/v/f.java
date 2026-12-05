package e.v;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: _Ranges.kt */
/* JADX INFO: loaded from: classes.dex */
public class f extends e {
    public static int a(int i2, int i3) {
        return i2 < i3 ? i3 : i2;
    }

    public static int b(int i2, int i3) {
        return i2 > i3 ? i3 : i2;
    }

    public static int c(int i2, int i3, int i4) {
        if (i3 <= i4) {
            if (i2 < i3) {
                return i3;
            }
            return i2 > i4 ? i4 : i2;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + i4 + " is less than minimum " + i3 + '.');
    }

    public static a d(int i2, int i3) {
        return a.f7299b.a(i2, i3, -1);
    }

    public static c e(int i2, int i3) {
        return i3 <= Integer.MIN_VALUE ? c.f7307f.a() : new c(i2, i3 - 1);
    }
}
