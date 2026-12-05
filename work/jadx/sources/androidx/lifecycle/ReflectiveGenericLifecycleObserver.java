package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
class ReflectiveGenericLifecycleObserver implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Object f1727a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final a.C0030a f1728b;

    ReflectiveGenericLifecycleObserver(Object obj) {
        this.f1727a = obj;
        this.f1728b = a.f1733a.c(obj.getClass());
    }

    @Override // androidx.lifecycle.i
    public void d(k kVar, g.b bVar) {
        this.f1728b.a(kVar, bVar, this.f1727a);
    }
}
