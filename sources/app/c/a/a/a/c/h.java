package c.a.a.a.c;

/* JADX INFO: compiled from: XAxis.java */
/* JADX INFO: loaded from: classes.dex */
public class h extends c.a.a.a.c.a {
    public int J = 1;
    public int K = 1;
    public int L = 1;
    public int M = 1;
    protected float N = 0.0f;
    private boolean O = false;
    private a P = a.TOP;

    /* JADX INFO: compiled from: XAxis.java */
    public enum a {
        TOP,
        BOTTOM,
        BOTH_SIDED,
        TOP_INSIDE,
        BOTTOM_INSIDE
    }

    public h() {
        this.f3692c = c.a.a.a.l.h.e(4.0f);
    }

    public float I() {
        return this.N;
    }

    public a J() {
        return this.P;
    }

    public boolean K() {
        return this.O;
    }

    public void L(a aVar) {
        this.P = aVar;
    }
}
