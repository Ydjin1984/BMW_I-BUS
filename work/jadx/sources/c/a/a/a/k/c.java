package c.a.a.a.k;

/* JADX INFO: compiled from: BarLineScatterCandleBubbleRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class c extends d {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected a f3828g;

    /* JADX INFO: compiled from: BarLineScatterCandleBubbleRenderer.java */
    protected class a {
        protected a() {
        }
    }

    public c(c.a.a.a.a.a aVar, c.a.a.a.l.i iVar) {
        super(aVar, iVar);
        this.f3828g = new a();
    }

    protected boolean h(c.a.a.a.d.j jVar, c.a.a.a.g.b.b bVar) {
        return jVar != null && ((float) bVar.F(jVar)) < ((float) bVar.u()) * this.f3830b.c();
    }

    protected boolean i(c.a.a.a.g.b.d dVar) {
        return dVar.isVisible() && (dVar.m() || dVar.P());
    }
}
