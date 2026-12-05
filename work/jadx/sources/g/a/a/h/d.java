package g.a.a.h;

import java.io.DataInput;
import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: Raw.java */
/* JADX INFO: loaded from: classes.dex */
public class d {
    public static byte a(int[] iArr) throws g.a.a.c.a {
        if (iArr == null) {
            throw new g.a.a.c.a("bit array is null, cannot calculate byte from bits");
        }
        if (iArr.length != 8) {
            throw new g.a.a.c.a("invalid bit array length, cannot calculate byte");
        }
        if (!b(iArr)) {
            throw new g.a.a.c.a("invalid bits provided, bits contain other values than 0 or 1");
        }
        int i2 = 0;
        for (int i3 = 0; i3 < iArr.length; i3++) {
            double d2 = i2;
            double dPow = Math.pow(2.0d, i3);
            double d3 = iArr[i3];
            Double.isNaN(d3);
            Double.isNaN(d2);
            i2 = (int) (d2 + (dPow * d3));
        }
        return (byte) i2;
    }

    private static boolean b(int[] iArr) {
        for (int i2 = 0; i2 < iArr.length; i2++) {
            if (iArr[i2] != 0 && iArr[i2] != 1) {
                return false;
            }
        }
        return true;
    }

    public static byte[] c(char[] cArr) {
        Objects.requireNonNull(cArr);
        byte[] bArr = new byte[cArr.length];
        for (int i2 = 0; i2 < cArr.length; i2++) {
            bArr[i2] = (byte) cArr[i2];
        }
        return bArr;
    }

    public static void d(byte[] bArr, int i2, int i3) {
        bArr[0] = (byte) i2;
        bArr[1] = (byte) (i2 >> 8);
        bArr[2] = (byte) (i2 >> 16);
        bArr[3] = (byte) (i2 >> 24);
        bArr[4] = 0;
        bArr[5] = 0;
        bArr[6] = 0;
        bArr[7] = 0;
        bArr[8] = 0;
        bArr[9] = 0;
        bArr[10] = 0;
        bArr[11] = 0;
        bArr[12] = 0;
        bArr[13] = 0;
        bArr[14] = 0;
        bArr[15] = 0;
    }

    public static int e(byte[] bArr, int i2) {
        return ((((bArr[i2 + 3] & 255) << 8) | (bArr[i2 + 2] & 255)) << 16) | (bArr[i2] & 255) | ((bArr[i2 + 1] & 255) << 8);
    }

    public static int f(DataInput dataInput, byte[] bArr) throws g.a.a.c.a {
        try {
            dataInput.readFully(bArr, 0, 4);
            return (bArr[0] & 255) | ((bArr[1] & 255) << 8) | ((((bArr[3] & 255) << 8) | (bArr[2] & 255)) << 16);
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    public static long g(byte[] bArr, int i2) {
        return ((long) (bArr[i2] & 255)) | ((((((((((((((((long) (bArr[i2 + 7] & 255)) | 0) << 8) | ((long) (bArr[i2 + 6] & 255))) << 8) | ((long) (bArr[i2 + 5] & 255))) << 8) | ((long) (bArr[i2 + 4] & 255))) << 8) | ((long) (bArr[i2 + 3] & 255))) << 8) | ((long) (bArr[i2 + 2] & 255))) << 8) | ((long) (bArr[i2 + 1] & 255))) << 8);
    }

    public static final short h(byte[] bArr, int i2) {
        return (short) ((bArr[i2 + 1] & 255) | ((short) (((short) ((bArr[i2] & 255) | 0)) << 8)));
    }

    public static int i(byte[] bArr, int i2) {
        return ((bArr[i2 + 1] & 255) << 8) | (bArr[i2] & 255);
    }

    public static final void j(byte[] bArr, int i2, int i3) {
        bArr[i2 + 3] = (byte) (i3 >>> 24);
        bArr[i2 + 2] = (byte) (i3 >>> 16);
        bArr[i2 + 1] = (byte) (i3 >>> 8);
        bArr[i2] = (byte) (i3 & 255);
    }

    public static void k(byte[] bArr, int i2, long j) {
        bArr[i2 + 7] = (byte) (j >>> 56);
        bArr[i2 + 6] = (byte) (j >>> 48);
        bArr[i2 + 5] = (byte) (j >>> 40);
        bArr[i2 + 4] = (byte) (j >>> 32);
        bArr[i2 + 3] = (byte) (j >>> 24);
        bArr[i2 + 2] = (byte) (j >>> 16);
        bArr[i2 + 1] = (byte) (j >>> 8);
        bArr[i2] = (byte) (j & 255);
    }

    public static final void l(byte[] bArr, int i2, short s) {
        bArr[i2 + 1] = (byte) (s >>> 8);
        bArr[i2] = (byte) (s & 255);
    }
}
