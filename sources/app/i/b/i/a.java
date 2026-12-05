package i.b.i;

import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: AesKey.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends SecretKeySpec {
    public a(byte[] bArr) {
        super(bArr, "AES");
    }

    public String toString() {
        return i.b.j.b.a(getEncoded().length) + " bit AES key";
    }
}
