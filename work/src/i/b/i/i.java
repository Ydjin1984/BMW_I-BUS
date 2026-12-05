package i.b.i;

import java.io.ByteArrayInputStream;
import java.security.cert.CertificateEncodingException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;

/* JADX INFO: compiled from: X509Util.java */
/* JADX INFO: loaded from: classes.dex */
public class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private CertificateFactory f7676a;

    public i() {
        try {
            this.f7676a = CertificateFactory.getInstance("X.509");
        } catch (CertificateException e2) {
            throw new IllegalStateException("Couldn't find X.509 CertificateFactory!?!", e2);
        }
    }

    public X509Certificate a(String str) throws i.b.j.h {
        try {
            return (X509Certificate) this.f7676a.generateCertificate(new ByteArrayInputStream(i.b.a.a.a(str)));
        } catch (CertificateException e2) {
            throw new i.b.j.h("Unable to convert " + str + " value to X509Certificate: " + e2, e2);
        }
    }

    public String b(X509Certificate x509Certificate) {
        try {
            return i.b.a.a.b(x509Certificate.getEncoded());
        } catch (CertificateEncodingException e2) {
            throw new IllegalStateException("Unexpected problem getting encoded certificate.", e2);
        }
    }
}
