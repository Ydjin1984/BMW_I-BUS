package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
class CompositeGeneratedAdaptersObserver implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final f[] f1705a;

    CompositeGeneratedAdaptersObserver(f[] fVarArr) {
        this.f1705a = fVarArr;
    }

    @Override // androidx.lifecycle.i
    public void d(k kVar, g.b bVar) {
        o oVar = new o();
        for (f fVar : this.f1705a) {
            fVar.a(kVar, bVar, false, oVar);
        }
        for (f fVar2 : this.f1705a) {
            fVar2.a(kVar, bVar, true, oVar);
        }
    }
}
