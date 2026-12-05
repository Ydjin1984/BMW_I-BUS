package i.b.a.c.a.a.a.a;

import i.b.j.j;

/* JADX INFO: compiled from: Base64.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends b {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    static final byte[] f7548f = {13, 10};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f7549g = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 43, 47};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f7550h = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 45, 95};

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final byte[] f7551i = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 62, -1, 62, -1, 63, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, -1, -1, -1, -1, -1, -1, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, -1, -1, -1, -1, 63, -1, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51};
    private final byte[] j;
    private final byte[] k;
    private final byte[] l;
    private final int m;
    private final int n;

    public a() {
        this(0);
    }

    @Override // i.b.a.c.a.a.a.a.b
    void c(byte[] bArr, int i2, int i3, b.a aVar) {
        byte b2;
        if (aVar.f7562f) {
            return;
        }
        if (i3 < 0) {
            aVar.f7562f = true;
        }
        int i4 = 0;
        while (i4 < i3) {
            byte[] bArrI = i(this.m, aVar);
            int i5 = i2 + 1;
            byte b3 = bArr[i2];
            if (b3 == 61) {
                aVar.f7562f = true;
                break;
            }
            if (b3 >= 0) {
                byte[] bArr2 = f7551i;
                if (b3 < bArr2.length && (b2 = bArr2[b3]) >= 0) {
                    int i6 = (aVar.f7564h + 1) % 4;
                    aVar.f7564h = i6;
                    int i7 = (aVar.f7557a << 6) + b2;
                    aVar.f7557a = i7;
                    if (i6 == 0) {
                        int i8 = aVar.f7560d;
                        int i9 = i8 + 1;
                        aVar.f7560d = i9;
                        bArrI[i8] = (byte) ((i7 >> 16) & 255);
                        int i10 = i9 + 1;
                        aVar.f7560d = i10;
                        bArrI[i9] = (byte) ((i7 >> 8) & 255);
                        aVar.f7560d = i10 + 1;
                        bArrI[i10] = (byte) (i7 & 255);
                    }
                }
            }
            i4++;
            i2 = i5;
        }
        if (!aVar.f7562f || aVar.f7564h == 0) {
            return;
        }
        byte[] bArrI2 = i(this.m, aVar);
        int i11 = aVar.f7564h;
        if (i11 != 1) {
            if (i11 == 2) {
                int i12 = aVar.f7557a >> 4;
                aVar.f7557a = i12;
                int i13 = aVar.f7560d;
                aVar.f7560d = i13 + 1;
                bArrI2[i13] = (byte) (i12 & 255);
                return;
            }
            if (i11 != 3) {
                throw new IllegalStateException("Impossible modulus " + aVar.f7564h);
            }
            int i14 = aVar.f7557a >> 2;
            aVar.f7557a = i14;
            int i15 = aVar.f7560d;
            int i16 = i15 + 1;
            aVar.f7560d = i16;
            bArrI2[i15] = (byte) ((i14 >> 8) & 255);
            aVar.f7560d = i16 + 1;
            bArrI2[i16] = (byte) (i14 & 255);
        }
    }

    @Override // i.b.a.c.a.a.a.a.b
    void f(byte[] bArr, int i2, int i3, b.a aVar) {
        if (aVar.f7562f) {
            return;
        }
        if (i3 >= 0) {
            int i4 = 0;
            while (i4 < i3) {
                byte[] bArrI = i(this.n, aVar);
                int i5 = (aVar.f7564h + 1) % 3;
                aVar.f7564h = i5;
                int i6 = i2 + 1;
                int i7 = bArr[i2];
                if (i7 < 0) {
                    i7 += 256;
                }
                int i8 = (aVar.f7557a << 8) + i7;
                aVar.f7557a = i8;
                if (i5 == 0) {
                    int i9 = aVar.f7560d;
                    int i10 = i9 + 1;
                    aVar.f7560d = i10;
                    byte[] bArr2 = this.j;
                    bArrI[i9] = bArr2[(i8 >> 18) & 63];
                    int i11 = i10 + 1;
                    aVar.f7560d = i11;
                    bArrI[i10] = bArr2[(i8 >> 12) & 63];
                    int i12 = i11 + 1;
                    aVar.f7560d = i12;
                    bArrI[i11] = bArr2[(i8 >> 6) & 63];
                    int i13 = i12 + 1;
                    aVar.f7560d = i13;
                    bArrI[i12] = bArr2[i8 & 63];
                    int i14 = aVar.f7563g + 4;
                    aVar.f7563g = i14;
                    int i15 = this.f7555d;
                    if (i15 > 0 && i15 <= i14) {
                        byte[] bArr3 = this.l;
                        System.arraycopy(bArr3, 0, bArrI, i13, bArr3.length);
                        aVar.f7560d += this.l.length;
                        aVar.f7563g = 0;
                    }
                }
                i4++;
                i2 = i6;
            }
            return;
        }
        aVar.f7562f = true;
        if (aVar.f7564h == 0 && this.f7555d == 0) {
            return;
        }
        byte[] bArrI2 = i(this.n, aVar);
        int i16 = aVar.f7560d;
        int i17 = aVar.f7564h;
        if (i17 != 0) {
            if (i17 == 1) {
                int i18 = i16 + 1;
                aVar.f7560d = i18;
                byte[] bArr4 = this.j;
                int i19 = aVar.f7557a;
                bArrI2[i16] = bArr4[(i19 >> 2) & 63];
                int i20 = i18 + 1;
                aVar.f7560d = i20;
                bArrI2[i18] = bArr4[(i19 << 4) & 63];
                if (bArr4 == f7549g) {
                    int i21 = i20 + 1;
                    aVar.f7560d = i21;
                    bArrI2[i20] = 61;
                    aVar.f7560d = i21 + 1;
                    bArrI2[i21] = 61;
                }
            } else {
                if (i17 != 2) {
                    throw new IllegalStateException("Impossible modulus " + aVar.f7564h);
                }
                int i22 = i16 + 1;
                aVar.f7560d = i22;
                byte[] bArr5 = this.j;
                int i23 = aVar.f7557a;
                bArrI2[i16] = bArr5[(i23 >> 10) & 63];
                int i24 = i22 + 1;
                aVar.f7560d = i24;
                bArrI2[i22] = bArr5[(i23 >> 4) & 63];
                int i25 = i24 + 1;
                aVar.f7560d = i25;
                bArrI2[i24] = bArr5[(i23 << 2) & 63];
                if (bArr5 == f7549g) {
                    aVar.f7560d = i25 + 1;
                    bArrI2[i25] = 61;
                }
            }
        }
        int i26 = aVar.f7563g;
        int i27 = aVar.f7560d;
        int i28 = i26 + (i27 - i16);
        aVar.f7563g = i28;
        if (this.f7555d <= 0 || i28 <= 0) {
            return;
        }
        byte[] bArr6 = this.l;
        System.arraycopy(bArr6, 0, bArrI2, i27, bArr6.length);
        aVar.f7560d += this.l.length;
    }

    @Override // i.b.a.c.a.a.a.a.b
    protected boolean k(byte b2) {
        if (b2 >= 0) {
            byte[] bArr = this.k;
            if (b2 < bArr.length && bArr[b2] != -1) {
                return true;
            }
        }
        return false;
    }

    public a(int i2) {
        this(i2, f7548f);
    }

    public a(int i2, byte[] bArr) {
        this(i2, bArr, false);
    }

    public a(int i2, byte[] bArr, boolean z) {
        super(3, 4, i2, bArr == null ? 0 : bArr.length);
        this.k = f7551i;
        if (bArr != null) {
            if (b(bArr)) {
                throw new IllegalArgumentException("lineSeparator must not contain base64 characters: [" + j.f(bArr) + "]");
            }
            if (i2 > 0) {
                this.n = bArr.length + 4;
                byte[] bArr2 = new byte[bArr.length];
                this.l = bArr2;
                System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
            } else {
                this.n = 4;
                this.l = null;
            }
        } else {
            this.n = 4;
            this.l = null;
        }
        this.m = this.n - 1;
        this.j = z ? f7550h : f7549g;
    }
}
