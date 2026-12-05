package e.t.d;

/* JADX INFO: compiled from: PackageReference.kt */
/* JADX INFO: loaded from: classes.dex */
public final class n implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Class<?> f7290a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f7291b;

    public n(Class<?> cls, String str) {
        i.f(cls, "jClass");
        i.f(str, "moduleName");
        this.f7290a = cls;
        this.f7291b = str;
    }

    @Override // e.t.d.d
    public Class<?> a() {
        return this.f7290a;
    }

    public boolean equals(Object obj) {
        return (obj instanceof n) && i.a(a(), ((n) obj).a());
    }

    public int hashCode() {
        return a().hashCode();
    }

    public String toString() {
        return a().toString() + " (Kotlin reflection is not available)";
    }
}
