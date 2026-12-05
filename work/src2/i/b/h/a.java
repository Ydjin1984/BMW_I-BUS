package i.b.h;

/* JADX INFO: compiled from: CompactSerializer.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static String[] a(String str) {
        String[] strArrSplit = str.split("\\.");
        if (!str.endsWith(".")) {
            return strArrSplit;
        }
        String[] strArr = new String[strArrSplit.length + 1];
        System.arraycopy(strArrSplit, 0, strArr, 0, strArrSplit.length);
        strArr[strArrSplit.length] = "";
        return strArr;
    }

    public static String b(String... strArr) {
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < strArr.length; i2++) {
            sb.append(strArr[i2] == null ? "" : strArr[i2]);
            if (i2 != strArr.length - 1) {
                sb.append(".");
            }
        }
        return sb.toString();
    }
}
