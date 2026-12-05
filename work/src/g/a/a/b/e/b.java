package g.a.a.b.e;

import java.util.Objects;

/* JADX INFO: compiled from: PBKDF2Engine.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected c f7373a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected d f7374b = null;

    public b(c cVar) {
        this.f7373a = cVar;
    }

    protected void a(byte[] bArr, int i2, int i3) {
        bArr[i2 + 0] = (byte) (i3 / 16777216);
        bArr[i2 + 1] = (byte) (i3 / 65536);
        bArr[i2 + 2] = (byte) (i3 / 256);
        bArr[i2 + 3] = (byte) i3;
    }

    protected byte[] b(d dVar, byte[] bArr, int i2, int i3) {
        byte[] bArr2 = bArr == null ? new byte[0] : bArr;
        int iB = dVar.b();
        int iE = e(i3, iB);
        int i4 = i3 - ((iE - 1) * iB);
        byte[] bArr3 = new byte[iE * iB];
        int i5 = 0;
        for (int i6 = 1; i6 <= iE; i6++) {
            c(bArr3, i5, dVar, bArr2, i2, i6);
            i5 += iB;
        }
        if (i4 >= iB) {
            return bArr3;
        }
        byte[] bArr4 = new byte[i3];
        System.arraycopy(bArr3, 0, bArr4, 0, i3);
        return bArr4;
    }

    protected void c(byte[] bArr, int i2, d dVar, byte[] bArr2, int i3, int i4) {
        int iB = dVar.b();
        byte[] bArr3 = new byte[iB];
        byte[] bArrA = new byte[bArr2.length + 4];
        System.arraycopy(bArr2, 0, bArrA, 0, bArr2.length);
        a(bArrA, bArr2.length, i4);
        for (int i5 = 0; i5 < i3; i5++) {
            bArrA = dVar.a(bArrA);
            g(bArr3, bArrA);
        }
        System.arraycopy(bArr3, 0, bArr, i2, iB);
    }

    protected void d(byte[] bArr) {
        if (this.f7374b == null) {
            this.f7374b = new a(this.f7373a.a());
        }
        this.f7374b.c(bArr);
    }

    protected int e(int i2, int i3) {
        return (i2 / i3) + (i2 % i3 > 0 ? 1 : 0);
    }

    public byte[] f(char[] cArr, int i2) {
        Objects.requireNonNull(cArr);
        d(g.a.a.h.d.c(cArr));
        if (i2 == 0) {
            i2 = this.f7374b.b();
        }
        return b(this.f7374b, this.f7373a.c(), this.f7373a.b(), i2);
    }

    protected void g(byte[] bArr, byte[] bArr2) {
        for (int i2 = 0; i2 < bArr.length; i2++) {
            bArr[i2] = (byte) (bArr[i2] ^ bArr2[i2]);
        }
    }
}
