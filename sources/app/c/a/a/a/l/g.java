package c.a.a.a.l;

/* JADX INFO: compiled from: TransformerHorizontalBarChart.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends f {
    public g(i iVar) {
        super(iVar);
    }

    @Override // c.a.a.a.l.f
    public void f(boolean z) {
        this.f3870b.reset();
        if (!z) {
            this.f3870b.postTranslate(this.f3871c.G(), this.f3871c.l() - this.f3871c.F());
        } else {
            this.f3870b.setTranslate(-(this.f3871c.m() - this.f3871c.H()), this.f3871c.l() - this.f3871c.F());
            this.f3870b.postScale(-1.0f, 1.0f);
        }
    }
}
