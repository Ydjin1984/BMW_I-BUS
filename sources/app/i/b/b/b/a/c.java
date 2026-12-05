package i.b.b.b.a;

import java.io.IOException;
import java.io.StringWriter;
import java.io.Writer;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: JSONObject.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends HashMap implements Map, b, d {
    public static String g(String str) {
        return e.a(str);
    }

    public static String h(Map map) {
        StringWriter stringWriter = new StringWriter();
        try {
            i(map, stringWriter);
            return stringWriter.toString();
        } catch (IOException e2) {
            throw new RuntimeException(e2);
        }
    }

    public static void i(Map map, Writer writer) {
        if (map == null) {
            writer.write("null");
            return;
        }
        boolean z = true;
        writer.write(123);
        for (Map.Entry entry : map.entrySet()) {
            if (z) {
                z = false;
            } else {
                writer.write(44);
            }
            writer.write(34);
            writer.write(g(String.valueOf(entry.getKey())));
            writer.write(34);
            writer.write(58);
            e.d(entry.getValue(), writer);
        }
        writer.write(125);
    }

    @Override // i.b.b.b.a.b
    public String a() {
        return h(this);
    }

    @Override // i.b.b.b.a.d
    public void d(Writer writer) {
        i(this, writer);
    }

    @Override // java.util.AbstractMap
    public String toString() {
        return a();
    }
}
