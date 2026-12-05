package h.h;

import e.l;
import e.t.d.i;
import e.y.o;
import h.b;
import h.d;
import java.util.Arrays;

/* JADX INFO: compiled from: ByteString.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final char[] f7544a = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final d f7545b = d.f7527c.a(new byte[0]);

    /* JADX WARN: Code duplicated, block: B:138:0x012d  */
    /* JADX WARN: Code duplicated, block: B:141:0x0133  */
    /* JADX WARN: Code duplicated, block: B:143:0x0137  */
    /* JADX WARN: Code duplicated, block: B:144:0x0139  */
    /* JADX WARN: Code duplicated, block: B:209:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:212:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:214:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:215:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:228:0x0068 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:235:0x00b5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:243:0x0132 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:254:0x01c6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x0066 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x0069 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:45:0x006b  */
    /* JADX WARN: Code duplicated, block: B:46:0x006d  */
    /* JADX WARN: Code duplicated, block: B:81:0x00b3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:83:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:85:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:86:0x00bc  */
    private static final int a(byte[] bArr, int i2) {
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int length = bArr.length;
        int i8 = 0;
        int i9 = 0;
        int i10 = 0;
        while (i8 < length) {
            byte b2 = bArr[i8];
            if (b2 >= 0) {
                int i11 = i10 + 1;
                if (i10 == i2) {
                    return i9;
                }
                if (b2 != 10 && b2 != 13) {
                    if (!((b2 >= 0 && 31 >= b2) || (127 <= b2 && 159 >= b2))) {
                    }
                    return -1;
                }
                if (b2 == 65533) {
                    return -1;
                }
                i9 += b2 < 65536 ? 1 : 2;
                i8++;
                while (true) {
                    i10 = i11;
                    if (i8 >= length || bArr[i8] < 0) {
                        break;
                    }
                    int i12 = i8 + 1;
                    byte b3 = bArr[i8];
                    i11 = i10 + 1;
                    if (i10 == i2) {
                        return i9;
                    }
                    if (b3 != 10 && b3 != 13) {
                        if (!((b3 >= 0 && 31 >= b3) || (127 <= b3 && 159 >= b3))) {
                            if (b3 == 65533) {
                                if (b3 < 65536) {
                                    i3 = 1;
                                } else {
                                    i3 = 2;
                                }
                                i9 += i3;
                                i8 = i12;
                            }
                        }
                    } else if (b3 == 65533) {
                        if (b3 < 65536) {
                            i3 = 1;
                        } else {
                            i3 = 2;
                        }
                        i9 += i3;
                        i8 = i12;
                    }
                    return -1;
                }
            }
            if ((b2 >> 5) == -2) {
                int i13 = i8 + 1;
                if (length <= i13) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                byte b4 = bArr[i8];
                byte b5 = bArr[i13];
                if (!((b5 & 192) == 128)) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                int i14 = (b5 ^ 3968) ^ (b4 << 6);
                if (i14 < 128) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                i4 = i10 + 1;
                if (i10 == i2) {
                    return i9;
                }
                if (i14 != 10 && i14 != 13) {
                    if (!((i14 >= 0 && 31 >= i14) || (127 <= i14 && 159 >= i14))) {
                        if (i14 == 65533) {
                            if (i14 < 65536) {
                                i7 = 1;
                            } else {
                                i7 = 2;
                            }
                            i9 += i7;
                            i8 += 2;
                        }
                    }
                } else if (i14 == 65533) {
                    if (i14 < 65536) {
                        i7 = 1;
                    } else {
                        i7 = 2;
                    }
                    i9 += i7;
                    i8 += 2;
                }
                return -1;
            }
            if ((b2 >> 4) == -2) {
                int i15 = i8 + 2;
                if (length <= i15) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                byte b6 = bArr[i8];
                byte b7 = bArr[i8 + 1];
                if (!((b7 & 192) == 128)) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                byte b8 = bArr[i15];
                if (!((b8 & 192) == 128)) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                int i16 = ((b8 ^ (-123008)) ^ (b7 << 6)) ^ (b6 << 12);
                if (i16 < 2048) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                if (55296 <= i16 && 57343 >= i16) {
                    if (i10 == i2) {
                        return i9;
                    }
                    return -1;
                }
                i4 = i10 + 1;
                if (i10 == i2) {
                    return i9;
                }
                if (i16 != 10 && i16 != 13) {
                    if (!((i16 >= 0 && 31 >= i16) || (127 <= i16 && 159 >= i16))) {
                        if (i16 == 65533) {
                            if (i16 < 65536) {
                                i6 = 1;
                            } else {
                                i6 = 2;
                            }
                            i9 += i6;
                            i8 += 3;
                        }
                    }
                } else if (i16 == 65533) {
                    if (i16 < 65536) {
                        i6 = 1;
                    } else {
                        i6 = 2;
                    }
                    i9 += i6;
                    i8 += 3;
                }
                return -1;
            }
            if ((b2 >> 3) != -2) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            int i17 = i8 + 3;
            if (length <= i17) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            byte b9 = bArr[i8];
            byte b10 = bArr[i8 + 1];
            if (!((b10 & 192) == 128)) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            byte b11 = bArr[i8 + 2];
            if (!((b11 & 192) == 128)) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            byte b12 = bArr[i17];
            if (!((b12 & 192) == 128)) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            int i18 = (((b12 ^ 3678080) ^ (b11 << 6)) ^ (b10 << 12)) ^ (b9 << 18);
            if (i18 > 1114111) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            if (55296 <= i18 && 57343 >= i18) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            if (i18 < 65536) {
                if (i10 == i2) {
                    return i9;
                }
                return -1;
            }
            i4 = i10 + 1;
            if (i10 == i2) {
                return i9;
            }
            if (i18 != 10 && i18 != 13) {
                if (!((i18 >= 0 && 31 >= i18) || (127 <= i18 && 159 >= i18))) {
                    if (i18 == 65533) {
                        if (i18 < 65536) {
                            i5 = 1;
                        } else {
                            i5 = 2;
                        }
                        i9 += i5;
                        i8 += 4;
                    }
                }
            } else if (i18 == 65533) {
                if (i18 < 65536) {
                    i5 = 1;
                } else {
                    i5 = 2;
                }
                i9 += i5;
                i8 += 4;
            }
            return -1;
            i10 = i4;
        }
        return i9;
    }

    public static final int b(d dVar, d dVar2) {
        i.g(dVar, "$receiver");
        i.g(dVar2, "other");
        int iN = dVar.n();
        int iN2 = dVar2.n();
        int iMin = Math.min(iN, iN2);
        for (int i2 = 0; i2 < iMin; i2++) {
            int iC = dVar.c(i2) & 255;
            int iC2 = dVar2.c(i2) & 255;
            if (iC != iC2) {
                return iC < iC2 ? -1 : 1;
            }
        }
        if (iN == iN2) {
            return 0;
        }
        return iN < iN2 ? -1 : 1;
    }

    public static final boolean c(d dVar, Object obj) {
        i.g(dVar, "$receiver");
        if (obj == dVar) {
            return true;
        }
        if (obj instanceof d) {
            d dVar2 = (d) obj;
            if (dVar2.n() == dVar.d().length && dVar2.k(0, dVar.d(), 0, dVar.d().length)) {
                return true;
            }
        }
        return false;
    }

    public static final byte d(d dVar, int i2) {
        i.g(dVar, "$receiver");
        return dVar.d()[i2];
    }

    public static final int e(d dVar) {
        i.g(dVar, "$receiver");
        return dVar.d().length;
    }

    public static final int f(d dVar) {
        i.g(dVar, "$receiver");
        int iF = dVar.f();
        if (iF != 0) {
            return iF;
        }
        dVar.l(Arrays.hashCode(dVar.d()));
        return dVar.f();
    }

    public static final String g(d dVar) {
        i.g(dVar, "$receiver");
        char[] cArr = new char[dVar.d().length * 2];
        int i2 = 0;
        for (byte b2 : dVar.d()) {
            int i3 = i2 + 1;
            char[] cArr2 = f7544a;
            cArr[i2] = cArr2[(b2 >> 4) & 15];
            i2 = i3 + 1;
            cArr[i3] = cArr2[b2 & 15];
        }
        return new String(cArr);
    }

    public static final d h(byte[] bArr) {
        i.g(bArr, "data");
        byte[] bArrCopyOf = Arrays.copyOf(bArr, bArr.length);
        i.b(bArrCopyOf, "java.util.Arrays.copyOf(this, size)");
        return new d(bArrCopyOf);
    }

    public static final boolean i(d dVar, int i2, byte[] bArr, int i3, int i4) {
        i.g(dVar, "$receiver");
        i.g(bArr, "other");
        return i2 >= 0 && i2 <= dVar.d().length - i4 && i3 >= 0 && i3 <= bArr.length - i4 && b.a(dVar.d(), i2, bArr, i3, i4);
    }

    public static final d j(d dVar, int i2, int i3) {
        i.g(dVar, "$receiver");
        if (!(i2 >= 0)) {
            throw new IllegalArgumentException("beginIndex < 0".toString());
        }
        if (!(i3 <= dVar.d().length)) {
            throw new IllegalArgumentException(("endIndex > length(" + dVar.d().length + ')').toString());
        }
        int i4 = i3 - i2;
        if (!(i4 >= 0)) {
            throw new IllegalArgumentException("endIndex < beginIndex".toString());
        }
        if (i2 == 0 && i3 == dVar.d().length) {
            return dVar;
        }
        byte[] bArr = new byte[i4];
        h.a.a(dVar.d(), i2, bArr, 0, i4);
        return new d(bArr);
    }

    public static final String k(d dVar) {
        i.g(dVar, "$receiver");
        if (dVar.d().length == 0) {
            return "[size=0]";
        }
        int iA = a(dVar.d(), 64);
        if (iA == -1) {
            if (dVar.d().length <= 64) {
                return "[hex=" + dVar.i() + ']';
            }
            return "[size=" + dVar.d().length + " hex=" + j(dVar, 0, 64).i() + "…]";
        }
        String strO = dVar.o();
        if (strO == null) {
            throw new l("null cannot be cast to non-null type java.lang.String");
        }
        String strSubstring = strO.substring(0, iA);
        i.b(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        String strH = o.h(o.h(o.h(strSubstring, "\\", "\\\\", false, 4, null), "\n", "\\n", false, 4, null), "\r", "\\r", false, 4, null);
        if (iA >= strO.length()) {
            return "[text=" + strH + ']';
        }
        return "[size=" + dVar.d().length + " text=" + strH + "…]";
    }

    public static final String l(d dVar) {
        i.g(dVar, "$receiver");
        String strH = dVar.h();
        if (strH != null) {
            return strH;
        }
        String strB = h.a.b(dVar.d());
        dVar.m(strB);
        return strB;
    }

    public static final d m() {
        return f7545b;
    }
}
