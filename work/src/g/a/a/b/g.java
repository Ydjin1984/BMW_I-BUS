package g.a.a.b;

import java.util.Objects;
import java.util.Random;

/* JADX INFO: compiled from: StandardEncrypter.java */
/* JADX INFO: loaded from: classes.dex */
public class g implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private g.a.a.b.h.b f7383a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private byte[] f7384b;

    public g(char[] cArr, int i2) throws g.a.a.c.a {
        if (cArr == null || cArr.length <= 0) {
            throw new g.a.a.c.a("input password is null or empty in standard encrpyter constructor");
        }
        this.f7383a = new g.a.a.b.h.b();
        this.f7384b = new byte[12];
        f(cArr, i2);
    }

    private void f(char[] cArr, int i2) throws g.a.a.c.a {
        if (cArr == null || cArr.length <= 0) {
            throw new g.a.a.c.a("input password is null or empty, cannot initialize standard encrypter");
        }
        this.f7383a.c(cArr);
        this.f7384b = d(12);
        this.f7383a.c(cArr);
        byte[] bArr = this.f7384b;
        bArr[11] = (byte) (i2 >>> 24);
        bArr[10] = (byte) (i2 >>> 16);
        if (bArr.length < 12) {
            throw new g.a.a.c.a("invalid header bytes generated, cannot perform standard encryption");
        }
        c(bArr);
    }

    @Override // g.a.a.b.d
    public int a(byte[] bArr, int i2, int i3) throws g.a.a.c.a {
        if (i3 < 0) {
            throw new g.a.a.c.a("invalid length specified to decrpyt data");
        }
        for (int i4 = i2; i4 < i2 + i3; i4++) {
            try {
                bArr[i4] = b(bArr[i4]);
            } catch (Exception e2) {
                throw new g.a.a.c.a(e2);
            }
        }
        return i3;
    }

    protected byte b(byte b2) {
        byte b3 = (byte) ((this.f7383a.b() & 255) ^ b2);
        this.f7383a.d(b2);
        return b3;
    }

    public int c(byte[] bArr) {
        Objects.requireNonNull(bArr);
        return a(bArr, 0, bArr.length);
    }

    protected byte[] d(int i2) throws g.a.a.c.a {
        if (i2 <= 0) {
            throw new g.a.a.c.a("size is either 0 or less than 0, cannot generate header for standard encryptor");
        }
        byte[] bArr = new byte[i2];
        Random random = new Random();
        for (int i3 = 0; i3 < i2; i3++) {
            bArr[i3] = b((byte) random.nextInt(256));
        }
        return bArr;
    }

    public byte[] e() {
        return this.f7384b;
    }
}
