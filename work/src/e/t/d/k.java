package e.t.d;

/* JADX INFO: compiled from: MutablePropertyReference1.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class k extends m implements e.w.d {
    public k(Object obj, Class cls, String str, String str2, int i2) {
        super(obj, cls, str, str2, i2);
    }

    @Override // e.w.e
    public e.w.e.a d() {
        return ((e.w.d) m()).d();
    }

    @Override // e.t.c.l
    public Object f(Object obj) {
        return get(obj);
    }

    @Override // e.t.d.c
    protected e.w.a g() {
        return t.c(this);
    }
}
