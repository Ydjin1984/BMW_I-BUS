package androidx.recyclerview.widget;

/* JADX INFO: compiled from: AdapterListUpdateCallback.java */
/* JADX INFO: loaded from: classes.dex */
public final class b implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final RecyclerView.g f2220a;

    public b(RecyclerView.g gVar) {
        this.f2220a = gVar;
    }

    @Override // androidx.recyclerview.widget.l
    public void a(int i2, int i3) {
        this.f2220a.q(i2, i3);
    }

    @Override // androidx.recyclerview.widget.l
    public void b(int i2, int i3) {
        this.f2220a.p(i2, i3);
    }

    @Override // androidx.recyclerview.widget.l
    public void c(int i2, int i3) {
        this.f2220a.n(i2, i3);
    }

    @Override // androidx.recyclerview.widget.l
    public void d(int i2, int i3, Object obj) {
        this.f2220a.o(i2, i3, obj);
    }
}
