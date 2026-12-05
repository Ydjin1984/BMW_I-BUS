package e.t.d;

/* JADX INFO: compiled from: Reflection.java */
/* JADX INFO: loaded from: classes.dex */
public class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final u f7294a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final e.w.b[] f7295b;

    static {
        u uVar = null;
        try {
            uVar = (u) Class.forName("kotlin.reflect.jvm.internal.ReflectionFactoryImpl").newInstance();
        } catch (ClassCastException | ClassNotFoundException | IllegalAccessException | InstantiationException unused) {
        }
        if (uVar == null) {
            uVar = new u();
        }
        f7294a = uVar;
        f7295b = new e.w.b[0];
    }

    public static e.w.b a(Class cls) {
        return f7294a.a(cls);
    }

    public static e.w.c b(Class cls) {
        return f7294a.b(cls, "");
    }

    public static e.w.d c(k kVar) {
        return f7294a.c(kVar);
    }

    public static e.w.e d(o oVar) {
        return f7294a.d(oVar);
    }

    public static String e(j jVar) {
        return f7294a.f(jVar);
    }
}
