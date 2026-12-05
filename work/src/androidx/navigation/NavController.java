package androidx.navigation;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import androidx.activity.OnBackPressedDispatcher;
import androidx.lifecycle.w;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public class NavController {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f1790a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Activity f1791b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private n f1792c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    k f1793d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Bundle f1794e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Parcelable[] f1795f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f1796g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private androidx.lifecycle.k f1798i;
    private g j;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final Deque<e> f1797h = new ArrayDeque();
    private s k = new s();
    private final CopyOnWriteArrayList<b> l = new CopyOnWriteArrayList<>();
    private final androidx.lifecycle.j m = new androidx.lifecycle.i() { // from class: androidx.navigation.NavController.1
        @Override // androidx.lifecycle.i
        public void d(androidx.lifecycle.k kVar, androidx.lifecycle.g.b bVar) {
            NavController navController = NavController.this;
            if (navController.f1793d != null) {
                Iterator<e> it = navController.f1797h.iterator();
                while (it.hasNext()) {
                    it.next().h(bVar);
                }
            }
        }
    };
    private final androidx.activity.b n = new a(false);
    private boolean o = true;

    class a extends androidx.activity.b {
        a(boolean z) {
            super(z);
        }

        @Override // androidx.activity.b
        public void b() {
            NavController.this.m();
        }
    }

    public interface b {
        void a(NavController navController, j jVar, Bundle bundle);
    }

    public NavController(Context context) {
        this.f1790a = context;
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) {
                this.f1791b = (Activity) context;
                break;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
        s sVar = this.k;
        sVar.a(new l(sVar));
        this.k.a(new androidx.navigation.a(this.f1790a));
    }

    private boolean a() {
        while (!this.f1797h.isEmpty() && (this.f1797h.peekLast().e() instanceof k) && o(this.f1797h.peekLast().e().i(), true)) {
        }
        if (this.f1797h.isEmpty()) {
            return false;
        }
        j jVarE = this.f1797h.peekLast().e();
        j jVarK = null;
        if (jVarE instanceof androidx.navigation.b) {
            Iterator<e> itDescendingIterator = this.f1797h.descendingIterator();
            while (itDescendingIterator.hasNext()) {
                j jVarE2 = itDescendingIterator.next().e();
                if (!(jVarE2 instanceof k) && !(jVarE2 instanceof androidx.navigation.b)) {
                    jVarK = jVarE2;
                    break;
                }
            }
        }
        HashMap map = new HashMap();
        Iterator<e> itDescendingIterator2 = this.f1797h.descendingIterator();
        while (itDescendingIterator2.hasNext()) {
            e next = itDescendingIterator2.next();
            androidx.lifecycle.g.c cVarF = next.f();
            j jVarE3 = next.e();
            if (jVarE != null && jVarE3.i() == jVarE.i()) {
                androidx.lifecycle.g.c cVar = androidx.lifecycle.g.c.RESUMED;
                if (cVarF != cVar) {
                    map.put(next, cVar);
                }
                jVarE = jVarE.k();
            } else if (jVarK == null || jVarE3.i() != jVarK.i()) {
                next.k(androidx.lifecycle.g.c.CREATED);
            } else {
                if (cVarF == androidx.lifecycle.g.c.RESUMED) {
                    next.k(androidx.lifecycle.g.c.STARTED);
                } else {
                    androidx.lifecycle.g.c cVar2 = androidx.lifecycle.g.c.STARTED;
                    if (cVarF != cVar2) {
                        map.put(next, cVar2);
                    }
                }
                jVarK = jVarK.k();
            }
        }
        for (e eVar : this.f1797h) {
            androidx.lifecycle.g.c cVar3 = (androidx.lifecycle.g.c) map.get(eVar);
            if (cVar3 != null) {
                eVar.k(cVar3);
            } else {
                eVar.l();
            }
        }
        e eVarPeekLast = this.f1797h.peekLast();
        Iterator<b> it = this.l.iterator();
        while (it.hasNext()) {
            it.next().a(this, eVarPeekLast.e(), eVarPeekLast.b());
        }
        return true;
    }

    private String d(int[] iArr) {
        k kVar;
        k kVar2 = this.f1793d;
        int i2 = 0;
        while (true) {
            j jVarT = null;
            if (i2 >= iArr.length) {
                return null;
            }
            int i3 = iArr[i2];
            if (i2 != 0) {
                jVarT = kVar2.t(i3);
            } else if (this.f1793d.i() == i3) {
                jVarT = this.f1793d;
            }
            if (jVarT == null) {
                return j.h(this.f1790a, i3);
            }
            if (i2 != iArr.length - 1) {
                while (true) {
                    kVar = (k) jVarT;
                    if (!(kVar.t(kVar.w()) instanceof k)) {
                        break;
                    }
                    jVarT = kVar.t(kVar.w());
                }
                kVar2 = kVar;
            }
            i2++;
        }
    }

    private int g() {
        Iterator<e> it = this.f1797h.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            if (!(it.next().e() instanceof k)) {
                i2++;
            }
        }
        return i2;
    }

    private void k(j jVar, Bundle bundle, o oVar, r.a aVar) {
        boolean z = false;
        boolean zO = (oVar == null || oVar.e() == -1) ? false : o(oVar.e(), oVar.f());
        r rVarE = this.k.e(jVar.j());
        Bundle bundleD = jVar.d(bundle);
        j jVarB = rVarE.b(jVar, bundleD, oVar, aVar);
        if (jVarB != null) {
            if (!(jVarB instanceof androidx.navigation.b)) {
                while (!this.f1797h.isEmpty() && (this.f1797h.peekLast().e() instanceof androidx.navigation.b) && o(this.f1797h.peekLast().e().i(), true)) {
                }
            }
            ArrayDeque arrayDeque = new ArrayDeque();
            if (jVar instanceof k) {
                j jVar2 = jVarB;
                while (true) {
                    k kVarK = jVar2.k();
                    if (kVarK != null) {
                        arrayDeque.addFirst(new e(this.f1790a, kVarK, bundleD, this.f1798i, this.j));
                        if (!this.f1797h.isEmpty() && this.f1797h.getLast().e() == kVarK) {
                            o(kVarK.i(), true);
                        }
                    }
                    if (kVarK == null || kVarK == jVar) {
                        break;
                    } else {
                        jVar2 = kVarK;
                    }
                }
            }
            j jVarE = arrayDeque.isEmpty() ? jVarB : ((e) arrayDeque.getFirst()).e();
            while (jVarE != null && c(jVarE.i()) == null) {
                jVarE = jVarE.k();
                if (jVarE != null) {
                    arrayDeque.addFirst(new e(this.f1790a, jVarE, bundleD, this.f1798i, this.j));
                }
            }
            j jVarE2 = arrayDeque.isEmpty() ? jVarB : ((e) arrayDeque.getLast()).e();
            while (!this.f1797h.isEmpty() && (this.f1797h.getLast().e() instanceof k) && ((k) this.f1797h.getLast().e()).u(jVarE2.i(), false) == null && o(this.f1797h.getLast().e().i(), true)) {
            }
            this.f1797h.addAll(arrayDeque);
            if (this.f1797h.isEmpty() || this.f1797h.getFirst().e() != this.f1793d) {
                this.f1797h.addFirst(new e(this.f1790a, this.f1793d, bundleD, this.f1798i, this.j));
            }
            this.f1797h.add(new e(this.f1790a, jVarB, jVarB.d(bundleD), this.f1798i, this.j));
        } else if (oVar != null && oVar.g()) {
            e eVarPeekLast = this.f1797h.peekLast();
            if (eVarPeekLast != null) {
                eVarPeekLast.i(bundleD);
            }
            z = true;
        }
        x();
        if (zO || jVarB != null || z) {
            a();
        }
    }

    private void l(Bundle bundle) {
        Activity activity;
        ArrayList<String> stringArrayList;
        Bundle bundle2 = this.f1794e;
        if (bundle2 != null && (stringArrayList = bundle2.getStringArrayList("android-support-nav:controller:navigatorState:names")) != null) {
            for (String str : stringArrayList) {
                r rVarE = this.k.e(str);
                Bundle bundle3 = this.f1794e.getBundle(str);
                if (bundle3 != null) {
                    rVarE.c(bundle3);
                }
            }
        }
        Parcelable[] parcelableArr = this.f1795f;
        boolean z = false;
        if (parcelableArr != null) {
            for (Parcelable parcelable : parcelableArr) {
                f fVar = (f) parcelable;
                j jVarC = c(fVar.k());
                if (jVarC == null) {
                    throw new IllegalStateException("Restoring the Navigation back stack failed: destination " + j.h(this.f1790a, fVar.k()) + " cannot be found from the current destination " + f());
                }
                Bundle bundleJ = fVar.j();
                if (bundleJ != null) {
                    bundleJ.setClassLoader(this.f1790a.getClassLoader());
                }
                this.f1797h.add(new e(this.f1790a, jVarC, bundleJ, this.f1798i, this.j, fVar.m(), fVar.l()));
            }
            x();
            this.f1795f = null;
        }
        if (this.f1793d == null || !this.f1797h.isEmpty()) {
            a();
            return;
        }
        if (!this.f1796g && (activity = this.f1791b) != null && j(activity.getIntent())) {
            z = true;
        }
        if (z) {
            return;
        }
        k(this.f1793d, bundle, null, null);
    }

    private void x() {
        this.n.f(this.o && g() > 1);
    }

    void b(boolean z) {
        this.o = z;
        x();
    }

    j c(int i2) {
        k kVar = this.f1793d;
        if (kVar == null) {
            return null;
        }
        if (kVar.i() == i2) {
            return this.f1793d;
        }
        k kVarE = this.f1797h.isEmpty() ? this.f1793d : this.f1797h.getLast().e();
        return (kVarE instanceof k ? kVarE : kVarE.k()).t(i2);
    }

    public e e() {
        if (this.f1797h.isEmpty()) {
            return null;
        }
        return this.f1797h.getLast();
    }

    public j f() {
        e eVarE = e();
        if (eVarE != null) {
            return eVarE.e();
        }
        return null;
    }

    public n h() {
        if (this.f1792c == null) {
            this.f1792c = new n(this.f1790a, this.k);
        }
        return this.f1792c;
    }

    public s i() {
        return this.k;
    }

    public boolean j(Intent intent) {
        j.a aVarL;
        k kVar;
        if (intent == null) {
            return false;
        }
        Bundle extras = intent.getExtras();
        int[] intArray = extras != null ? extras.getIntArray("android-support-nav:controller:deepLinkIds") : null;
        Bundle bundle = new Bundle();
        Bundle bundle2 = extras != null ? extras.getBundle("android-support-nav:controller:deepLinkExtras") : null;
        if (bundle2 != null) {
            bundle.putAll(bundle2);
        }
        if ((intArray == null || intArray.length == 0) && intent.getData() != null && (aVarL = this.f1793d.l(new i(intent))) != null) {
            j jVarB = aVarL.b();
            int[] iArrE = jVarB.e();
            bundle.putAll(jVarB.d(aVarL.c()));
            intArray = iArrE;
        }
        if (intArray == null || intArray.length == 0) {
            return false;
        }
        String strD = d(intArray);
        if (strD != null) {
            Log.i("NavController", "Could not find destination " + strD + " in the navigation graph, ignoring the deep link from " + intent);
            return false;
        }
        bundle.putParcelable("android-support-nav:controller:deepLinkIntent", intent);
        int flags = intent.getFlags();
        int i2 = 268435456 & flags;
        if (i2 != 0 && (flags & 32768) == 0) {
            intent.addFlags(32768);
            androidx.core.app.o.f(this.f1790a).b(intent).g();
            Activity activity = this.f1791b;
            if (activity != null) {
                activity.finish();
                this.f1791b.overridePendingTransition(0, 0);
            }
            return true;
        }
        if (i2 != 0) {
            if (!this.f1797h.isEmpty()) {
                o(this.f1793d.i(), true);
            }
            int i3 = 0;
            while (i3 < intArray.length) {
                int i4 = i3 + 1;
                int i5 = intArray[i3];
                j jVarC = c(i5);
                if (jVarC == null) {
                    throw new IllegalStateException("Deep Linking failed: destination " + j.h(this.f1790a, i5) + " cannot be found from the current destination " + f());
                }
                k(jVarC, bundle, new o.a().b(0).c(0).a(), null);
                i3 = i4;
            }
            return true;
        }
        k kVar2 = this.f1793d;
        int i6 = 0;
        while (i6 < intArray.length) {
            int i7 = intArray[i6];
            j jVarT = i6 == 0 ? this.f1793d : kVar2.t(i7);
            if (jVarT == null) {
                throw new IllegalStateException("Deep Linking failed: destination " + j.h(this.f1790a, i7) + " cannot be found in graph " + kVar2);
            }
            if (i6 != intArray.length - 1) {
                while (true) {
                    kVar = (k) jVarT;
                    if (!(kVar.t(kVar.w()) instanceof k)) {
                        break;
                    }
                    jVarT = kVar.t(kVar.w());
                }
                kVar2 = kVar;
            } else {
                k(jVarT, jVarT.d(bundle), new o.a().g(this.f1793d.i(), true).b(0).c(0).a(), null);
            }
            i6++;
        }
        this.f1796g = true;
        return true;
    }

    public boolean m() {
        if (this.f1797h.isEmpty()) {
            return false;
        }
        return n(f().i(), true);
    }

    public boolean n(int i2, boolean z) {
        return o(i2, z) && a();
    }

    boolean o(int i2, boolean z) {
        boolean z2;
        boolean z3 = false;
        if (this.f1797h.isEmpty()) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<e> itDescendingIterator = this.f1797h.descendingIterator();
        while (true) {
            if (!itDescendingIterator.hasNext()) {
                z2 = false;
                break;
            }
            j jVarE = itDescendingIterator.next().e();
            r rVarE = this.k.e(jVarE.j());
            if (z || jVarE.i() != i2) {
                arrayList.add(rVarE);
            }
            if (jVarE.i() == i2) {
                z2 = true;
                break;
            }
        }
        if (!z2) {
            Log.i("NavController", "Ignoring popBackStack to destination " + j.h(this.f1790a, i2) + " as it was not found on the current back stack");
            return false;
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext() && ((r) it.next()).e()) {
            e eVarRemoveLast = this.f1797h.removeLast();
            if (eVarRemoveLast.a().b().a(androidx.lifecycle.g.c.CREATED)) {
                eVarRemoveLast.k(androidx.lifecycle.g.c.DESTROYED);
            }
            g gVar = this.j;
            if (gVar != null) {
                gVar.e(eVarRemoveLast.f1821g);
            }
            z3 = true;
        }
        x();
        return z3;
    }

    public void p(Bundle bundle) {
        if (bundle == null) {
            return;
        }
        bundle.setClassLoader(this.f1790a.getClassLoader());
        this.f1794e = bundle.getBundle("android-support-nav:controller:navigatorState");
        this.f1795f = bundle.getParcelableArray("android-support-nav:controller:backStack");
        this.f1796g = bundle.getBoolean("android-support-nav:controller:deepLinkHandled");
    }

    public Bundle q() {
        Bundle bundle;
        ArrayList<String> arrayList = new ArrayList<>();
        Bundle bundle2 = new Bundle();
        for (Map.Entry<String, r<? extends j>> entry : this.k.f().entrySet()) {
            String key = entry.getKey();
            Bundle bundleD = entry.getValue().d();
            if (bundleD != null) {
                arrayList.add(key);
                bundle2.putBundle(key, bundleD);
            }
        }
        if (arrayList.isEmpty()) {
            bundle = null;
        } else {
            bundle = new Bundle();
            bundle2.putStringArrayList("android-support-nav:controller:navigatorState:names", arrayList);
            bundle.putBundle("android-support-nav:controller:navigatorState", bundle2);
        }
        if (!this.f1797h.isEmpty()) {
            if (bundle == null) {
                bundle = new Bundle();
            }
            Parcelable[] parcelableArr = new Parcelable[this.f1797h.size()];
            int i2 = 0;
            Iterator<e> it = this.f1797h.iterator();
            while (it.hasNext()) {
                parcelableArr[i2] = new f(it.next());
                i2++;
            }
            bundle.putParcelableArray("android-support-nav:controller:backStack", parcelableArr);
        }
        if (this.f1796g) {
            if (bundle == null) {
                bundle = new Bundle();
            }
            bundle.putBoolean("android-support-nav:controller:deepLinkHandled", this.f1796g);
        }
        return bundle;
    }

    public void r(int i2) {
        s(i2, null);
    }

    public void s(int i2, Bundle bundle) {
        t(h().c(i2), bundle);
    }

    public void t(k kVar, Bundle bundle) {
        k kVar2 = this.f1793d;
        if (kVar2 != null) {
            o(kVar2.i(), true);
        }
        this.f1793d = kVar;
        l(bundle);
    }

    void u(androidx.lifecycle.k kVar) {
        if (kVar == this.f1798i) {
            return;
        }
        this.f1798i = kVar;
        kVar.a().a(this.m);
    }

    void v(OnBackPressedDispatcher onBackPressedDispatcher) {
        if (this.f1798i == null) {
            throw new IllegalStateException("You must call setLifecycleOwner() before calling setOnBackPressedDispatcher()");
        }
        this.n.d();
        onBackPressedDispatcher.a(this.f1798i, this.n);
        this.f1798i.a().c(this.m);
        this.f1798i.a().a(this.m);
    }

    void w(w wVar) {
        if (this.j == g.f(wVar)) {
            return;
        }
        if (!this.f1797h.isEmpty()) {
            throw new IllegalStateException("ViewModelStore should be set before setGraph call");
        }
        this.j = g.f(wVar);
    }
}
