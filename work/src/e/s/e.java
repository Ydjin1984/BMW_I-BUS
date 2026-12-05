package e.s;

import e.o;
import e.t.d.i;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.Charset;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: FileReadWrite.kt */
/* JADX INFO: loaded from: classes.dex */
public class e extends d {
    public static final String a(File file, Charset charset) throws IOException {
        i.f(file, "<this>");
        i.f(charset, "charset");
        InputStreamReader inputStreamReader = new InputStreamReader(new FileInputStream(file), charset);
        try {
            String strC = h.c(inputStreamReader);
            b.a(inputStreamReader, null);
            return strC;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                b.a(inputStreamReader, th);
                throw th2;
            }
        }
    }

    public static /* synthetic */ String b(File file, Charset charset, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            charset = e.y.c.f7317b;
        }
        return a(file, charset);
    }

    public static final void c(File file, byte[] bArr) throws IOException {
        i.f(file, "<this>");
        i.f(bArr, "array");
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            fileOutputStream.write(bArr);
            o oVar = o.f7256a;
            b.a(fileOutputStream, null);
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                b.a(fileOutputStream, th);
                throw th2;
            }
        }
    }

    public static final void d(File file, String str, Charset charset) throws IOException {
        i.f(file, "<this>");
        i.f(str, "text");
        i.f(charset, "charset");
        byte[] bytes = str.getBytes(charset);
        i.e(bytes, "this as java.lang.String).getBytes(charset)");
        c(file, bytes);
    }

    public static /* synthetic */ void e(File file, String str, Charset charset, int i2, Object obj) throws IOException {
        if ((i2 & 2) != 0) {
            charset = e.y.c.f7317b;
        }
        d(file, str, charset);
    }
}
