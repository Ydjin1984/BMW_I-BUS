package i.b.j;

import java.io.ByteArrayOutputStream;
import java.io.IOException;

/* JADX INFO: compiled from: ByteUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f7677a = new byte[0];

    public static int a(int i2) {
        return i2 * 8;
    }

    public static int b(byte[] bArr) {
        return a(bArr.length);
    }

    public static int c(int i2) {
        return i2 / 8;
    }

    public static byte[] d(byte[]... bArr) {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            for (byte[] bArr2 : bArr) {
                byteArrayOutputStream.write(bArr2);
            }
            return byteArrayOutputStream.toByteArray();
        } catch (IOException e2) {
            throw new IllegalStateException("IOEx from ByteArrayOutputStream?!", e2);
        }
    }

    public static byte[] e(int i2) {
        return new c().a(i2);
    }

    public static boolean f(byte[] bArr, byte[] bArr2) {
        if (bArr == null) {
            bArr = f7677a;
        }
        if (bArr2 == null) {
            bArr2 = f7677a;
        }
        int iMin = Math.min(bArr.length, bArr2.length);
        int iMax = Math.max(bArr.length, bArr2.length);
        int i2 = 0;
        for (int i3 = 0; i3 < iMin; i3++) {
            i2 |= bArr[i3] ^ bArr2[i3];
        }
        return i2 == 0 && iMin == iMax;
    }

    public static byte[] g(byte[] bArr, int i2, int i3) {
        byte[] bArr2 = new byte[i3];
        System.arraycopy(bArr, i2, bArr2, 0, i3);
        return bArr2;
    }
}
