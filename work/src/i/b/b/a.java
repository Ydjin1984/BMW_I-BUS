package i.b.b;

import i.b.b.b.a.e;
import i.b.b.b.a.f.c;
import i.b.j.h;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: JsonUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final i.b.b.b.a.f.a f7565a = new C0190a();

    /* JADX INFO: renamed from: i.b.b.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: JsonUtil.java */
    static class C0190a implements i.b.b.b.a.f.a {
        C0190a() {
        }

        @Override // i.b.b.b.a.f.a
        public List a() {
            return new ArrayList();
        }

        @Override // i.b.b.b.a.f.a
        public Map b() {
            return new b();
        }
    }

    /* JADX INFO: compiled from: JsonUtil.java */
    static class b extends LinkedHashMap<String, Object> {
        b() {
        }

        @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Object put(String str, Object obj) {
            if (!containsKey(str)) {
                return super.put(str, obj);
            }
            throw new IllegalArgumentException("An entry for '" + str + "' already exists. Names must be unique.");
        }
    }

    public static Map<String, Object> a(String str) throws h {
        try {
            return (b) new i.b.b.b.a.f.b().f(str, f7565a);
        } catch (c | IllegalArgumentException e2) {
            throw new h("Parsing error: " + e2, e2);
        }
    }

    public static String b(Map<String, ?> map) {
        return e.c(map);
    }
}
