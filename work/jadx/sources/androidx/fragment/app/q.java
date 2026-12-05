package androidx.fragment.app;

import android.util.Log;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: compiled from: FragmentManagerViewModel.java */
/* JADX INFO: loaded from: classes.dex */
final class q extends androidx.lifecycle.u {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final androidx.lifecycle.v.a f1602c = new a();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final boolean f1606g;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final HashMap<String, Fragment> f1603d = new HashMap<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final HashMap<String, q> f1604e = new HashMap<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final HashMap<String, androidx.lifecycle.w> f1605f = new HashMap<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f1607h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f1608i = false;
    private boolean j = false;

    /* JADX INFO: compiled from: FragmentManagerViewModel.java */
    class a implements androidx.lifecycle.v.a {
        a() {
        }

        @Override // androidx.lifecycle.v.a
        public <T extends androidx.lifecycle.u> T a(Class<T> cls) {
            return new q(true);
        }
    }

    q(boolean z) {
        this.f1606g = z;
    }

    static q i(androidx.lifecycle.w wVar) {
        return (q) new androidx.lifecycle.v(wVar, f1602c).a(q.class);
    }

    @Override // androidx.lifecycle.u
    protected void d() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "onCleared called for " + this);
        }
        this.f1607h = true;
    }

    void e(Fragment fragment) {
        if (this.j) {
            if (n.E0(2)) {
                Log.v("FragmentManager", "Ignoring addRetainedFragment as the state is already saved");
            }
        } else {
            if (this.f1603d.containsKey(fragment.f1399h)) {
                return;
            }
            this.f1603d.put(fragment.f1399h, fragment);
            if (n.E0(2)) {
                Log.v("FragmentManager", "Updating retained Fragments: Added " + fragment);
            }
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || q.class != obj.getClass()) {
            return false;
        }
        q qVar = (q) obj;
        return this.f1603d.equals(qVar.f1603d) && this.f1604e.equals(qVar.f1604e) && this.f1605f.equals(qVar.f1605f);
    }

    void f(Fragment fragment) {
        if (n.E0(3)) {
            Log.d("FragmentManager", "Clearing non-config state for " + fragment);
        }
        q qVar = this.f1604e.get(fragment.f1399h);
        if (qVar != null) {
            qVar.d();
            this.f1604e.remove(fragment.f1399h);
        }
        androidx.lifecycle.w wVar = this.f1605f.get(fragment.f1399h);
        if (wVar != null) {
            wVar.a();
            this.f1605f.remove(fragment.f1399h);
        }
    }

    Fragment g(String str) {
        return this.f1603d.get(str);
    }

    q h(Fragment fragment) {
        q qVar = this.f1604e.get(fragment.f1399h);
        if (qVar != null) {
            return qVar;
        }
        q qVar2 = new q(this.f1606g);
        this.f1604e.put(fragment.f1399h, qVar2);
        return qVar2;
    }

    public int hashCode() {
        return (((this.f1603d.hashCode() * 31) + this.f1604e.hashCode()) * 31) + this.f1605f.hashCode();
    }

    Collection<Fragment> j() {
        return new ArrayList(this.f1603d.values());
    }

    androidx.lifecycle.w k(Fragment fragment) {
        androidx.lifecycle.w wVar = this.f1605f.get(fragment.f1399h);
        if (wVar != null) {
            return wVar;
        }
        androidx.lifecycle.w wVar2 = new androidx.lifecycle.w();
        this.f1605f.put(fragment.f1399h, wVar2);
        return wVar2;
    }

    boolean l() {
        return this.f1607h;
    }

    void m(Fragment fragment) {
        if (this.j) {
            if (n.E0(2)) {
                Log.v("FragmentManager", "Ignoring removeRetainedFragment as the state is already saved");
                return;
            }
            return;
        }
        if ((this.f1603d.remove(fragment.f1399h) != null) && n.E0(2)) {
            Log.v("FragmentManager", "Updating retained Fragments: Removed " + fragment);
        }
    }

    void n(boolean z) {
        this.j = z;
    }

    boolean o(Fragment fragment) {
        if (this.f1603d.containsKey(fragment.f1399h)) {
            return this.f1606g ? this.f1607h : !this.f1608i;
        }
        return true;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("FragmentManagerViewModel{");
        sb.append(Integer.toHexString(System.identityHashCode(this)));
        sb.append("} Fragments (");
        Iterator<Fragment> it = this.f1603d.values().iterator();
        while (it.hasNext()) {
            sb.append(it.next());
            if (it.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append(") Child Non Config (");
        Iterator<String> it2 = this.f1604e.keySet().iterator();
        while (it2.hasNext()) {
            sb.append(it2.next());
            if (it2.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append(") ViewModelStores (");
        Iterator<String> it3 = this.f1605f.keySet().iterator();
        while (it3.hasNext()) {
            sb.append(it3.next());
            if (it3.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append(')');
        return sb.toString();
    }
}
