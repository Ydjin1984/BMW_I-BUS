package g.a.a.b.e;

import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: MacBasedPRF.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Mac f7370a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int f7371b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected String f7372c;

    public a(String str) {
        this.f7372c = str;
        try {
            Mac mac = Mac.getInstance(str);
            this.f7370a = mac;
            this.f7371b = mac.getMacLength();
        } catch (NoSuchAlgorithmException e2) {
            throw new RuntimeException(e2);
        }
    }

    @Override // g.a.a.b.e.d
    public byte[] a(byte[] bArr) {
        return this.f7370a.doFinal(bArr);
    }

    @Override // g.a.a.b.e.d
    public int b() {
        return this.f7371b;
    }

    @Override // g.a.a.b.e.d
    public void c(byte[] bArr) {
        try {
            this.f7370a.init(new SecretKeySpec(bArr, this.f7372c));
        } catch (InvalidKeyException e2) {
            throw new RuntimeException(e2);
        }
    }

    public byte[] d() {
        return this.f7370a.doFinal();
    }

    public void e(byte[] bArr, int i2, int i3) {
        try {
            this.f7370a.update(bArr, i2, i3);
        } catch (IllegalStateException e2) {
            throw new RuntimeException(e2);
        }
    }
}
