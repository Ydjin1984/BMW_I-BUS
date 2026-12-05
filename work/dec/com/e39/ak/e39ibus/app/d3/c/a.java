package com.e39.ak.e39ibus.app.d3.c;

/* JADX INFO: compiled from: HexData.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static String a(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (int i2 = 0; i2 <= bArr.length - 1; i2++) {
            byte b2 = bArr[i2];
            sb.append("0123456789ABCDEF".charAt((b2 & 240) >> 4));
            sb.append("0123456789ABCDEF".charAt(b2 & 15));
            sb.append(" ");
        }
        return sb.toString().toUpperCase();
    }

    public static String b(int[] iArr) {
        if (iArr == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder(iArr.length * 2);
        for (int i2 = 0; i2 <= iArr.length - 1; i2++) {
            int i3 = iArr[i2];
            sb.append("0123456789ABCDEF".charAt((i3 & 240) >> 4));
            sb.append("0123456789ABCDEF".charAt(i3 & 15));
            sb.append(" ");
        }
        return sb.toString().toUpperCase();
    }
}
