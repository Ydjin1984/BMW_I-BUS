package i.b.j;

import java.io.UnsupportedEncodingException;

/* JADX INFO: compiled from: StringUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class j {
    public static byte[] a(String str) {
        return b(str, "US-ASCII");
    }

    public static byte[] b(String str, String str2) {
        if (str == null) {
            return null;
        }
        try {
            return str.getBytes(str2);
        } catch (UnsupportedEncodingException unused) {
            throw d(str2);
        }
    }

    public static byte[] c(String str) {
        return b(str, "UTF-8");
    }

    private static IllegalStateException d(String str) {
        return new IllegalStateException("Unknown or unsupported character set name: " + str);
    }

    public static String e(byte[] bArr, String str) {
        if (bArr == null) {
            return null;
        }
        try {
            return new String(bArr, str);
        } catch (UnsupportedEncodingException unused) {
            throw d(str);
        }
    }

    public static String f(byte[] bArr) {
        return e(bArr, "UTF-8");
    }
}
