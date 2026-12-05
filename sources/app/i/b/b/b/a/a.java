package i.b.b.b.a;

import java.io.IOException;
import java.io.StringWriter;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Collection;

/* JADX INFO: compiled from: JSONArray.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends ArrayList implements b, d {
    public static String f(Collection collection) {
        StringWriter stringWriter = new StringWriter();
        try {
            g(collection, stringWriter);
            return stringWriter.toString();
        } catch (IOException e2) {
            throw new RuntimeException(e2);
        }
    }

    public static void g(Collection collection, Writer writer) {
        if (collection == null) {
            writer.write("null");
            return;
        }
        boolean z = true;
        writer.write(91);
        for (Object obj : collection) {
            if (z) {
                z = false;
            } else {
                writer.write(44);
            }
            if (obj == null) {
                writer.write("null");
            } else {
                e.d(obj, writer);
            }
        }
        writer.write(93);
    }

    public static void h(byte[] bArr, Writer writer) {
        if (bArr == null) {
            writer.write("null");
            return;
        }
        if (bArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        writer.write(String.valueOf((int) bArr[0]));
        for (int i2 = 1; i2 < bArr.length; i2++) {
            writer.write(",");
            writer.write(String.valueOf((int) bArr[i2]));
        }
        writer.write("]");
    }

    public static void i(char[] cArr, Writer writer) {
        if (cArr == null) {
            writer.write("null");
            return;
        }
        if (cArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[\"");
        writer.write(e.a(String.valueOf(cArr[0])));
        for (int i2 = 1; i2 < cArr.length; i2++) {
            writer.write("\",\"");
            writer.write(e.a(String.valueOf(cArr[i2])));
        }
        writer.write("\"]");
    }

    public static void j(double[] dArr, Writer writer) {
        if (dArr == null) {
            writer.write("null");
            return;
        }
        if (dArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        writer.write(String.valueOf(dArr[0]));
        for (int i2 = 1; i2 < dArr.length; i2++) {
            writer.write(",");
            writer.write(String.valueOf(dArr[i2]));
        }
        writer.write("]");
    }

    public static void k(float[] fArr, Writer writer) {
        if (fArr == null) {
            writer.write("null");
            return;
        }
        if (fArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        writer.write(String.valueOf(fArr[0]));
        for (int i2 = 1; i2 < fArr.length; i2++) {
            writer.write(",");
            writer.write(String.valueOf(fArr[i2]));
        }
        writer.write("]");
    }

    public static void l(int[] iArr, Writer writer) {
        if (iArr == null) {
            writer.write("null");
            return;
        }
        if (iArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        writer.write(String.valueOf(iArr[0]));
        for (int i2 = 1; i2 < iArr.length; i2++) {
            writer.write(",");
            writer.write(String.valueOf(iArr[i2]));
        }
        writer.write("]");
    }

    public static void m(long[] jArr, Writer writer) {
        if (jArr == null) {
            writer.write("null");
            return;
        }
        if (jArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        writer.write(String.valueOf(jArr[0]));
        for (int i2 = 1; i2 < jArr.length; i2++) {
            writer.write(",");
            writer.write(String.valueOf(jArr[i2]));
        }
        writer.write("]");
    }

    public static void n(Object[] objArr, Writer writer) {
        if (objArr == null) {
            writer.write("null");
            return;
        }
        if (objArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        e.d(objArr[0], writer);
        for (int i2 = 1; i2 < objArr.length; i2++) {
            writer.write(",");
            e.d(objArr[i2], writer);
        }
        writer.write("]");
    }

    public static void o(short[] sArr, Writer writer) {
        if (sArr == null) {
            writer.write("null");
            return;
        }
        if (sArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        writer.write(String.valueOf((int) sArr[0]));
        for (int i2 = 1; i2 < sArr.length; i2++) {
            writer.write(",");
            writer.write(String.valueOf((int) sArr[i2]));
        }
        writer.write("]");
    }

    public static void p(boolean[] zArr, Writer writer) {
        if (zArr == null) {
            writer.write("null");
            return;
        }
        if (zArr.length == 0) {
            writer.write("[]");
            return;
        }
        writer.write("[");
        writer.write(String.valueOf(zArr[0]));
        for (int i2 = 1; i2 < zArr.length; i2++) {
            writer.write(",");
            writer.write(String.valueOf(zArr[i2]));
        }
        writer.write("]");
    }

    @Override // i.b.b.b.a.b
    public String a() {
        return f(this);
    }

    @Override // i.b.b.b.a.d
    public void d(Writer writer) {
        g(this, writer);
    }

    @Override // java.util.AbstractCollection
    public String toString() {
        return a();
    }
}
