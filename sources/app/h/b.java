package h;

import e.t.d.i;

/* JADX INFO: compiled from: -Util.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b {
    public static final boolean a(byte[] bArr, int i2, byte[] bArr2, int i3, int i4) {
        i.g(bArr, "a");
        i.g(bArr2, "b");
        for (int i5 = 0; i5 < i4; i5++) {
            if (bArr[i5 + i2] != bArr2[i5 + i3]) {
                return false;
            }
        }
        return true;
    }

    public static final void b(long j, long j2, long j3) {
        if ((j2 | j3) < 0 || j2 > j || j - j2 < j3) {
            throw new ArrayIndexOutOfBoundsException("size=" + j + " offset=" + j2 + " byteCount=" + j3);
        }
    }
}
