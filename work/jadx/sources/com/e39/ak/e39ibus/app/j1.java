package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.os.Build;
import android.security.KeyPairGeneratorSpec;
import android.security.keystore.KeyGenParameterSpec;
import java.io.IOException;
import java.math.BigInteger;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.ProviderException;
import java.security.cert.CertificateException;
import java.security.interfaces.RSAPublicKey;
import java.util.Calendar;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.KeyGenerator;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SecretKey;
import javax.crypto.spec.SecretKeySpec;
import javax.security.auth.x500.X500Principal;

/* JADX INFO: compiled from: EnCryptor.java */
/* JADX INFO: loaded from: classes.dex */
public class j1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f5186a = d.a.a.a.a(3269214491159757093L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f5187b = d.a.a.a.a(3269214396670476581L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private byte[] f5188c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private byte[] f5189d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    String f5190e = d.a.a.a.a(3269215315793477925L);

    private SecretKey c(String str) throws NoSuchAlgorithmException, NoSuchProviderException, InvalidAlgorithmParameterException {
        KeyGenerator keyGenerator = KeyGenerator.getInstance(d.a.a.a.a(3269214637188645157L), d.a.a.a.a(3269214620008775973L));
        keyGenerator.init(new KeyGenParameterSpec.Builder(str, 3).setBlockModes(d.a.a.a.a(3269214551289299237L)).setEncryptionPaddings(d.a.a.a.a(3269214534109430053L)).setUserAuthenticationValidityDurationSeconds(100).build());
        return keyGenerator.generateKey();
    }

    public byte[] a(String str, String str2, Context context) throws BadPaddingException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, InvalidKeyException, IOException, KeyStoreException, CertificateException, NoSuchProviderException, InvalidAlgorithmParameterException {
        Cipher cipher;
        if (Build.VERSION.SDK_INT >= 23) {
            cipher = Cipher.getInstance(d.a.a.a.a(3269216303635956005L));
            try {
                cipher.init(1, c(str));
            } catch (ProviderException e2) {
                e2.printStackTrace();
                try {
                    cipher.init(1, d(str));
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
            this.f5189d = cipher.getIV();
        } else {
            KeyStore keyStore = KeyStore.getInstance(d.a.a.a.a(3269216243506413861L));
            keyStore.load(null);
            if (!keyStore.containsAlias(str)) {
                Calendar calendar = Calendar.getInstance();
                Calendar calendar2 = Calendar.getInstance();
                calendar2.add(1, 1);
                KeyPairGeneratorSpec keyPairGeneratorSpecBuild = new KeyPairGeneratorSpec.Builder(context).setAlias(str).setSubject(new X500Principal(d.a.a.a.a(3269216174786937125L))).setSerialNumber(BigInteger.ONE).setStartDate(calendar.getTime()).setEndDate(calendar2.getTime()).build();
                KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance(d.a.a.a.a(3269216020168114469L), d.a.a.a.a(3269216002988245285L));
                keyPairGenerator.initialize(keyPairGeneratorSpecBuild);
                keyPairGenerator.generateKeyPair();
            }
            RSAPublicKey rSAPublicKey = (RSAPublicKey) ((KeyStore.PrivateKeyEntry) keyStore.getEntry(str, null)).getCertificate().getPublicKey();
            cipher = Cipher.getInstance(d.a.a.a.a(3269215934268768549L), d.a.a.a.a(3269214727382958373L));
            cipher.init(1, rSAPublicKey);
        }
        byte[] bArrDoFinal = cipher.doFinal(str2.getBytes(d.a.a.a.a(3269214680138318117L)));
        this.f5188c = bArrDoFinal;
        return bArrDoFinal;
    }

    public byte[] b() {
        return this.f5189d;
    }

    SecretKeySpec d(String str) {
        return new SecretKeySpec(new com.e39.ak.e39ibus.app.p028.a(this.f5190e).b(str).substring(0, 16).getBytes(), d.a.a.a.a(3269214508339626277L));
    }
}
