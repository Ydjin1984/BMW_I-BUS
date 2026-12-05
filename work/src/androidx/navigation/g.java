package androidx.navigation;

import androidx.lifecycle.v;
import androidx.lifecycle.w;
import java.util.HashMap;
import java.util.Iterator;
import java.util.UUID;

/* JADX INFO: compiled from: NavControllerViewModel.java */
/* JADX INFO: loaded from: classes.dex */
class g extends androidx.lifecycle.u {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final v.a f1850c = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final HashMap<UUID, w> f1851d = new HashMap<>();

    /* JADX INFO: compiled from: NavControllerViewModel.java */
    class a implements v.a {
        a() {
        }

        @Override // androidx.lifecycle.v.a
        public <T extends androidx.lifecycle.u> T a(Class<T> cls) {
            return new g();
        }
    }

    g() {
    }

    static g f(w wVar) {
        return (g) new v(wVar, f1850c).a(g.class);
    }

    @Override // androidx.lifecycle.u
    protected void d() {
        Iterator<w> it = this.f1851d.values().iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.f1851d.clear();
    }

    void e(UUID uuid) {
        w wVarRemove = this.f1851d.remove(uuid);
        if (wVarRemove != null) {
            wVarRemove.a();
        }
    }

    w g(UUID uuid) {
        w wVar = this.f1851d.get(uuid);
        if (wVar != null) {
            return wVar;
        }
        w wVar2 = new w();
        this.f1851d.put(uuid, wVar2);
        return wVar2;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("NavControllerViewModel{");
        sb.append(Integer.toHexString(System.identityHashCode(this)));
        sb.append("} ViewModelStores (");
        Iterator<UUID> it = this.f1851d.keySet().iterator();
        while (it.hasNext()) {
            sb.append(it.next());
            if (it.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append(')');
        return sb.toString();
    }
}
