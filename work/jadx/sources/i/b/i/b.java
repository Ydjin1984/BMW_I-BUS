package i.b.i;

import java.math.BigInteger;

/* JADX INFO: compiled from: BigEndianBigInteger.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    public static BigInteger a(String str) {
        return b(new i.b.a.b().a(str));
    }

    public static BigInteger b(byte[] bArr) {
        return new BigInteger(1, bArr);
    }

    public static String c(BigInteger bigInteger) {
        return new i.b.a.b().e(e(bigInteger));
    }

    public static String d(BigInteger bigInteger, int i2) {
        return new i.b.a.b().e(f(bigInteger, i2));
    }

    public static byte[] e(BigInteger bigInteger) {
        if (bigInteger.signum() >= 0) {
            byte[] byteArray = bigInteger.toByteArray();
            return (bigInteger.bitLength() % 8 == 0 && byteArray[0] == 0 && byteArray.length > 1) ? i.b.j.b.g(byteArray, 1, byteArray.length - 1) : byteArray;
        }
        throw new IllegalArgumentException("Cannot convert negative values to an unsigned magnitude byte array: " + bigInteger);
    }

    public static byte[] f(BigInteger bigInteger, int i2) {
        byte[] bArrE = e(bigInteger);
        return i2 > bArrE.length ? i.b.j.b.d(new byte[i2 - bArrE.length], bArrE) : bArrE;
    }
}
