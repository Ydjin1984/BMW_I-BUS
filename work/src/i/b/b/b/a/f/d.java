package i.b.b.b.a.f;

import java.io.IOException;
import java.io.Reader;
import java.math.BigInteger;

/* JADX INFO: compiled from: Yylex.java */
/* JADX INFO: loaded from: classes.dex */
class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int[] f7573a = {0, 0, 1, 1};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final char[] f7574b = m("\t\u0000\u0001\u0007\u0001\u0007\u0002\u0000\u0001\u0007\u0012\u0000\u0001\u0007\u0001\u0000\u0001\t\b\u0000\u0001\u0006\u0001\u0019\u0001\u0002\u0001\u0004\u0001\n\n\u0003\u0001\u001a\u0006\u0000\u0004\u0001\u0001\u0005\u0001\u0001\u0014\u0000\u0001\u0017\u0001\b\u0001\u0018\u0003\u0000\u0001\u0012\u0001\u000b\u0002\u0001\u0001\u0011\u0001\f\u0005\u0000\u0001\u0013\u0001\u0000\u0001\r\u0003\u0000\u0001\u000e\u0001\u0014\u0001\u000f\u0001\u0010\u0005\u0000\u0001\u0015\u0001\u0000\u0001\u0016ﾂ\u0000");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int[] f7575c = j();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int[] f7576d = o();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int[] f7577e = {2, 2, 3, 4, 2, 2, 2, 5, 2, 6, 2, 2, 7, 8, 2, 9, 2, 2, 2, 2, 2, 10, 11, 12, 13, 14, 15, 16, 16, 16, 16, 16, 16, 16, 16, 17, 18, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 4, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 4, 19, 20, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 20, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 5, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 21, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 22, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 23, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 16, 16, 16, 16, 16, 16, 16, 16, -1, -1, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, -1, -1, -1, -1, -1, -1, -1, -1, 24, 25, 26, 27, 28, 29, 30, 31, 32, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 33, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 34, 35, -1, -1, 34, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 36, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 37, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 38, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 39, -1, 39, -1, 39, -1, -1, -1, -1, -1, 39, 39, -1, -1, -1, -1, 39, 39, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 33, -1, 20, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 20, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 35, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 38, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 40, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 41, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 42, -1, 42, -1, 42, -1, -1, -1, -1, -1, 42, 42, -1, -1, -1, -1, 42, 42, -1, -1, -1, -1, -1, -1, -1, -1, -1, 43, -1, 43, -1, 43, -1, -1, -1, -1, -1, 43, 43, -1, -1, -1, -1, 43, 43, -1, -1, -1, -1, -1, -1, -1, -1, -1, 44, -1, 44, -1, 44, -1, -1, -1, -1, -1, 44, 44, -1, -1, -1, -1, 44, 44, -1, -1, -1, -1, -1, -1, -1, -1};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String[] f7578f = {"Unkown internal scanner error", "Error: could not match input", "Error: pushback value was too large"};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int[] f7579g = l();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Reader f7580h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f7581i;
    private int l;
    private int m;
    private int n;
    private int o;
    private int p;
    private int q;
    private int r;
    private boolean t;
    private int j = 0;
    private char[] k = new char[16384];
    private boolean s = true;
    private StringBuilder u = new StringBuilder();

    d(Reader reader) {
        this.f7580h = reader;
    }

    private boolean g() throws IOException {
        int i2;
        int i3 = this.n;
        if (i3 > 0) {
            char[] cArr = this.k;
            System.arraycopy(cArr, i3, cArr, 0, this.o - i3);
            int i4 = this.o;
            int i5 = this.n;
            this.o = i4 - i5;
            this.m -= i5;
            this.l -= i5;
            this.n = 0;
        }
        int i6 = this.m;
        char[] cArr2 = this.k;
        if (i6 >= cArr2.length) {
            char[] cArr3 = new char[i6 * 2];
            System.arraycopy(cArr2, 0, cArr3, 0, cArr2.length);
            this.k = cArr3;
        }
        Reader reader = this.f7580h;
        char[] cArr4 = this.k;
        int i7 = this.o;
        int i8 = reader.read(cArr4, i7, cArr4.length - i7);
        if (i8 > 0) {
            this.o += i8;
            return false;
        }
        if (i8 != 0 || (i2 = this.f7580h.read()) == -1) {
            return true;
        }
        char[] cArr5 = this.k;
        int i9 = this.o;
        this.o = i9 + 1;
        cArr5[i9] = (char) i2;
        return false;
    }

    private void h(int i2) {
        String str;
        try {
            str = f7578f[i2];
        } catch (ArrayIndexOutOfBoundsException unused) {
            str = f7578f[0];
        }
        throw new Error(str);
    }

    private static int i(String str, int i2, int[] iArr) {
        int i3;
        int length = str.length();
        int i4 = 0;
        while (i4 < length) {
            int i5 = i4 + 1;
            int iCharAt = str.charAt(i4);
            int i6 = i5 + 1;
            char cCharAt = str.charAt(i5);
            while (true) {
                i3 = i2 + 1;
                iArr[i2] = cCharAt;
                iCharAt--;
                if (iCharAt <= 0) {
                    break;
                }
                i2 = i3;
            }
            i4 = i6;
            i2 = i3;
        }
        return i2;
    }

    private static int[] j() {
        int[] iArr = new int[45];
        i("\u0002\u0000\u0002\u0001\u0001\u0002\u0001\u0003\u0001\u0004\u0003\u0001\u0001\u0005\u0001\u0006\u0001\u0007\u0001\b\u0001\t\u0001\n\u0001\u000b\u0001\f\u0001\r\u0005\u0000\u0001\f\u0001\u000e\u0001\u000f\u0001\u0010\u0001\u0011\u0001\u0012\u0001\u0013\u0001\u0014\u0001\u0000\u0001\u0015\u0001\u0000\u0001\u0015\u0004\u0000\u0001\u0016\u0001\u0017\u0002\u0000\u0001\u0018", 0, iArr);
        return iArr;
    }

    private static int k(String str, int i2, int[] iArr) {
        int i3;
        int length = str.length();
        int i4 = 0;
        while (i4 < length) {
            int i5 = i4 + 1;
            int iCharAt = str.charAt(i4);
            int i6 = i5 + 1;
            char cCharAt = str.charAt(i5);
            while (true) {
                i3 = i2 + 1;
                iArr[i2] = cCharAt;
                iCharAt--;
                if (iCharAt <= 0) {
                    break;
                }
                i2 = i3;
            }
            i4 = i6;
            i2 = i3;
        }
        return i2;
    }

    private static int[] l() {
        int[] iArr = new int[45];
        k("\u0002\u0000\u0001\t\u0003\u0001\u0001\t\u0003\u0001\u0006\t\u0002\u0001\u0001\t\u0005\u0000\b\t\u0001\u0000\u0001\u0001\u0001\u0000\u0001\u0001\u0004\u0000\u0002\t\u0002\u0000\u0001\t", 0, iArr);
        return iArr;
    }

    private static char[] m(String str) {
        int i2;
        char[] cArr = new char[65536];
        int i3 = 0;
        int i4 = 0;
        while (i3 < 90) {
            int i5 = i3 + 1;
            int iCharAt = str.charAt(i3);
            int i6 = i5 + 1;
            char cCharAt = str.charAt(i5);
            while (true) {
                i2 = i4 + 1;
                cArr[i4] = cCharAt;
                iCharAt--;
                if (iCharAt <= 0) {
                    break;
                }
                i4 = i2;
            }
            i3 = i6;
            i4 = i2;
        }
        return cArr;
    }

    private static int n(String str, int i2, int[] iArr) {
        int length = str.length();
        int i3 = 0;
        while (i3 < length) {
            int i4 = i3 + 1;
            iArr[i2] = (str.charAt(i3) << 16) | str.charAt(i4);
            i2++;
            i3 = i4 + 1;
        }
        return i2;
    }

    private static int[] o() {
        int[] iArr = new int[45];
        n("\u0000\u0000\u0000\u001b\u00006\u0000Q\u0000l\u0000\u0087\u00006\u0000¢\u0000½\u0000Ø\u00006\u00006\u00006\u00006\u00006\u00006\u0000ó\u0000Ď\u00006\u0000ĩ\u0000ń\u0000ş\u0000ź\u0000ƕ\u00006\u00006\u00006\u00006\u00006\u00006\u00006\u00006\u0000ư\u0000ǋ\u0000Ǧ\u0000Ǧ\u0000ȁ\u0000Ȝ\u0000ȷ\u0000ɒ\u00006\u00006\u0000ɭ\u0000ʈ\u00006", 0, iArr);
        return iArr;
    }

    int a() {
        return this.q;
    }

    public final void b(int i2) {
        this.j = i2;
    }

    public final char c(int i2) {
        return this.k[this.n + i2];
    }

    public e d() throws c, IOException {
        byte b2;
        int i2;
        int i3 = this.o;
        char[] cArr = this.k;
        char[] cArr2 = f7574b;
        int[] iArr = f7577e;
        int[] iArr2 = f7576d;
        int[] iArr3 = f7579g;
        while (true) {
            int i4 = this.l;
            this.q += i4 - this.n;
            this.n = i4;
            this.m = i4;
            this.f7581i = f7573a[this.j];
            int i5 = -1;
            int i6 = i4;
            int i7 = -1;
            while (true) {
                if (i4 < i3) {
                    i2 = i4 + 1;
                    b2 = cArr[i4];
                } else {
                    if (!this.t) {
                        this.m = i4;
                        this.l = i6;
                        boolean zG = g();
                        int i8 = this.m;
                        i6 = this.l;
                        char[] cArr3 = this.k;
                        int i9 = this.o;
                        if (zG) {
                            cArr = cArr3;
                            i3 = i9;
                        } else {
                            i2 = i8 + 1;
                            i3 = i9;
                            b2 = cArr3[i8];
                            cArr = cArr3;
                        }
                    }
                    b2 = -1;
                }
                int i10 = iArr[iArr2[this.f7581i] + cArr2[b2]];
                if (i10 != i5) {
                    this.f7581i = i10;
                    int i11 = iArr3[i10];
                    if ((i11 & 1) != 1) {
                        i5 = -1;
                    } else if ((i11 & 8) == 8) {
                        i6 = i2;
                        i7 = i10;
                    } else {
                        i5 = -1;
                        i6 = i2;
                        i7 = i10;
                    }
                    i4 = i2;
                }
            }
            this.l = i6;
            if (i7 >= 0) {
                i7 = f7575c[i7];
            }
            switch (i7) {
                case 1:
                    throw new c(this.q, 0, new Character(c(0)));
                case 2:
                    String strF = f();
                    try {
                        return new e(0, Long.valueOf(strF));
                    } catch (NumberFormatException unused) {
                        return new e(0, new BigInteger(strF));
                    }
                case 3:
                case 25:
                case 26:
                case 27:
                case 28:
                case 29:
                case 30:
                case 31:
                case 32:
                case 33:
                case 34:
                case 35:
                case 36:
                case 37:
                case 38:
                case 39:
                case 40:
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                case 48:
                    break;
                case 4:
                    this.u = null;
                    this.u = new StringBuilder();
                    b(2);
                    break;
                case 5:
                    return new e(1, null);
                case 6:
                    return new e(2, null);
                case 7:
                    return new e(3, null);
                case 8:
                    return new e(4, null);
                case 9:
                    return new e(5, null);
                case 10:
                    return new e(6, null);
                case 11:
                    this.u.append(f());
                    break;
                case 12:
                    this.u.append('\\');
                    break;
                case 13:
                    b(0);
                    return new e(0, this.u.toString());
                case 14:
                    this.u.append('\"');
                    break;
                case 15:
                    this.u.append('/');
                    break;
                case 16:
                    this.u.append('\b');
                    break;
                case 17:
                    this.u.append('\f');
                    break;
                case 18:
                    this.u.append('\n');
                    break;
                case 19:
                    this.u.append('\r');
                    break;
                case 20:
                    this.u.append('\t');
                    break;
                case 21:
                    return new e(0, Double.valueOf(f()));
                case 22:
                    return new e(0, null);
                case 23:
                    return new e(0, Boolean.valueOf(f()));
                case 24:
                    try {
                        this.u.append((char) Integer.parseInt(f().substring(2), 16));
                    } catch (Exception e2) {
                        throw new c(this.q, 2, e2);
                    }
                    break;
                default:
                    if (b2 == -1 && this.n == this.m) {
                        this.t = true;
                        return null;
                    }
                    h(1);
                    break;
            }
        }
    }

    public final void e(Reader reader) {
        this.f7580h = reader;
        this.s = true;
        this.t = false;
        this.n = 0;
        this.o = 0;
        this.l = 0;
        this.m = 0;
        this.r = 0;
        this.q = 0;
        this.p = 0;
        this.j = 0;
    }

    public final String f() {
        char[] cArr = this.k;
        int i2 = this.n;
        return new String(cArr, i2, this.l - i2);
    }
}
