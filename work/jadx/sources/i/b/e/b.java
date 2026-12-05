package i.b.e;

import i.b.j.h;
import i.b.j.i;
import java.io.Serializable;
import java.security.Key;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: compiled from: JsonWebKey.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b implements Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f7636b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f7637c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f7638d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Key f7639e;

    /* JADX INFO: compiled from: JsonWebKey.java */
    public static class a {
        public static b a(String str) {
            return b(i.b.b.a.a(str));
        }

        public static b b(Map<String, Object> map) throws h {
            String strI = b.i(map, "kty");
            if ("RSA".equals(strI)) {
                return new e(map);
            }
            if ("EC".equals(strI)) {
                return new i.b.e.a(map);
            }
            if ("oct".equals(strI)) {
                return new c(map);
            }
            throw new h("Unknown key algorithm: '" + strI + "'");
        }
    }

    /* JADX INFO: renamed from: i.b.e.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: JsonWebKey.java */
    public enum EnumC0194b {
        INCLUDE_PRIVATE,
        INCLUDE_SYMMETRIC,
        PUBLIC_ONLY
    }

    protected b(Map<String, Object> map) {
        n(g(map, "use"));
        m(g(map, "kid"));
        l(g(map, "alg"));
    }

    protected static String g(Map<String, Object> map, String str) {
        return i.a(map, str);
    }

    protected static String h(Map<String, Object> map, String str, boolean z) {
        String strG = g(map, str);
        if (strG != null || !z) {
            return strG;
        }
        throw new h("Missing required '" + str + "' parameter.");
    }

    protected static String i(Map<String, Object> map, String str) {
        return h(map, str, true);
    }

    protected abstract void a(Map<String, Object> map, EnumC0194b enumC0194b);

    public Key c() {
        return this.f7639e;
    }

    public String d() {
        return this.f7637c;
    }

    public abstract String f();

    public String getAlgorithm() {
        return this.f7638d;
    }

    public String j() {
        return this.f7636b;
    }

    protected void k(String str, String str2, Map<String, Object> map) {
        if (str2 != null) {
            map.put(str, str2);
        }
    }

    public void l(String str) {
        this.f7638d = str;
    }

    public void m(String str) {
        this.f7637c = str;
    }

    public void n(String str) {
        this.f7636b = str;
    }

    public Map<String, Object> o(EnumC0194b enumC0194b) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put("kty", f());
        k("kid", d(), linkedHashMap);
        k("use", j(), linkedHashMap);
        k("alg", getAlgorithm(), linkedHashMap);
        a(linkedHashMap, enumC0194b);
        return linkedHashMap;
    }

    public String toString() {
        return getClass().getName() + o(EnumC0194b.PUBLIC_ONLY);
    }
}
