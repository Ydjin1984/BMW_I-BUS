package d.a.a;

/* JADX INFO: compiled from: DeobfuscatorHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    private static long a(int i2, String[] strArr, long j) {
        return (((long) strArr[i2 / 8191].charAt(i2 % 8191)) << 32) ^ c.a(j);
    }

    public static String b(long j, String[] strArr) {
        long jA = c.a(c.c(4294967295L & j));
        long j2 = (jA >>> 32) & 65535;
        long jA2 = c.a(jA);
        int i2 = (int) (((j >>> 32) ^ j2) ^ ((jA2 >>> 16) & (-65536)));
        long jA3 = a(i2, strArr, jA2);
        int i3 = (int) ((jA3 >>> 32) & 65535);
        char[] cArr = new char[i3];
        for (int i4 = 0; i4 < i3; i4++) {
            jA3 = a(i2 + i4 + 1, strArr, jA3);
            cArr[i4] = (char) ((jA3 >>> 32) & 65535);
        }
        return new String(cArr);
    }
}
