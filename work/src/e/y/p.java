package e.y;

import e.p.w;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: Strings.kt */
/* JADX INFO: loaded from: classes.dex */
public class p extends o {

    /* JADX INFO: compiled from: Strings.kt */
    static final class a extends e.t.d.j implements e.t.c.p<CharSequence, Integer, e.i<? extends Integer, ? extends Integer>> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ List<String> f7335c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ boolean f7336d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(List<String> list, boolean z) {
            super(2);
            this.f7335c = list;
            this.f7336d = z;
        }

        @Override // e.t.c.p
        public /* bridge */ /* synthetic */ e.i<? extends Integer, ? extends Integer> c(CharSequence charSequence, Integer num) {
            return g(charSequence, num.intValue());
        }

        public final e.i<Integer, Integer> g(CharSequence charSequence, int i2) {
            e.t.d.i.f(charSequence, "$this$$receiver");
            e.i iVarN = p.n(charSequence, this.f7335c, i2, this.f7336d, false);
            if (iVarN != null) {
                return e.k.a(iVarN.d(), Integer.valueOf(((String) iVarN.f()).length()));
            }
            return null;
        }
    }

    public static final int A(CharSequence charSequence, char[] cArr, int i2, boolean z) {
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(cArr, "chars");
        if (!z && cArr.length == 1 && (charSequence instanceof String)) {
            return ((String) charSequence).lastIndexOf(e.p.f.e(cArr), i2);
        }
        for (int iB = e.v.f.b(i2, o(charSequence)); -1 < iB; iB--) {
            char cCharAt = charSequence.charAt(iB);
            boolean z2 = false;
            for (char c2 : cArr) {
                if (b.a(c2, cCharAt, z)) {
                    z2 = true;
                    break;
                }
            }
            if (z2) {
                return iB;
            }
        }
        return -1;
    }

    private static final e.x.b<e.v.c> B(CharSequence charSequence, String[] strArr, int i2, boolean z, int i3) {
        E(i3);
        return new d(charSequence, i2, i3, new a(e.p.e.a(strArr), z));
    }

    static /* synthetic */ e.x.b C(CharSequence charSequence, String[] strArr, int i2, boolean z, int i3, int i4, Object obj) {
        if ((i4 & 2) != 0) {
            i2 = 0;
        }
        if ((i4 & 4) != 0) {
            z = false;
        }
        if ((i4 & 8) != 0) {
            i3 = 0;
        }
        return B(charSequence, strArr, i2, z, i3);
    }

    public static final boolean D(CharSequence charSequence, int i2, CharSequence charSequence2, int i3, int i4, boolean z) {
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(charSequence2, "other");
        if (i3 < 0 || i2 < 0 || i2 > charSequence.length() - i4 || i3 > charSequence2.length() - i4) {
            return false;
        }
        for (int i5 = 0; i5 < i4; i5++) {
            if (!b.a(charSequence.charAt(i2 + i5), charSequence2.charAt(i3 + i5), z)) {
                return false;
            }
        }
        return true;
    }

    public static final void E(int i2) {
        if (i2 >= 0) {
            return;
        }
        throw new IllegalArgumentException(("Limit must be non-negative, but was " + i2).toString());
    }

    public static final List<String> F(CharSequence charSequence, String[] strArr, boolean z, int i2) {
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(strArr, "delimiters");
        if (strArr.length == 1) {
            String str = strArr[0];
            if (!(str.length() == 0)) {
                return G(charSequence, str, z, i2);
            }
        }
        Iterable iterableC = e.x.h.c(C(charSequence, strArr, 0, z, i2, 2, null));
        ArrayList arrayList = new ArrayList(e.p.k.i(iterableC, 10));
        Iterator it = iterableC.iterator();
        while (it.hasNext()) {
            arrayList.add(I(charSequence, (e.v.c) it.next()));
        }
        return arrayList;
    }

    private static final List<String> G(CharSequence charSequence, String str, boolean z, int i2) {
        E(i2);
        int length = 0;
        int iQ = q(charSequence, str, 0, z);
        if (iQ == -1 || i2 == 1) {
            return e.p.i.b(charSequence.toString());
        }
        boolean z2 = i2 > 0;
        ArrayList arrayList = new ArrayList(z2 ? e.v.f.b(i2, 10) : 10);
        do {
            arrayList.add(charSequence.subSequence(length, iQ).toString());
            length = str.length() + iQ;
            if (z2 && arrayList.size() == i2 - 1) {
                break;
            }
            iQ = q(charSequence, str, length, z);
        } while (iQ != -1);
        arrayList.add(charSequence.subSequence(length, charSequence.length()).toString());
        return arrayList;
    }

    public static /* synthetic */ List H(CharSequence charSequence, String[] strArr, boolean z, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            z = false;
        }
        if ((i3 & 4) != 0) {
            i2 = 0;
        }
        return F(charSequence, strArr, z, i2);
    }

    public static final String I(CharSequence charSequence, e.v.c cVar) {
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(cVar, "range");
        return charSequence.subSequence(cVar.h().intValue(), cVar.g().intValue() + 1).toString();
    }

    public static final String J(String str, char c2, String str2) {
        e.t.d.i.f(str, "<this>");
        e.t.d.i.f(str2, "missingDelimiterValue");
        int iY = y(str, c2, 0, false, 6, null);
        if (iY == -1) {
            return str2;
        }
        String strSubstring = str.substring(iY + 1, str.length());
        e.t.d.i.e(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public static /* synthetic */ String K(String str, char c2, String str2, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            str2 = str;
        }
        return J(str, c2, str2);
    }

    public static final boolean l(CharSequence charSequence, CharSequence charSequence2, boolean z) {
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(charSequence2, "other");
        if (charSequence2 instanceof String) {
            if (u(charSequence, (String) charSequence2, 0, z, 2, null) >= 0) {
                return true;
            }
        } else if (s(charSequence, charSequence2, 0, charSequence.length(), z, false, 16, null) >= 0) {
            return true;
        }
        return false;
    }

    public static /* synthetic */ boolean m(CharSequence charSequence, CharSequence charSequence2, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        return l(charSequence, charSequence2, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final e.i<Integer, String> n(CharSequence charSequence, Collection<String> collection, int i2, boolean z, boolean z2) {
        Object next;
        String str;
        Object next2;
        String str2;
        if (!z && collection.size() == 1) {
            String str3 = (String) e.p.h.s(collection);
            int iU = !z2 ? u(charSequence, str3, i2, false, 4, null) : z(charSequence, str3, i2, false, 4, null);
            if (iU < 0) {
                return null;
            }
            return e.k.a(Integer.valueOf(iU), str3);
        }
        e.v.a cVar = !z2 ? new e.v.c(e.v.f.a(i2, 0), charSequence.length()) : e.v.f.d(e.v.f.b(i2, o(charSequence)), 0);
        if (charSequence instanceof String) {
            int iA = cVar.a();
            int iB = cVar.b();
            int iD = cVar.d();
            if ((iD > 0 && iA <= iB) || (iD < 0 && iB <= iA)) {
                while (true) {
                    Iterator<T> it = collection.iterator();
                    do {
                        if (!it.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it.next();
                        str2 = (String) next2;
                    } while (!o.f(str2, 0, (String) charSequence, iA, str2.length(), z));
                    String str4 = (String) next2;
                    if (str4 != null) {
                        return e.k.a(Integer.valueOf(iA), str4);
                    }
                    if (iA != iB) {
                        iA += iD;
                    }
                }
            }
        } else {
            int iA2 = cVar.a();
            int iB2 = cVar.b();
            int iD2 = cVar.d();
            if ((iD2 > 0 && iA2 <= iB2) || (iD2 < 0 && iB2 <= iA2)) {
                while (true) {
                    Iterator<T> it2 = collection.iterator();
                    do {
                        if (!it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                        str = (String) next;
                    } while (!D(str, 0, charSequence, iA2, str.length(), z));
                    String str5 = (String) next;
                    if (str5 != null) {
                        return e.k.a(Integer.valueOf(iA2), str5);
                    }
                    if (iA2 != iB2) {
                        iA2 += iD2;
                    }
                }
            }
        }
        return null;
    }

    public static final int o(CharSequence charSequence) {
        e.t.d.i.f(charSequence, "<this>");
        return charSequence.length() - 1;
    }

    public static final int p(CharSequence charSequence, char c2, int i2, boolean z) {
        e.t.d.i.f(charSequence, "<this>");
        return (z || !(charSequence instanceof String)) ? v(charSequence, new char[]{c2}, i2, z) : ((String) charSequence).indexOf(c2, i2);
    }

    public static final int q(CharSequence charSequence, String str, int i2, boolean z) {
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(str, "string");
        return (z || !(charSequence instanceof String)) ? s(charSequence, str, i2, charSequence.length(), z, false, 16, null) : ((String) charSequence).indexOf(str, i2);
    }

    private static final int r(CharSequence charSequence, CharSequence charSequence2, int i2, int i3, boolean z, boolean z2) {
        e.v.a cVar = !z2 ? new e.v.c(e.v.f.a(i2, 0), e.v.f.b(i3, charSequence.length())) : e.v.f.d(e.v.f.b(i2, o(charSequence)), e.v.f.a(i3, 0));
        if ((charSequence instanceof String) && (charSequence2 instanceof String)) {
            int iA = cVar.a();
            int iB = cVar.b();
            int iD = cVar.d();
            if ((iD <= 0 || iA > iB) && (iD >= 0 || iB > iA)) {
                return -1;
            }
            while (!o.f((String) charSequence2, 0, (String) charSequence, iA, charSequence2.length(), z)) {
                if (iA == iB) {
                    return -1;
                }
                iA += iD;
            }
            return iA;
        }
        int iA2 = cVar.a();
        int iB2 = cVar.b();
        int iD2 = cVar.d();
        if ((iD2 <= 0 || iA2 > iB2) && (iD2 >= 0 || iB2 > iA2)) {
            return -1;
        }
        while (!D(charSequence2, 0, charSequence, iA2, charSequence2.length(), z)) {
            if (iA2 == iB2) {
                return -1;
            }
            iA2 += iD2;
        }
        return iA2;
    }

    static /* synthetic */ int s(CharSequence charSequence, CharSequence charSequence2, int i2, int i3, boolean z, boolean z2, int i4, Object obj) {
        return r(charSequence, charSequence2, i2, i3, z, (i4 & 16) != 0 ? false : z2);
    }

    public static /* synthetic */ int t(CharSequence charSequence, char c2, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = 0;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return p(charSequence, c2, i2, z);
    }

    public static /* synthetic */ int u(CharSequence charSequence, String str, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = 0;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return q(charSequence, str, i2, z);
    }

    public static final int v(CharSequence charSequence, char[] cArr, int i2, boolean z) {
        boolean z2;
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(cArr, "chars");
        if (!z && cArr.length == 1 && (charSequence instanceof String)) {
            return ((String) charSequence).indexOf(e.p.f.e(cArr), i2);
        }
        w wVarE = new e.v.c(e.v.f.a(i2, 0), o(charSequence)).iterator();
        while (wVarE.hasNext()) {
            int iA = wVarE.a();
            char cCharAt = charSequence.charAt(iA);
            int length = cArr.length;
            int i3 = 0;
            while (true) {
                if (i3 >= length) {
                    z2 = false;
                    break;
                }
                if (b.a(cArr[i3], cCharAt, z)) {
                    z2 = true;
                    break;
                }
                i3++;
            }
            if (z2) {
                return iA;
            }
        }
        return -1;
    }

    public static final int w(CharSequence charSequence, char c2, int i2, boolean z) {
        e.t.d.i.f(charSequence, "<this>");
        return (z || !(charSequence instanceof String)) ? A(charSequence, new char[]{c2}, i2, z) : ((String) charSequence).lastIndexOf(c2, i2);
    }

    public static final int x(CharSequence charSequence, String str, int i2, boolean z) {
        e.t.d.i.f(charSequence, "<this>");
        e.t.d.i.f(str, "string");
        return (z || !(charSequence instanceof String)) ? r(charSequence, str, i2, 0, z, true) : ((String) charSequence).lastIndexOf(str, i2);
    }

    public static /* synthetic */ int y(CharSequence charSequence, char c2, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = o(charSequence);
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return w(charSequence, c2, i2, z);
    }

    public static /* synthetic */ int z(CharSequence charSequence, String str, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = o(charSequence);
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return x(charSequence, str, i2, z);
    }
}
