package i.b.c;

import i.b.c.a;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: AlgorithmFactory.java */
/* JADX INFO: loaded from: classes.dex */
public class d<A extends a> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final i.c.b f7594a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f7595b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Map<String, A> f7596c = new LinkedHashMap();

    public d(String str, Class<A> cls) {
        this.f7595b = str;
        this.f7594a = i.c.c.g(d.class + "->" + cls.getSimpleName());
    }

    private boolean c(A a2) {
        try {
            return a2.c();
        } catch (Throwable th) {
            this.f7594a.d("Unexpected problem checking for availability of " + a2.a() + " algorithm: " + i.b.j.d.a(th));
            return false;
        }
    }

    public A a(String str) throws i.b.j.f {
        A a2 = this.f7596c.get(str);
        if (a2 != null) {
            return a2;
        }
        throw new i.b.j.f(str + " is an unknown, unsupported or unavailable " + this.f7595b + " algorithm (not one of " + b() + ").");
    }

    public Set<String> b() {
        return Collections.unmodifiableSet(this.f7596c.keySet());
    }

    public void d(A a2) {
        String strA = a2.a();
        if (!c(a2)) {
            this.f7594a.c("{} is unavailable so will not be registered for {} algorithms.", strA, this.f7595b);
        } else {
            this.f7596c.put(strA, a2);
            this.f7594a.a("{} registered for {} algorithm {}", a2, this.f7595b, strA);
        }
    }
}
