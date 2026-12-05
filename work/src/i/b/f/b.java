package i.b.f;

import i.b.j.h;
import java.io.IOException;
import java.security.Key;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.interfaces.ECKey;
import java.security.interfaces.ECPrivateKey;
import java.security.interfaces.ECPublicKey;

/* JADX INFO: compiled from: EcdsaUsingShaAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends i.b.f.a implements e {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f7650g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f7651h;

    /* JADX INFO: compiled from: EcdsaUsingShaAlgorithm.java */
    public static class a extends b {
        public a() {
            super("ES256", "SHA256withECDSA", "P-256", 64);
        }
    }

    /* JADX INFO: renamed from: i.b.f.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: EcdsaUsingShaAlgorithm.java */
    public static class C0195b extends b {
        public C0195b() {
            super("ES384", "SHA384withECDSA", "P-384", 96);
        }
    }

    /* JADX INFO: compiled from: EcdsaUsingShaAlgorithm.java */
    public static class c extends b {
        public c() {
            super("ES512", "SHA512withECDSA", "P-521", 132);
        }
    }

    public b(String str, String str2, String str3, int i2) {
        super(str, str2, "EC");
        this.f7650g = str3;
        this.f7651h = i2;
    }

    public static byte[] t(byte[] bArr) throws IOException {
        byte[] bArr2;
        int length = bArr.length / 2;
        int i2 = length;
        while (i2 > 0 && bArr[length - i2] == 0) {
            i2--;
        }
        int i3 = length - i2;
        int i4 = bArr[i3] < 0 ? i2 + 1 : i2;
        int i5 = length;
        while (i5 > 0 && bArr[(length * 2) - i5] == 0) {
            i5--;
        }
        int i6 = (length * 2) - i5;
        int i7 = bArr[i6] < 0 ? i5 + 1 : i5;
        int i8 = i4 + 2 + 2 + i7;
        if (i8 > 255) {
            throw new IOException("Invalid format of ECDSA signature");
        }
        int i9 = 1;
        if (i8 < 128) {
            bArr2 = new byte[i4 + 4 + 2 + i7];
        } else {
            bArr2 = new byte[i4 + 5 + 2 + i7];
            bArr2[1] = -127;
            i9 = 2;
        }
        bArr2[0] = 48;
        int i10 = i9 + 1;
        bArr2[i9] = (byte) i8;
        int i11 = i10 + 1;
        bArr2[i10] = 2;
        bArr2[i11] = (byte) i4;
        int i12 = i11 + 1 + i4;
        System.arraycopy(bArr, i3, bArr2, i12 - i2, i2);
        int i13 = i12 + 1;
        bArr2[i12] = 2;
        bArr2[i13] = (byte) i7;
        System.arraycopy(bArr, i6, bArr2, ((i13 + 1) + i7) - i5, i5);
        return bArr2;
    }

    public static byte[] u(byte[] bArr, int i2) throws IOException {
        int i3;
        if (bArr.length < 8 || bArr[0] != 48) {
            throw new IOException("Invalid format of ECDSA signature");
        }
        if (bArr[1] > 0) {
            i3 = 2;
        } else {
            if (bArr[1] != -127) {
                throw new IOException("Invalid format of ECDSA signature");
            }
            i3 = 3;
        }
        int i4 = bArr[i3 + 1];
        int i5 = i4;
        while (i5 > 0 && bArr[((i3 + 2) + i4) - i5] == 0) {
            i5--;
        }
        int i6 = i3 + 2 + i4;
        int i7 = bArr[i6 + 1];
        int i8 = i7;
        while (i8 > 0 && bArr[((i6 + 2) + i7) - i8] == 0) {
            i8--;
        }
        int iMax = Math.max(Math.max(i5, i8), i2 / 2);
        int i9 = i3 - 1;
        if ((bArr[i9] & 255) != bArr.length - i3 || (bArr[i9] & 255) != i4 + 2 + 2 + i7 || bArr[i3] != 2 || bArr[i6] != 2) {
            throw new IOException("Invalid format of ECDSA signature");
        }
        int i10 = iMax * 2;
        byte[] bArr2 = new byte[i10];
        System.arraycopy(bArr, i6 - i5, bArr2, iMax - i5, i5);
        System.arraycopy(bArr, ((i6 + 2) + i7) - i8, bArr2, i10 - i8, i8);
        return bArr2;
    }

    private void w(ECKey eCKey) throws i.b.j.g {
        String strB = i.b.i.d.b(eCKey.getParams().getCurve());
        if (v().equals(strB)) {
            return;
        }
        throw new i.b.j.g(a() + "/" + g() + " expects a key using " + v() + " but was " + strB);
    }

    @Override // i.b.f.a, i.b.f.e
    public boolean b(byte[] bArr, Key key, byte[] bArr2) throws h {
        try {
            return super.b(t(bArr), key, bArr2);
        } catch (IOException e2) {
            throw new h("Unable to convert R and S as a concatenated byte array to DER encoding.", e2);
        }
    }

    @Override // i.b.f.a, i.b.f.e
    public byte[] d(Key key, byte[] bArr) throws h {
        try {
            return u(super.d(key, bArr), this.f7651h);
        } catch (IOException e2) {
            throw new h("Unable to convert DER encoding to R and S as a concatenated byte array.", e2);
        }
    }

    @Override // i.b.f.a
    public void r(PrivateKey privateKey) throws i.b.j.g {
        w((ECPrivateKey) privateKey);
    }

    @Override // i.b.f.a
    public void s(PublicKey publicKey) throws i.b.j.g {
        w((ECPublicKey) publicKey);
    }

    public String v() {
        return this.f7650g;
    }
}
