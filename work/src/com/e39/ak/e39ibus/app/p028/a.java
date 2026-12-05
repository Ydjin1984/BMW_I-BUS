package com.e39.ak.e39ibus.app.p028;

import android.util.Base64;
import java.io.UnsupportedEncodingException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import javax.crypto.Cipher;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: AESCrypt.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f5589a = "AES";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f5590b;

    public a(String str) {
        this.f5590b = str;
    }

    private Key c() throws UnsupportedEncodingException {
        return new SecretKeySpec(Arrays.copyOf(MessageDigest.getInstance("SHA-1").digest(this.f5590b.getBytes("UTF-8")), 16), "AES");
    }

    public String a(String str) throws NoSuchPaddingException, NoSuchAlgorithmException, InvalidKeyException, UnsupportedEncodingException {
        Key keyC = c();
        Cipher cipher = Cipher.getInstance("AES");
        cipher.init(2, keyC);
        return new String(cipher.doFinal(Base64.decode(str, 0)), "utf-8");
    }

    public String b(String str) throws NoSuchPaddingException, NoSuchAlgorithmException, InvalidKeyException, UnsupportedEncodingException {
        Key keyC = c();
        Cipher cipher = Cipher.getInstance("AES");
        cipher.init(1, keyC);
        return Base64.encodeToString(cipher.doFinal(str.getBytes("utf-8")), 0);
    }
}
