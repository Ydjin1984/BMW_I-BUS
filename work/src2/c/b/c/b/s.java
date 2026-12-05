package c.b.c.b;

/* JADX INFO: compiled from: Multimaps.java */
/* JADX INFO: loaded from: classes.dex */
public final class s {
    static boolean a(r<?, ?> rVar, Object obj) {
        if (obj == rVar) {
            return true;
        }
        if (obj instanceof r) {
            return rVar.a().equals(((r) obj).a());
        }
        return false;
    }
}
