package i.b.j;

/* JADX INFO: compiled from: ExceptionHelp.java */
/* JADX INFO: loaded from: classes.dex */
public class d {
    public static String a(Throwable th) {
        StringBuilder sb = new StringBuilder();
        sb.append(th);
        while (th.getCause() != null) {
            th = th.getCause();
            sb.append("; caused by: ");
            sb.append(th);
        }
        return sb.toString();
    }
}
