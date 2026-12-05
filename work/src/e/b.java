package e;

import java.io.PrintWriter;
import java.io.StringWriter;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: Exceptions.kt */
/* JADX INFO: loaded from: classes.dex */
public class b {
    public static void a(Throwable th, Throwable th2) {
        e.t.d.i.f(th, "<this>");
        e.t.d.i.f(th2, "exception");
        if (th != th2) {
            e.r.b.f7268a.a(th, th2);
        }
    }

    public static String b(Throwable th) {
        e.t.d.i.f(th, "<this>");
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter(stringWriter);
        th.printStackTrace(printWriter);
        printWriter.flush();
        String string = stringWriter.toString();
        e.t.d.i.e(string, "sw.toString()");
        return string;
    }
}
