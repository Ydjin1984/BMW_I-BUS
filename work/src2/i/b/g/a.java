package i.b.g;

import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: compiled from: JwtClaims.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private Map<String, Object> f7655a = new LinkedHashMap();

    public void a(String str, Object obj) {
        this.f7655a.put(str, obj);
    }

    public String b() {
        return i.b.b.a.b(this.f7655a);
    }

    public String toString() {
        return "JWT Claims Set:" + this.f7655a;
    }
}
