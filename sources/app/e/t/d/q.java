package e.t.d;

/* JADX INFO: compiled from: PropertyReference.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class q extends c implements e.w.f {
    public q() {
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof q) {
            q qVar = (q) obj;
            return j().equals(qVar.j()) && i().equals(qVar.i()) && l().equals(qVar.l()) && i.a(h(), qVar.h());
        }
        if (obj instanceof e.w.f) {
            return obj.equals(c());
        }
        return false;
    }

    public int hashCode() {
        return (((j().hashCode() * 31) + i().hashCode()) * 31) + l().hashCode();
    }

    protected e.w.f m() {
        return (e.w.f) super.k();
    }

    public String toString() {
        e.w.a aVarC = c();
        if (aVarC != this) {
            return aVarC.toString();
        }
        return "property " + i() + " (Kotlin reflection is not available)";
    }

    public q(Object obj, Class cls, String str, String str2, int i2) {
        super(obj, cls, str, str2, (i2 & 1) == 1);
    }
}
