package b.e.a.m.m;

/* JADX INFO: compiled from: DimensionDependency.java */
/* JADX INFO: loaded from: classes.dex */
class g extends f {
    public int m;

    public g(p pVar) {
        super(pVar);
        if (pVar instanceof l) {
            this.f2862e = f.a.HORIZONTAL_DIMENSION;
        } else {
            this.f2862e = f.a.VERTICAL_DIMENSION;
        }
    }

    @Override // b.e.a.m.m.f
    public void d(int i2) {
        if (this.j) {
            return;
        }
        this.j = true;
        this.f2864g = i2;
        for (d dVar : this.k) {
            dVar.a(dVar);
        }
    }
}
