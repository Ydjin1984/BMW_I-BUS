package i.b.b.b.a;

import java.io.IOException;
import java.io.StringWriter;
import java.io.Writer;
import java.util.Collection;
import java.util.Map;

/* JADX INFO: compiled from: JSONValue.java */
/* JADX INFO: loaded from: classes.dex */
public class e {
    public static String a(String str) {
        if (str == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        b(str, sb);
        return sb.toString();
    }

    static void b(String str, StringBuilder sb) {
        int length = str.length();
        for (int i2 = 0; i2 < length; i2++) {
            char cCharAt = str.charAt(i2);
            if (cCharAt == '\f') {
                sb.append("\\f");
            } else if (cCharAt == '\r') {
                sb.append("\\r");
            } else if (cCharAt == '\"') {
                sb.append("\\\"");
            } else if (cCharAt != '\\') {
                switch (cCharAt) {
                    case '\b':
                        sb.append("\\b");
                        break;
                    case '\t':
                        sb.append("\\t");
                        break;
                    case '\n':
                        sb.append("\\n");
                        break;
                    default:
                        if ((cCharAt < 0 || cCharAt > 31) && ((cCharAt < 127 || cCharAt > 159) && (cCharAt < 8192 || cCharAt > 8447))) {
                            sb.append(cCharAt);
                        } else {
                            String hexString = Integer.toHexString(cCharAt);
                            sb.append("\\u");
                            for (int i3 = 0; i3 < 4 - hexString.length(); i3++) {
                                sb.append('0');
                            }
                            sb.append(hexString.toUpperCase());
                        }
                        break;
                }
            } else {
                sb.append("\\\\");
            }
        }
    }

    public static String c(Object obj) {
        StringWriter stringWriter = new StringWriter();
        try {
            d(obj, stringWriter);
            return stringWriter.toString();
        } catch (IOException e2) {
            throw new RuntimeException(e2);
        }
    }

    public static void d(Object obj, Writer writer) throws IOException {
        if (obj == null) {
            writer.write("null");
            return;
        }
        if (obj instanceof String) {
            writer.write(34);
            writer.write(a((String) obj));
            writer.write(34);
            return;
        }
        if (obj instanceof Double) {
            Double d2 = (Double) obj;
            if (d2.isInfinite() || d2.isNaN()) {
                writer.write("null");
                return;
            } else {
                writer.write(obj.toString());
                return;
            }
        }
        if (obj instanceof Float) {
            Float f2 = (Float) obj;
            if (f2.isInfinite() || f2.isNaN()) {
                writer.write("null");
                return;
            } else {
                writer.write(obj.toString());
                return;
            }
        }
        if (obj instanceof Number) {
            writer.write(obj.toString());
            return;
        }
        if (obj instanceof Boolean) {
            writer.write(obj.toString());
            return;
        }
        if (obj instanceof d) {
            ((d) obj).d(writer);
            return;
        }
        if (obj instanceof b) {
            writer.write(((b) obj).a());
            return;
        }
        if (obj instanceof Map) {
            c.i((Map) obj, writer);
            return;
        }
        if (obj instanceof Collection) {
            a.g((Collection) obj, writer);
            return;
        }
        if (obj instanceof byte[]) {
            a.h((byte[]) obj, writer);
            return;
        }
        if (obj instanceof short[]) {
            a.o((short[]) obj, writer);
            return;
        }
        if (obj instanceof int[]) {
            a.l((int[]) obj, writer);
            return;
        }
        if (obj instanceof long[]) {
            a.m((long[]) obj, writer);
            return;
        }
        if (obj instanceof float[]) {
            a.k((float[]) obj, writer);
            return;
        }
        if (obj instanceof double[]) {
            a.j((double[]) obj, writer);
            return;
        }
        if (obj instanceof boolean[]) {
            a.p((boolean[]) obj, writer);
            return;
        }
        if (obj instanceof char[]) {
            a.i((char[]) obj, writer);
        } else if (obj instanceof Object[]) {
            a.n((Object[]) obj, writer);
        } else {
            d(obj.toString(), writer);
        }
    }
}
