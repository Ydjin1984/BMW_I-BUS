package e.t.d;

import java.io.Serializable;

/* JADX INFO: compiled from: CallableReference.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class c implements e.w.a, Serializable {
    public static final Object f7273b = a.f7280b;
    private transient e.w.a f7274c;
    protected final Object f7275d;
    private final Class f7276e;
    private final String f7277f;
    private final String f7278g;
    private final boolean f7279h;

    /* JADX INFO: compiled from: CallableReference.java */
    private static class a implements Serializable {
        private static final a f7280b = new a();

        private a() {
        }
    }

    public c() {
        this(f7273b);
    }

    public e.w.a c() {
        e.w.a aVar = this.f7274c;
        if (aVar != null) {
            return aVar;
        }
        e.w.a aVarG = g();
        this.f7274c = aVarG;
        return aVarG;
    }

    protected abstract e.w.a g();

    public Object h() {
        return this.f7275d;
    }

    public String i() {
        return this.f7277f;
    }

    public e.w.c j() {
        Class cls = this.f7276e;
        if (cls == null) {
            return null;
        }
        return this.f7279h ? t.b(cls) : t.a(cls);
    }

    protected e.w.a k() {
        e.w.a aVarC = c();
        if (aVarC != this) {
            return aVarC;
        }
        throw new e.t.b();
    }

    public String l() {
        return this.f7278g;
    }

    protected c(Object obj) {
        this(obj, null, null, null, false);
    }

    protected c(Object obj, Class cls, String str, String str2, boolean z) {
        this.f7275d = obj;
        this.f7276e = cls;
        this.f7277f = str;
        this.f7278g = str2;
        this.f7279h = z;
    }
}
