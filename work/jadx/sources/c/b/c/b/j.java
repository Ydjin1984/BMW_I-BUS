package c.b.c.b;

/* JADX INFO: compiled from: CollectPreconditions.java */
/* JADX INFO: loaded from: classes.dex */
final class j {
    static int a(int i2, String str) {
        if (i2 >= 0) {
            return i2;
        }
        StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 40);
        sb.append(str);
        sb.append(" cannot be negative but was: ");
        sb.append(i2);
        throw new IllegalArgumentException(sb.toString());
    }
}
