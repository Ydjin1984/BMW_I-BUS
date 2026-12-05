package i.b.i;

import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: HmacKey.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends SecretKeySpec {
    public e(byte[] bArr) {
        super(bArr, "HMAC");
    }
}
