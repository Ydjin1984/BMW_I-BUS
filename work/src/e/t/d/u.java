package e.t.d;

/* JADX INFO: compiled from: ReflectionFactory.java */
/* JADX INFO: loaded from: classes.dex */
public class u {
    public e.w.b a(Class cls) {
        return new e(cls);
    }

    public e.w.c b(Class cls, String str) {
        return new n(cls, str);
    }

    public e.w.d c(k kVar) {
        return kVar;
    }

    public e.w.e d(o oVar) {
        return oVar;
    }

    public String e(h hVar) {
        String string = hVar.getClass().getGenericInterfaces()[0].toString();
        return string.startsWith("kotlin.jvm.functions.") ? string.substring(21) : string;
    }

    public String f(j jVar) {
        return e(jVar);
    }
}
