package org.acra.security;

import android.content.Context;
import e.t.d.i;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;

/* JADX INFO: compiled from: BaseKeyStoreFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public abstract class BaseKeyStoreFactory implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f7917a;

    /* JADX INFO: compiled from: BaseKeyStoreFactory.kt */
    public enum Type {
        CERTIFICATE,
        KEYSTORE
    }

    /* JADX INFO: compiled from: BaseKeyStoreFactory.kt */
    public /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f7918a;

        static {
            int[] iArr = new int[Type.values().length];
            iArr[Type.CERTIFICATE.ordinal()] = 1;
            iArr[Type.KEYSTORE.ordinal()] = 2;
            f7918a = iArr;
        }
    }

    public BaseKeyStoreFactory(String str) {
        i.f(str, "certificateType");
        this.f7917a = str;
    }

    protected abstract InputStream a(Context context);

    protected final String b() {
        String defaultType = KeyStore.getDefaultType();
        i.e(defaultType, "getDefaultType()");
        return defaultType;
    }

    protected final char[] c() {
        return null;
    }

    @Override // org.acra.security.c
    public KeyStore create(Context context) throws IOException {
        KeyStore keyStore;
        i.f(context, "context");
        InputStream inputStreamA = a(context);
        if (inputStreamA == null) {
            return null;
        }
        BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStreamA);
        try {
            try {
                try {
                    try {
                        keyStore = KeyStore.getInstance(b());
                        int i2 = a.f7918a[d().ordinal()];
                        if (i2 == 1) {
                            Certificate certificateGenerateCertificate = CertificateFactory.getInstance(this.f7917a).generateCertificate(bufferedInputStream);
                            keyStore.load(null, null);
                            keyStore.setCertificateEntry("ca", certificateGenerateCertificate);
                        } else if (i2 == 2) {
                            keyStore.load(bufferedInputStream, c());
                        }
                    } catch (KeyStoreException e2) {
                        org.acra.a.f7689d.e(org.acra.a.f7688c, "Could not load keystore", e2);
                        keyStore = null;
                    }
                } catch (IOException e3) {
                    org.acra.a.f7689d.e(org.acra.a.f7688c, "Could not load keystore", e3);
                    keyStore = null;
                }
            } catch (NoSuchAlgorithmException e4) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Could not load keystore", e4);
                keyStore = null;
            } catch (CertificateException e5) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Could not load certificate", e5);
                keyStore = null;
            }
            e.s.b.a(bufferedInputStream, null);
            return keyStore;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                e.s.b.a(bufferedInputStream, th);
                throw th2;
            }
        }
    }

    protected final Type d() {
        return Type.CERTIFICATE;
    }
}
