package androidx.fragment.app;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: FragmentStore.java */
/* JADX INFO: loaded from: classes.dex */
class w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ArrayList<Fragment> f1630a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final HashMap<String, v> f1631b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private q f1632c;

    w() {
    }

    void a(Fragment fragment) {
        if (this.f1630a.contains(fragment)) {
            throw new IllegalStateException("Fragment already added: " + fragment);
        }
        synchronized (this.f1630a) {
            this.f1630a.add(fragment);
        }
        fragment.n = true;
    }

    void b() {
        this.f1631b.values().removeAll(Collections.singleton(null));
    }

    boolean c(String str) {
        return this.f1631b.get(str) != null;
    }

    void d(int i2) {
        for (v vVar : this.f1631b.values()) {
            if (vVar != null) {
                vVar.t(i2);
            }
        }
    }

    void e(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        String str2 = str + "    ";
        if (!this.f1631b.isEmpty()) {
            printWriter.print(str);
            printWriter.println("Active Fragments:");
            for (v vVar : this.f1631b.values()) {
                printWriter.print(str);
                if (vVar != null) {
                    Fragment fragmentK = vVar.k();
                    printWriter.println(fragmentK);
                    fragmentK.k(str2, fileDescriptor, printWriter, strArr);
                } else {
                    printWriter.println("null");
                }
            }
        }
        int size = this.f1630a.size();
        if (size > 0) {
            printWriter.print(str);
            printWriter.println("Added Fragments:");
            for (int i2 = 0; i2 < size; i2++) {
                Fragment fragment = this.f1630a.get(i2);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i2);
                printWriter.print(": ");
                printWriter.println(fragment.toString());
            }
        }
    }

    Fragment f(String str) {
        v vVar = this.f1631b.get(str);
        if (vVar != null) {
            return vVar.k();
        }
        return null;
    }

    Fragment g(int i2) {
        for (int size = this.f1630a.size() - 1; size >= 0; size--) {
            Fragment fragment = this.f1630a.get(size);
            if (fragment != null && fragment.y == i2) {
                return fragment;
            }
        }
        for (v vVar : this.f1631b.values()) {
            if (vVar != null) {
                Fragment fragmentK = vVar.k();
                if (fragmentK.y == i2) {
                    return fragmentK;
                }
            }
        }
        return null;
    }

    Fragment h(String str) {
        if (str != null) {
            for (int size = this.f1630a.size() - 1; size >= 0; size--) {
                Fragment fragment = this.f1630a.get(size);
                if (fragment != null && str.equals(fragment.A)) {
                    return fragment;
                }
            }
        }
        if (str == null) {
            return null;
        }
        for (v vVar : this.f1631b.values()) {
            if (vVar != null) {
                Fragment fragmentK = vVar.k();
                if (str.equals(fragmentK.A)) {
                    return fragmentK;
                }
            }
        }
        return null;
    }

    Fragment i(String str) {
        Fragment fragmentN;
        for (v vVar : this.f1631b.values()) {
            if (vVar != null && (fragmentN = vVar.k().n(str)) != null) {
                return fragmentN;
            }
        }
        return null;
    }

    int j(Fragment fragment) {
        View view;
        View view2;
        ViewGroup viewGroup = fragment.I;
        if (viewGroup == null) {
            return -1;
        }
        int iIndexOf = this.f1630a.indexOf(fragment);
        for (int i2 = iIndexOf - 1; i2 >= 0; i2--) {
            Fragment fragment2 = this.f1630a.get(i2);
            if (fragment2.I == viewGroup && (view2 = fragment2.J) != null) {
                return viewGroup.indexOfChild(view2) + 1;
            }
        }
        while (true) {
            iIndexOf++;
            if (iIndexOf >= this.f1630a.size()) {
                return -1;
            }
            Fragment fragment3 = this.f1630a.get(iIndexOf);
            if (fragment3.I == viewGroup && (view = fragment3.J) != null) {
                return viewGroup.indexOfChild(view);
            }
        }
    }

    List<v> k() {
        ArrayList arrayList = new ArrayList();
        for (v vVar : this.f1631b.values()) {
            if (vVar != null) {
                arrayList.add(vVar);
            }
        }
        return arrayList;
    }

    List<Fragment> l() {
        ArrayList arrayList = new ArrayList();
        for (v vVar : this.f1631b.values()) {
            if (vVar != null) {
                arrayList.add(vVar.k());
            } else {
                arrayList.add(null);
            }
        }
        return arrayList;
    }

    v m(String str) {
        return this.f1631b.get(str);
    }

    List<Fragment> n() {
        ArrayList arrayList;
        if (this.f1630a.isEmpty()) {
            return Collections.emptyList();
        }
        synchronized (this.f1630a) {
            arrayList = new ArrayList(this.f1630a);
        }
        return arrayList;
    }

    q o() {
        return this.f1632c;
    }

    void p(v vVar) {
        Fragment fragmentK = vVar.k();
        if (c(fragmentK.f1399h)) {
            return;
        }
        this.f1631b.put(fragmentK.f1399h, vVar);
        if (fragmentK.E) {
            if (fragmentK.D) {
                this.f1632c.e(fragmentK);
            } else {
                this.f1632c.m(fragmentK);
            }
            fragmentK.E = false;
        }
        if (n.E0(2)) {
            Log.v("FragmentManager", "Added fragment to active set " + fragmentK);
        }
    }

    void q(v vVar) {
        Fragment fragmentK = vVar.k();
        if (fragmentK.D) {
            this.f1632c.m(fragmentK);
        }
        if (this.f1631b.put(fragmentK.f1399h, null) != null && n.E0(2)) {
            Log.v("FragmentManager", "Removed fragment from active set " + fragmentK);
        }
    }

    void r() {
        Iterator<Fragment> it = this.f1630a.iterator();
        while (it.hasNext()) {
            v vVar = this.f1631b.get(it.next().f1399h);
            if (vVar != null) {
                vVar.m();
            }
        }
        for (v vVar2 : this.f1631b.values()) {
            if (vVar2 != null) {
                vVar2.m();
                Fragment fragmentK = vVar2.k();
                if (fragmentK.o && !fragmentK.i0()) {
                    q(vVar2);
                }
            }
        }
    }

    void s(Fragment fragment) {
        synchronized (this.f1630a) {
            this.f1630a.remove(fragment);
        }
        fragment.n = false;
    }

    void t() {
        this.f1631b.clear();
    }

    void u(List<String> list) {
        this.f1630a.clear();
        if (list != null) {
            for (String str : list) {
                Fragment fragmentF = f(str);
                if (fragmentF == null) {
                    throw new IllegalStateException("No instantiated fragment for (" + str + ")");
                }
                if (n.E0(2)) {
                    Log.v("FragmentManager", "restoreSaveState: added (" + str + "): " + fragmentF);
                }
                a(fragmentF);
            }
        }
    }

    ArrayList<u> v() {
        ArrayList<u> arrayList = new ArrayList<>(this.f1631b.size());
        for (v vVar : this.f1631b.values()) {
            if (vVar != null) {
                Fragment fragmentK = vVar.k();
                u uVarR = vVar.r();
                arrayList.add(uVarR);
                if (n.E0(2)) {
                    Log.v("FragmentManager", "Saved state of " + fragmentK + ": " + uVarR.n);
                }
            }
        }
        return arrayList;
    }

    ArrayList<String> w() {
        synchronized (this.f1630a) {
            if (this.f1630a.isEmpty()) {
                return null;
            }
            ArrayList<String> arrayList = new ArrayList<>(this.f1630a.size());
            for (Fragment fragment : this.f1630a) {
                arrayList.add(fragment.f1399h);
                if (n.E0(2)) {
                    Log.v("FragmentManager", "saveAllState: adding fragment (" + fragment.f1399h + "): " + fragment);
                }
            }
            return arrayList;
        }
    }

    void x(q qVar) {
        this.f1632c = qVar;
    }
}
