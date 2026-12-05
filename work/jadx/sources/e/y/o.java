package e.y;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: StringsJVM.kt */
/* JADX INFO: loaded from: classes.dex */
public class o extends n {
    public static final boolean b(String str, String str2, boolean z) {
        e.t.d.i.f(str, "<this>");
        e.t.d.i.f(str2, "suffix");
        return !z ? str.endsWith(str2) : f(str, str.length() - str2.length(), str2, 0, str2.length(), true);
    }

    public static /* synthetic */ boolean c(String str, String str2, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        return b(str, str2, z);
    }

    public static boolean d(String str, String str2, boolean z) {
        if (str == null) {
            return str2 == null;
        }
        return !z ? str.equals(str2) : str.equalsIgnoreCase(str2);
    }

    public static /* synthetic */ boolean e(String str, String str2, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        return d(str, str2, z);
    }

    public static final boolean f(String str, int i2, String str2, int i3, int i4, boolean z) {
        e.t.d.i.f(str, "<this>");
        e.t.d.i.f(str2, "other");
        return !z ? str.regionMatches(i2, str2, i3, i4) : str.regionMatches(z, i2, str2, i3, i4);
    }

    public static final String g(String str, String str2, String str3, boolean z) {
        e.t.d.i.f(str, "<this>");
        e.t.d.i.f(str2, "oldValue");
        e.t.d.i.f(str3, "newValue");
        int i2 = 0;
        int iQ = p.q(str, str2, 0, z);
        if (iQ < 0) {
            return str;
        }
        int length = str2.length();
        int iA = e.v.f.a(length, 1);
        int length2 = (str.length() - length) + str3.length();
        if (length2 < 0) {
            throw new OutOfMemoryError();
        }
        StringBuilder sb = new StringBuilder(length2);
        do {
            sb.append((CharSequence) str, i2, iQ);
            sb.append(str3);
            i2 = iQ + length;
            if (iQ >= str.length()) {
                break;
            }
            iQ = p.q(str, str2, iQ + iA, z);
        } while (iQ > 0);
        sb.append((CharSequence) str, i2, str.length());
        String string = sb.toString();
        e.t.d.i.e(string, "stringBuilder.append(this, i, length).toString()");
        return string;
    }

    public static /* synthetic */ String h(String str, String str2, String str3, boolean z, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            z = false;
        }
        return g(str, str2, str3, z);
    }

    public static final boolean i(String str, String str2, boolean z) {
        e.t.d.i.f(str, "<this>");
        e.t.d.i.f(str2, "prefix");
        return !z ? str.startsWith(str2) : f(str, 0, str2, 0, str2.length(), z);
    }

    public static /* synthetic */ boolean j(String str, String str2, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        return i(str, str2, z);
    }
}
