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
    private static final String f5186a = "AES/GCM/NoPadding";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f5187b = "AndroidKeyStore";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private byte[] f5188c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private byte[] f5189d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    String f5190e = "40zh58t49d7wdw9h34hbf";

    private SecretKey c(String str) throws NoSuchAlgorithmException, NoSuchProviderException, InvalidAlgorithmParameterException {
        KeyGenerator keyGenerator = KeyGenerator.getInstance("AES", "AndroidKeyStore");
        keyGenerator.init(new KeyGenParameterSpec.Builder(str, 3).setBlockModes("GCM").setEncryptionPaddings("NoPadding").setUserAuthenticationValidityDurationSeconds(100).build());
        return keyGenerator.generateKey();
    }

    public byte[] a(String str, String str2, Context context) throws BadPaddingException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, InvalidKeyException, IOException, KeyStoreException, CertificateException, NoSuchProviderException, InvalidAlgorithmParameterException {
        Cipher cipher;
        if (Build.VERSION.SDK_INT >= 23) {
            cipher = Cipher.getInstance("AES/GCM/NoPadding");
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
            KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
            keyStore.load(null);
            if (!keyStore.containsAlias(str)) {
                Calendar calendar = Calendar.getInstance();
                Calendar calendar2 = Calendar.getInstance();
                calendar2.add(1, 1);
                KeyPairGeneratorSpec keyPairGeneratorSpecBuild = new KeyPairGeneratorSpec.Builder(context).setAlias(str).setSubject(new X500Principal("CN=Sample Name, O=Android Authority")).setSerialNumber(BigInteger.ONE).setStartDate(calendar.getTime()).setEndDate(calendar2.getTime()).build();
                KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("RSA", "AndroidKeyStore");
                keyPairGenerator.initialize(keyPairGeneratorSpecBuild);
                keyPairGenerator.generateKeyPair();
            }
            RSAPublicKey rSAPublicKey = (RSAPublicKey) ((KeyStore.PrivateKeyEntry) keyStore.getEntry(str, null)).getCertificate().getPublicKey();
            cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding", "AndroidOpenSSL");
            cipher.init(1, rSAPublicKey);
        }
        byte[] bArrDoFinal = cipher.doFinal(str2.getBytes("UTF-8"));
        this.f5188c = bArrDoFinal;
        return bArrDoFinal;
    }

    public byte[] b() {
        return this.f5189d;
    }

    SecretKeySpec d(String str) {
        return new SecretKeySpec(new com.e39.ak.e39ibus.app.p028.a(this.f5190e).b(str).substring(0, 16).getBytes(), "AES");
    }
}
