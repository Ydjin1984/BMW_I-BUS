package androidx.fragment.app;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Looper;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import androidx.activity.OnBackPressedDispatcher;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: FragmentManager.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static boolean f1562a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static boolean f1563b = true;
    private androidx.activity.result.c<Intent> B;
    private androidx.activity.result.c<androidx.activity.result.f> C;
    private androidx.activity.result.c<String[]> D;
    private boolean F;
    private boolean G;
    private boolean H;
    private boolean I;
    private boolean J;
    private ArrayList<androidx.fragment.app.a> K;
    private ArrayList<Boolean> L;
    private ArrayList<Fragment> M;
    private ArrayList<q> N;
    private androidx.fragment.app.q O;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f1565d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    ArrayList<androidx.fragment.app.a> f1567f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ArrayList<Fragment> f1568g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private OnBackPressedDispatcher f1570i;
    private ArrayList<InterfaceC0029n> n;
    private androidx.fragment.app.k<?> t;
    private androidx.fragment.app.g u;
    private Fragment v;
    Fragment w;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final ArrayList<o> f1564c = new ArrayList<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final w f1566e = new w();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final androidx.fragment.app.l f1569h = new androidx.fragment.app.l(this);
    private final androidx.activity.b j = new c(false);
    private final AtomicInteger k = new AtomicInteger();
    private final Map<String, Bundle> l = Collections.synchronizedMap(new HashMap());
    private final Map<String, ?> m = Collections.synchronizedMap(new HashMap());
    private Map<Fragment, HashSet<b.g.h.b>> o = Collections.synchronizedMap(new HashMap());
    private final y.g p = new d();
    private final androidx.fragment.app.m q = new androidx.fragment.app.m(this);
    private final CopyOnWriteArrayList<r> r = new CopyOnWriteArrayList<>();
    int s = -1;
    private androidx.fragment.app.j x = null;
    private androidx.fragment.app.j y = new e();
    private e0 z = null;
    private e0 A = new f();
    ArrayDeque<m> E = new ArrayDeque<>();
    private Runnable P = new g();

    /* JADX INFO: compiled from: FragmentManager.java */
    class a implements androidx.activity.result.b<androidx.activity.result.a> {
        a() {
        }

        @Override // androidx.activity.result.b
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(androidx.activity.result.a aVar) {
            m mVarPollFirst = n.this.E.pollFirst();
            if (mVarPollFirst == null) {
                Log.w("FragmentManager", "No IntentSenders were started for " + this);
                return;
            }
            String str = mVarPollFirst.f1585b;
            int i2 = mVarPollFirst.f1586c;
            Fragment fragmentI = n.this.f1566e.i(str);
            if (fragmentI != null) {
                fragmentI.q0(i2, aVar.k(), aVar.j());
                return;
            }
            Log.w("FragmentManager", "Intent Sender result delivered for unknown Fragment " + str);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class b implements androidx.activity.result.b<Map<String, Boolean>> {
        b() {
        }

        @Override // androidx.activity.result.b
        @SuppressLint({"SyntheticAccessor"})
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(Map<String, Boolean> map) {
            String[] strArr = (String[]) map.keySet().toArray(new String[0]);
            ArrayList arrayList = new ArrayList(map.values());
            int[] iArr = new int[arrayList.size()];
            for (int i2 = 0; i2 < arrayList.size(); i2++) {
                iArr[i2] = ((Boolean) arrayList.get(i2)).booleanValue() ? 0 : -1;
            }
            m mVarPollFirst = n.this.E.pollFirst();
            if (mVarPollFirst == null) {
                Log.w("FragmentManager", "No permissions were requested for " + this);
                return;
            }
            String str = mVarPollFirst.f1585b;
            int i3 = mVarPollFirst.f1586c;
            Fragment fragmentI = n.this.f1566e.i(str);
            if (fragmentI != null) {
                fragmentI.P0(i3, strArr, iArr);
                return;
            }
            Log.w("FragmentManager", "Permission request result delivered for unknown Fragment " + str);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class c extends androidx.activity.b {
        c(boolean z) {
            super(z);
        }

        @Override // androidx.activity.b
        public void b() {
            n.this.A0();
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class d implements y.g {
        d() {
        }

        @Override // androidx.fragment.app.y.g
        public void a(Fragment fragment, b.g.h.b bVar) {
            if (bVar.b()) {
                return;
            }
            n.this.Z0(fragment, bVar);
        }

        @Override // androidx.fragment.app.y.g
        public void b(Fragment fragment, b.g.h.b bVar) {
            n.this.f(fragment, bVar);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class e extends androidx.fragment.app.j {
        e() {
        }

        @Override // androidx.fragment.app.j
        public Fragment a(ClassLoader classLoader, String str) {
            return n.this.s0().e(n.this.s0().j(), str, null);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class f implements e0 {
        f() {
        }

        @Override // androidx.fragment.app.e0
        public d0 a(ViewGroup viewGroup) {
            return new androidx.fragment.app.c(viewGroup);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class g implements Runnable {
        g() {
        }

        @Override // java.lang.Runnable
        public void run() {
            n.this.a0(true);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class h extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ ViewGroup f1578a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f1579b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Fragment f1580c;

        h(ViewGroup viewGroup, View view, Fragment fragment) {
            this.f1578a = viewGroup;
            this.f1579b = view;
            this.f1580c = fragment;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f1578a.endViewTransition(this.f1579b);
            animator.removeListener(this);
            Fragment fragment = this.f1580c;
            View view = fragment.J;
            if (view == null || !fragment.B) {
                return;
            }
            view.setVisibility(8);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class i implements r {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Fragment f1582b;

        i(Fragment fragment) {
            this.f1582b = fragment;
        }

        @Override // androidx.fragment.app.r
        public void b(n nVar, Fragment fragment) {
            this.f1582b.t0(fragment);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    class j implements androidx.activity.result.b<androidx.activity.result.a> {
        j() {
        }

        @Override // androidx.activity.result.b
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(androidx.activity.result.a aVar) {
            m mVarPollFirst = n.this.E.pollFirst();
            if (mVarPollFirst == null) {
                Log.w("FragmentManager", "No Activities were started for result for " + this);
                return;
            }
            String str = mVarPollFirst.f1585b;
            int i2 = mVarPollFirst.f1586c;
            Fragment fragmentI = n.this.f1566e.i(str);
            if (fragmentI != null) {
                fragmentI.q0(i2, aVar.k(), aVar.j());
                return;
            }
            Log.w("FragmentManager", "Activity result delivered for unknown Fragment " + str);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    static class k extends androidx.activity.result.g.a<androidx.activity.result.f, androidx.activity.result.a> {
        k() {
        }

        @Override // androidx.activity.result.g.a
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public Intent a(Context context, androidx.activity.result.f fVar) {
            Bundle bundleExtra;
            Intent intent = new Intent("androidx.activity.result.contract.action.INTENT_SENDER_REQUEST");
            Intent intentJ = fVar.j();
            if (intentJ != null && (bundleExtra = intentJ.getBundleExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE")) != null) {
                intent.putExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE", bundleExtra);
                intentJ.removeExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE");
                if (intentJ.getBooleanExtra("androidx.fragment.extra.ACTIVITY_OPTIONS_BUNDLE", false)) {
                    fVar = new androidx.activity.result.f.b(fVar.m()).b(null).c(fVar.l(), fVar.k()).a();
                }
            }
            intent.putExtra("androidx.activity.result.contract.extra.INTENT_SENDER_REQUEST", fVar);
            if (n.E0(2)) {
                Log.v("FragmentManager", "CreateIntent created the following intent: " + intent);
            }
            return intent;
        }

        @Override // androidx.activity.result.g.a
        /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
        public androidx.activity.result.a c(int i2, Intent intent) {
            return new androidx.activity.result.a(i2, intent);
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    public static abstract class l {
    }

    /* JADX INFO: renamed from: androidx.fragment.app.n$n, reason: collision with other inner class name */
    /* JADX INFO: compiled from: FragmentManager.java */
    public interface InterfaceC0029n {
        void a();
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    interface o {
        boolean a(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2);
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    private class p implements o {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final String f1587a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final int f1588b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final int f1589c;

        p(String str, int i2, int i3) {
            this.f1587a = str;
            this.f1588b = i2;
            this.f1589c = i3;
        }

        @Override // androidx.fragment.app.n.o
        public boolean a(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2) {
            Fragment fragment = n.this.w;
            if (fragment == null || this.f1588b >= 0 || this.f1587a != null || !fragment.u().V0()) {
                return n.this.X0(arrayList, arrayList2, this.f1587a, this.f1588b, this.f1589c);
            }
            return false;
        }
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    static class q implements Fragment.h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final boolean f1591a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final androidx.fragment.app.a f1592b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f1593c;

        q(androidx.fragment.app.a aVar, boolean z) {
            this.f1591a = z;
            this.f1592b = aVar;
        }

        @Override // androidx.fragment.app.Fragment.h
        public void a() {
            int i2 = this.f1593c - 1;
            this.f1593c = i2;
            if (i2 != 0) {
                return;
            }
            this.f1592b.t.g1();
        }

        @Override // androidx.fragment.app.Fragment.h
        public void b() {
            this.f1593c++;
        }

        void c() {
            androidx.fragment.app.a aVar = this.f1592b;
            aVar.t.t(aVar, this.f1591a, false, false);
        }

        void d() {
            boolean z = this.f1593c > 0;
            for (Fragment fragment : this.f1592b.t.r0()) {
                fragment.I1(null);
                if (z && fragment.k0()) {
                    fragment.S1();
                }
            }
            androidx.fragment.app.a aVar = this.f1592b;
            aVar.t.t(aVar, this.f1591a, !z, true);
        }

        public boolean e() {
            return this.f1593c == 0;
        }
    }

    static boolean E0(int i2) {
        return f1562a || Log.isLoggable("FragmentManager", i2);
    }

    private boolean F0(Fragment fragment) {
        return (fragment.F && fragment.G) || fragment.w.n();
    }

    private void L(Fragment fragment) {
        if (fragment == null || !fragment.equals(f0(fragment.f1399h))) {
            return;
        }
        fragment.o1();
    }

    private void L0(b.d.b<Fragment> bVar) {
        int size = bVar.size();
        for (int i2 = 0; i2 < size; i2++) {
            Fragment fragmentI = bVar.i(i2);
            if (!fragmentI.n) {
                View viewW1 = fragmentI.w1();
                fragmentI.Q = viewW1.getAlpha();
                viewW1.setAlpha(0.0f);
            }
        }
    }

    private void S(int i2) {
        try {
            this.f1565d = true;
            this.f1566e.d(i2);
            N0(i2, false);
            if (f1563b) {
                Iterator<d0> it = r().iterator();
                while (it.hasNext()) {
                    it.next().j();
                }
            }
            this.f1565d = false;
            a0(true);
        } catch (Throwable th) {
            this.f1565d = false;
            throw th;
        }
    }

    private void V() {
        if (this.J) {
            this.J = false;
            m1();
        }
    }

    private boolean W0(String str, int i2, int i3) {
        a0(false);
        Z(true);
        Fragment fragment = this.w;
        if (fragment != null && i2 < 0 && str == null && fragment.u().V0()) {
            return true;
        }
        boolean zX0 = X0(this.K, this.L, str, i2, i3);
        if (zX0) {
            this.f1565d = true;
            try {
                b1(this.K, this.L);
                p();
            } catch (Throwable th) {
                p();
                throw th;
            }
        }
        n1();
        V();
        this.f1566e.b();
        return zX0;
    }

    private void X() {
        if (f1563b) {
            Iterator<d0> it = r().iterator();
            while (it.hasNext()) {
                it.next().j();
            }
        } else {
            if (this.o.isEmpty()) {
                return;
            }
            for (Fragment fragment : this.o.keySet()) {
                m(fragment);
                O0(fragment);
            }
        }
    }

    private int Y0(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2, int i2, int i3, b.d.b<Fragment> bVar) {
        int i4 = i3;
        for (int i5 = i3 - 1; i5 >= i2; i5--) {
            androidx.fragment.app.a aVar = arrayList.get(i5);
            boolean zBooleanValue = arrayList2.get(i5).booleanValue();
            if (aVar.H() && !aVar.F(arrayList, i5 + 1, i3)) {
                if (this.N == null) {
                    this.N = new ArrayList<>();
                }
                q qVar = new q(aVar, zBooleanValue);
                this.N.add(qVar);
                aVar.J(qVar);
                if (zBooleanValue) {
                    aVar.A();
                } else {
                    aVar.B(false);
                }
                i4--;
                if (i5 != i4) {
                    arrayList.remove(i5);
                    arrayList.add(i4, aVar);
                }
                d(bVar);
            }
        }
        return i4;
    }

    private void Z(boolean z) {
        if (this.f1565d) {
            throw new IllegalStateException("FragmentManager is already executing transactions");
        }
        if (this.t == null) {
            if (!this.I) {
                throw new IllegalStateException("FragmentManager has not been attached to a host.");
            }
            throw new IllegalStateException("FragmentManager has been destroyed");
        }
        if (Looper.myLooper() != this.t.k().getLooper()) {
            throw new IllegalStateException("Must be called from main thread of fragment host");
        }
        if (!z) {
            o();
        }
        if (this.K == null) {
            this.K = new ArrayList<>();
            this.L = new ArrayList<>();
        }
        this.f1565d = true;
        try {
            e0(null, null);
        } finally {
            this.f1565d = false;
        }
    }

    private void b1(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2) {
        if (arrayList.isEmpty()) {
            return;
        }
        if (arrayList.size() != arrayList2.size()) {
            throw new IllegalStateException("Internal error with the back stack records");
        }
        e0(arrayList, arrayList2);
        int size = arrayList.size();
        int i2 = 0;
        int i3 = 0;
        while (i2 < size) {
            if (!arrayList.get(i2).r) {
                if (i3 != i2) {
                    d0(arrayList, arrayList2, i3, i2);
                }
                i3 = i2 + 1;
                if (arrayList2.get(i2).booleanValue()) {
                    while (i3 < size && arrayList2.get(i3).booleanValue() && !arrayList.get(i3).r) {
                        i3++;
                    }
                }
                d0(arrayList, arrayList2, i2, i3);
                i2 = i3 - 1;
            }
            i2++;
        }
        if (i3 != size) {
            d0(arrayList, arrayList2, i3, size);
        }
    }

    private static void c0(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2, int i2, int i3) {
        while (i2 < i3) {
            androidx.fragment.app.a aVar = arrayList.get(i2);
            if (arrayList2.get(i2).booleanValue()) {
                aVar.w(-1);
                aVar.B(i2 == i3 + (-1));
            } else {
                aVar.w(1);
                aVar.A();
            }
            i2++;
        }
    }

    private void c1() {
        if (this.n != null) {
            for (int i2 = 0; i2 < this.n.size(); i2++) {
                this.n.get(i2).a();
            }
        }
    }

    private void d(b.d.b<Fragment> bVar) {
        int i2 = this.s;
        if (i2 < 1) {
            return;
        }
        int iMin = Math.min(i2, 5);
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment.f1394c < iMin) {
                P0(fragment, iMin);
                if (fragment.J != null && !fragment.B && fragment.O) {
                    bVar.add(fragment);
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4, types: [boolean, int] */
    private void d0(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2, int i2, int i3) {
        ?? r1;
        int i4;
        int i5;
        int iY0;
        boolean z;
        int i6;
        ArrayList<Boolean> arrayList3 = arrayList2;
        boolean z2 = arrayList.get(i2).r;
        ArrayList<Fragment> arrayList4 = this.M;
        if (arrayList4 == null) {
            this.M = new ArrayList<>();
        } else {
            arrayList4.clear();
        }
        this.M.addAll(this.f1566e.n());
        Fragment fragmentW0 = w0();
        boolean z3 = false;
        for (int i7 = i2; i7 < i3; i7++) {
            androidx.fragment.app.a aVar = arrayList.get(i7);
            fragmentW0 = !arrayList3.get(i7).booleanValue() ? aVar.C(this.M, fragmentW0) : aVar.K(this.M, fragmentW0);
            z3 = z3 || aVar.f1641i;
        }
        this.M.clear();
        if (z2 || this.s < 1) {
            r1 = 1;
        } else if (f1563b) {
            for (int i8 = i2; i8 < i3; i8++) {
                Iterator<x.a> it = arrayList.get(i8).f1635c.iterator();
                while (it.hasNext()) {
                    Fragment fragment = it.next().f1643b;
                    if (fragment != null && fragment.u != null) {
                        this.f1566e.p(v(fragment));
                    }
                }
            }
            r1 = 1;
        } else {
            r1 = 1;
            y.B(this.t.j(), this.u, arrayList, arrayList2, i2, i3, false, this.p);
        }
        c0(arrayList, arrayList2, i2, i3);
        if (f1563b) {
            boolean zBooleanValue = arrayList3.get(i3 - 1).booleanValue();
            for (int i9 = i2; i9 < i3; i9++) {
                androidx.fragment.app.a aVar2 = arrayList.get(i9);
                if (zBooleanValue) {
                    int size = aVar2.f1635c.size() - r1;
                    while (i6 >= 0) {
                        Fragment fragment2 = aVar2.f1635c.get(i6).f1643b;
                        if (fragment2 != null) {
                            i6 = size;
                            v(fragment2).m();
                        } else {
                            i6 = size;
                        }
                        i6--;
                    }
                    i6 = size;
                } else {
                    Iterator<x.a> it2 = aVar2.f1635c.iterator();
                    while (it2.hasNext()) {
                        Fragment fragment3 = it2.next().f1643b;
                        if (fragment3 != null) {
                            v(fragment3).m();
                        }
                    }
                }
            }
            N0(this.s, r1);
            for (d0 d0Var : s(arrayList, i2, i3)) {
                d0Var.r(zBooleanValue);
                d0Var.p();
                d0Var.g();
            }
            i4 = i3;
            arrayList3 = arrayList3;
        } else {
            if (z2) {
                b.d.b bVar = new b.d.b();
                d(bVar);
                i5 = 1;
                i4 = i3;
                iY0 = Y0(arrayList, arrayList2, i2, i3, bVar);
                L0(bVar);
            } else {
                i4 = i3;
                i5 = 1;
                iY0 = i4;
            }
            if (iY0 == i2 || !z2) {
                arrayList3 = arrayList3;
                i4 = i4;
            } else {
                if (this.s >= i5) {
                    z = true;
                    y.B(this.t.j(), this.u, arrayList, arrayList2, i2, iY0, true, this.p);
                } else {
                    z = true;
                }
                N0(this.s, z);
            }
        }
        for (int i10 = i2; i10 < i4; i10++) {
            androidx.fragment.app.a aVar3 = arrayList.get(i10);
            if (arrayList3.get(i10).booleanValue() && aVar3.v >= 0) {
                aVar3.v = -1;
            }
            aVar3.I();
        }
        if (z3) {
            c1();
        }
    }

    private void e0(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2) {
        int iIndexOf;
        int iIndexOf2;
        ArrayList<q> arrayList3 = this.N;
        int size = arrayList3 == null ? 0 : arrayList3.size();
        int i2 = 0;
        while (i2 < size) {
            q qVar = this.N.get(i2);
            if (arrayList != null && !qVar.f1591a && (iIndexOf2 = arrayList.indexOf(qVar.f1592b)) != -1 && arrayList2 != null && arrayList2.get(iIndexOf2).booleanValue()) {
                this.N.remove(i2);
                i2--;
                size--;
                qVar.c();
            } else if (qVar.e() || (arrayList != null && qVar.f1592b.F(arrayList, 0, arrayList.size()))) {
                this.N.remove(i2);
                i2--;
                size--;
                if (arrayList == null || qVar.f1591a || (iIndexOf = arrayList.indexOf(qVar.f1592b)) == -1 || arrayList2 == null || !arrayList2.get(iIndexOf).booleanValue()) {
                    qVar.d();
                } else {
                    qVar.c();
                }
            }
            i2++;
        }
    }

    static int e1(int i2) {
        if (i2 == 4097) {
            return 8194;
        }
        if (i2 != 4099) {
            return i2 != 8194 ? 0 : 4097;
        }
        return 4099;
    }

    private void j0() {
        if (f1563b) {
            Iterator<d0> it = r().iterator();
            while (it.hasNext()) {
                it.next().k();
            }
        } else if (this.N != null) {
            while (!this.N.isEmpty()) {
                this.N.remove(0).d();
            }
        }
    }

    private boolean k0(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2) {
        synchronized (this.f1564c) {
            if (this.f1564c.isEmpty()) {
                return false;
            }
            int size = this.f1564c.size();
            boolean zA = false;
            for (int i2 = 0; i2 < size; i2++) {
                zA |= this.f1564c.get(i2).a(arrayList, arrayList2);
            }
            this.f1564c.clear();
            this.t.k().removeCallbacks(this.P);
            return zA;
        }
    }

    private void k1(Fragment fragment) {
        ViewGroup viewGroupO0 = o0(fragment);
        if (viewGroupO0 == null || fragment.w() + fragment.z() + fragment.N() + fragment.O() <= 0) {
            return;
        }
        int i2 = b.l.b.f3355c;
        if (viewGroupO0.getTag(i2) == null) {
            viewGroupO0.setTag(i2, fragment);
        }
        ((Fragment) viewGroupO0.getTag(i2)).J1(fragment.M());
    }

    private void m(Fragment fragment) {
        HashSet<b.g.h.b> hashSet = this.o.get(fragment);
        if (hashSet != null) {
            Iterator<b.g.h.b> it = hashSet.iterator();
            while (it.hasNext()) {
                it.next().a();
            }
            hashSet.clear();
            w(fragment);
            this.o.remove(fragment);
        }
    }

    private androidx.fragment.app.q m0(Fragment fragment) {
        return this.O.h(fragment);
    }

    private void m1() {
        Iterator<v> it = this.f1566e.k().iterator();
        while (it.hasNext()) {
            S0(it.next());
        }
    }

    private void n1() {
        synchronized (this.f1564c) {
            if (this.f1564c.isEmpty()) {
                this.j.f(l0() > 0 && H0(this.v));
            } else {
                this.j.f(true);
            }
        }
    }

    private void o() {
        if (J0()) {
            throw new IllegalStateException("Can not perform this action after onSaveInstanceState");
        }
    }

    private ViewGroup o0(Fragment fragment) {
        ViewGroup viewGroup = fragment.I;
        if (viewGroup != null) {
            return viewGroup;
        }
        if (fragment.z > 0 && this.u.h()) {
            View viewG = this.u.g(fragment.z);
            if (viewG instanceof ViewGroup) {
                return (ViewGroup) viewG;
            }
        }
        return null;
    }

    private void p() {
        this.f1565d = false;
        this.L.clear();
        this.K.clear();
    }

    private Set<d0> r() {
        HashSet hashSet = new HashSet();
        Iterator<v> it = this.f1566e.k().iterator();
        while (it.hasNext()) {
            ViewGroup viewGroup = it.next().k().I;
            if (viewGroup != null) {
                hashSet.add(d0.o(viewGroup, x0()));
            }
        }
        return hashSet;
    }

    private Set<d0> s(ArrayList<androidx.fragment.app.a> arrayList, int i2, int i3) {
        ViewGroup viewGroup;
        HashSet hashSet = new HashSet();
        while (i2 < i3) {
            Iterator<x.a> it = arrayList.get(i2).f1635c.iterator();
            while (it.hasNext()) {
                Fragment fragment = it.next().f1643b;
                if (fragment != null && (viewGroup = fragment.I) != null) {
                    hashSet.add(d0.n(viewGroup, this));
                }
            }
            i2++;
        }
        return hashSet;
    }

    private void u(Fragment fragment) {
        Animator animator;
        if (fragment.J != null) {
            androidx.fragment.app.f.d dVarC = androidx.fragment.app.f.c(this.t.j(), fragment, !fragment.B, fragment.M());
            if (dVarC == null || (animator = dVarC.f1538b) == null) {
                if (dVarC != null) {
                    fragment.J.startAnimation(dVarC.f1537a);
                    dVarC.f1537a.start();
                }
                fragment.J.setVisibility((!fragment.B || fragment.h0()) ? 0 : 8);
                if (fragment.h0()) {
                    fragment.F1(false);
                }
            } else {
                animator.setTarget(fragment.J);
                if (!fragment.B) {
                    fragment.J.setVisibility(0);
                } else if (fragment.h0()) {
                    fragment.F1(false);
                } else {
                    ViewGroup viewGroup = fragment.I;
                    View view = fragment.J;
                    viewGroup.startViewTransition(view);
                    dVarC.f1538b.addListener(new h(viewGroup, view, fragment));
                }
                dVarC.f1538b.start();
            }
        }
        C0(fragment);
        fragment.P = false;
        fragment.F0(fragment.B);
    }

    private void w(Fragment fragment) {
        fragment.e1();
        this.q.n(fragment, false);
        fragment.I = null;
        fragment.J = null;
        fragment.V = null;
        fragment.W.n(null);
        fragment.q = false;
    }

    static Fragment y0(View view) {
        Object tag = view.getTag(b.l.b.f3353a);
        if (tag instanceof Fragment) {
            return (Fragment) tag;
        }
        return null;
    }

    void A(Configuration configuration) {
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null) {
                fragment.Y0(configuration);
            }
        }
    }

    void A0() {
        a0(true);
        if (this.j.c()) {
            V0();
        } else {
            this.f1570i.c();
        }
    }

    boolean B(MenuItem menuItem) {
        if (this.s < 1) {
            return false;
        }
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null && fragment.Z0(menuItem)) {
                return true;
            }
        }
        return false;
    }

    void B0(Fragment fragment) {
        if (E0(2)) {
            Log.v("FragmentManager", "hide: " + fragment);
        }
        if (fragment.B) {
            return;
        }
        fragment.B = true;
        fragment.P = true ^ fragment.P;
        k1(fragment);
    }

    void C() {
        this.G = false;
        this.H = false;
        this.O.n(false);
        S(1);
    }

    void C0(Fragment fragment) {
        if (fragment.n && F0(fragment)) {
            this.F = true;
        }
    }

    boolean D(Menu menu, MenuInflater menuInflater) {
        if (this.s < 1) {
            return false;
        }
        ArrayList<Fragment> arrayList = null;
        boolean z = false;
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null && G0(fragment) && fragment.b1(menu, menuInflater)) {
                if (arrayList == null) {
                    arrayList = new ArrayList<>();
                }
                arrayList.add(fragment);
                z = true;
            }
        }
        if (this.f1568g != null) {
            for (int i2 = 0; i2 < this.f1568g.size(); i2++) {
                Fragment fragment2 = this.f1568g.get(i2);
                if (arrayList == null || !arrayList.contains(fragment2)) {
                    fragment2.B0();
                }
            }
        }
        this.f1568g = arrayList;
        return z;
    }

    public boolean D0() {
        return this.I;
    }

    void E() {
        this.I = true;
        a0(true);
        X();
        S(-1);
        this.t = null;
        this.u = null;
        this.v = null;
        if (this.f1570i != null) {
            this.j.d();
            this.f1570i = null;
        }
        androidx.activity.result.c<Intent> cVar = this.B;
        if (cVar != null) {
            cVar.c();
            this.C.c();
            this.D.c();
        }
    }

    void F() {
        S(1);
    }

    void G() {
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null) {
                fragment.h1();
            }
        }
    }

    boolean G0(Fragment fragment) {
        if (fragment == null) {
            return true;
        }
        return fragment.j0();
    }

    void H(boolean z) {
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null) {
                fragment.i1(z);
            }
        }
    }

    boolean H0(Fragment fragment) {
        if (fragment == null) {
            return true;
        }
        n nVar = fragment.u;
        return fragment.equals(nVar.w0()) && H0(nVar.v);
    }

    void I(Fragment fragment) {
        Iterator<r> it = this.r.iterator();
        while (it.hasNext()) {
            it.next().b(this, fragment);
        }
    }

    boolean I0(int i2) {
        return this.s >= i2;
    }

    boolean J(MenuItem menuItem) {
        if (this.s < 1) {
            return false;
        }
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null && fragment.j1(menuItem)) {
                return true;
            }
        }
        return false;
    }

    public boolean J0() {
        return this.G || this.H;
    }

    void K(Menu menu) {
        if (this.s < 1) {
            return;
        }
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null) {
                fragment.k1(menu);
            }
        }
    }

    void K0(Fragment fragment, @SuppressLint({"UnknownNullness"}) Intent intent, int i2, Bundle bundle) {
        if (this.B == null) {
            this.t.p(fragment, intent, i2, bundle);
            return;
        }
        this.E.addLast(new m(fragment.f1399h, i2));
        if (intent != null && bundle != null) {
            intent.putExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE", bundle);
        }
        this.B.a(intent);
    }

    void M() {
        S(5);
    }

    void M0(Fragment fragment) {
        if (!this.f1566e.c(fragment.f1399h)) {
            if (E0(3)) {
                Log.d("FragmentManager", "Ignoring moving " + fragment + " to state " + this.s + "since it is not added to " + this);
                return;
            }
            return;
        }
        O0(fragment);
        View view = fragment.J;
        if (view != null && fragment.O && fragment.I != null) {
            float f2 = fragment.Q;
            if (f2 > 0.0f) {
                view.setAlpha(f2);
            }
            fragment.Q = 0.0f;
            fragment.O = false;
            androidx.fragment.app.f.d dVarC = androidx.fragment.app.f.c(this.t.j(), fragment, true, fragment.M());
            if (dVarC != null) {
                Animation animation = dVarC.f1537a;
                if (animation != null) {
                    fragment.J.startAnimation(animation);
                } else {
                    dVarC.f1538b.setTarget(fragment.J);
                    dVarC.f1538b.start();
                }
            }
        }
        if (fragment.P) {
            u(fragment);
        }
    }

    void N(boolean z) {
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null) {
                fragment.m1(z);
            }
        }
    }

    void N0(int i2, boolean z) {
        androidx.fragment.app.k<?> kVar;
        if (this.t == null && i2 != -1) {
            throw new IllegalStateException("No activity");
        }
        if (z || i2 != this.s) {
            this.s = i2;
            if (f1563b) {
                this.f1566e.r();
            } else {
                Iterator<Fragment> it = this.f1566e.n().iterator();
                while (it.hasNext()) {
                    M0(it.next());
                }
                for (v vVar : this.f1566e.k()) {
                    Fragment fragmentK = vVar.k();
                    if (!fragmentK.O) {
                        M0(fragmentK);
                    }
                    if (fragmentK.o && !fragmentK.i0()) {
                        this.f1566e.q(vVar);
                    }
                }
            }
            m1();
            if (this.F && (kVar = this.t) != null && this.s == 7) {
                kVar.q();
                this.F = false;
            }
        }
    }

    boolean O(Menu menu) {
        boolean z = false;
        if (this.s < 1) {
            return false;
        }
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null && G0(fragment) && fragment.n1(menu)) {
                z = true;
            }
        }
        return z;
    }

    void O0(Fragment fragment) {
        P0(fragment, this.s);
    }

    void P() {
        n1();
        L(this.w);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0063  */
    /* JADX WARN: Code duplicated, block: B:33:0x0068  */
    /* JADX WARN: Code duplicated, block: B:35:0x006d  */
    /* JADX WARN: Code duplicated, block: B:37:0x0072  */
    /* JADX WARN: Code duplicated, block: B:39:0x0077  */
    /* JADX WARN: Code duplicated, block: B:97:0x015d  */
    /* JADX WARN: Code duplicated, block: B:99:0x0160  */
    void P0(Fragment fragment, int i2) {
        ViewGroup viewGroup;
        v vVarM = this.f1566e.m(fragment.f1399h);
        int i3 = 1;
        if (vVarM == null) {
            vVarM = new v(this.q, this.f1566e, fragment);
            vVarM.t(1);
        }
        if (fragment.p && fragment.q && fragment.f1394c == 2) {
            i2 = Math.max(i2, 2);
        }
        int iMin = Math.min(i2, vVarM.d());
        int i4 = fragment.f1394c;
        if (i4 <= iMin) {
            if (i4 < iMin && !this.o.isEmpty()) {
                m(fragment);
            }
            int i5 = fragment.f1394c;
            if (i5 != -1) {
                if (i5 != 0) {
                    if (i5 != 1) {
                        if (i5 != 2) {
                            if (i5 != 4) {
                                if (i5 == 5) {
                                }
                            }
                            if (iMin > 5) {
                                vVarM.p();
                            }
                        }
                        if (iMin > 4) {
                            vVarM.u();
                        }
                        if (iMin > 5) {
                            vVarM.p();
                        }
                    }
                    if (iMin > 2) {
                        vVarM.a();
                    }
                    if (iMin > 4) {
                        vVarM.u();
                    }
                    if (iMin > 5) {
                        vVarM.p();
                    }
                }
                if (iMin > -1) {
                    vVarM.j();
                }
                if (iMin > 1) {
                    vVarM.f();
                }
                if (iMin > 2) {
                    vVarM.a();
                }
                if (iMin > 4) {
                    vVarM.u();
                }
                if (iMin > 5) {
                    vVarM.p();
                }
            } else if (iMin > -1) {
                vVarM.c();
            }
            if (iMin > 0) {
                vVarM.e();
            }
            if (iMin > -1) {
                vVarM.j();
            }
            if (iMin > 1) {
                vVarM.f();
            }
            if (iMin > 2) {
                vVarM.a();
            }
            if (iMin > 4) {
                vVarM.u();
            }
            if (iMin > 5) {
                vVarM.p();
            }
        } else if (i4 > iMin) {
            if (i4 == 0) {
                i3 = iMin;
                if (i3 < 0) {
                    vVarM.i();
                }
                iMin = i3;
            } else {
                if (i4 != 1) {
                    if (i4 != 2) {
                        if (i4 != 4) {
                            if (i4 != 5) {
                                if (i4 == 7) {
                                    if (iMin < 7) {
                                        vVarM.n();
                                    }
                                }
                            }
                            if (iMin < 5) {
                                vVarM.v();
                            }
                        }
                        if (iMin < 4) {
                            if (E0(3)) {
                                Log.d("FragmentManager", "movefrom ACTIVITY_CREATED: " + fragment);
                            }
                            if (fragment.J != null && this.t.o(fragment) && fragment.f1396e == null) {
                                vVarM.s();
                            }
                        }
                    }
                    if (iMin < 2) {
                        androidx.fragment.app.f.d dVarC = null;
                        View view = fragment.J;
                        if (view != null && (viewGroup = fragment.I) != null) {
                            viewGroup.endViewTransition(view);
                            fragment.J.clearAnimation();
                            if (!fragment.m0()) {
                                if (this.s > -1 && !this.I && fragment.J.getVisibility() == 0 && fragment.Q >= 0.0f) {
                                    dVarC = androidx.fragment.app.f.c(this.t.j(), fragment, false, fragment.M());
                                }
                                fragment.Q = 0.0f;
                                ViewGroup viewGroup2 = fragment.I;
                                View view2 = fragment.J;
                                if (dVarC != null) {
                                    androidx.fragment.app.f.a(fragment, dVarC, this.p);
                                }
                                viewGroup2.removeView(view2);
                                if (E0(2)) {
                                    Log.v("FragmentManager", "Removing view " + view2 + " for fragment " + fragment + " from container " + viewGroup2);
                                }
                                if (viewGroup2 != fragment.I) {
                                    return;
                                }
                            }
                        }
                        if (this.o.get(fragment) == null) {
                            vVarM.h();
                        }
                    }
                }
                if (iMin >= 1) {
                    i3 = iMin;
                } else if (this.o.get(fragment) == null) {
                    vVarM.g();
                    i3 = iMin;
                }
                if (i3 < 0) {
                    vVarM.i();
                }
                iMin = i3;
            }
        }
        if (fragment.f1394c != iMin) {
            if (E0(3)) {
                Log.d("FragmentManager", "moveToState: Fragment state for " + fragment + " not updated inline; expected state " + iMin + " found " + fragment.f1394c);
            }
            fragment.f1394c = iMin;
        }
    }

    void Q() {
        this.G = false;
        this.H = false;
        this.O.n(false);
        S(7);
    }

    void Q0() {
        if (this.t == null) {
            return;
        }
        this.G = false;
        this.H = false;
        this.O.n(false);
        for (Fragment fragment : this.f1566e.n()) {
            if (fragment != null) {
                fragment.o0();
            }
        }
    }

    void R() {
        this.G = false;
        this.H = false;
        this.O.n(false);
        S(5);
    }

    void R0(androidx.fragment.app.h hVar) {
        View view;
        for (v vVar : this.f1566e.k()) {
            Fragment fragmentK = vVar.k();
            if (fragmentK.z == hVar.getId() && (view = fragmentK.J) != null && view.getParent() == null) {
                fragmentK.I = hVar;
                vVar.b();
            }
        }
    }

    void S0(v vVar) {
        Fragment fragmentK = vVar.k();
        if (fragmentK.K) {
            if (this.f1565d) {
                this.J = true;
                return;
            }
            fragmentK.K = false;
            if (f1563b) {
                vVar.m();
            } else {
                O0(fragmentK);
            }
        }
    }

    void T() {
        this.H = true;
        this.O.n(true);
        S(4);
    }

    public void T0(int i2, int i3) {
        if (i2 >= 0) {
            Y(new p(null, i2, i3), false);
            return;
        }
        throw new IllegalArgumentException("Bad id: " + i2);
    }

    void U() {
        S(2);
    }

    public void U0(String str, int i2) {
        Y(new p(str, -1, i2), false);
    }

    public boolean V0() {
        return W0(null, -1, 0);
    }

    public void W(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        int size;
        int size2;
        String str2 = str + "    ";
        this.f1566e.e(str, fileDescriptor, printWriter, strArr);
        ArrayList<Fragment> arrayList = this.f1568g;
        if (arrayList != null && (size2 = arrayList.size()) > 0) {
            printWriter.print(str);
            printWriter.println("Fragments Created Menus:");
            for (int i2 = 0; i2 < size2; i2++) {
                Fragment fragment = this.f1568g.get(i2);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i2);
                printWriter.print(": ");
                printWriter.println(fragment.toString());
            }
        }
        ArrayList<androidx.fragment.app.a> arrayList2 = this.f1567f;
        if (arrayList2 != null && (size = arrayList2.size()) > 0) {
            printWriter.print(str);
            printWriter.println("Back Stack:");
            for (int i3 = 0; i3 < size; i3++) {
                androidx.fragment.app.a aVar = this.f1567f.get(i3);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i3);
                printWriter.print(": ");
                printWriter.println(aVar.toString());
                aVar.y(str2, printWriter);
            }
        }
        printWriter.print(str);
        printWriter.println("Back Stack Index: " + this.k.get());
        synchronized (this.f1564c) {
            int size3 = this.f1564c.size();
            if (size3 > 0) {
                printWriter.print(str);
                printWriter.println("Pending Actions:");
                for (int i4 = 0; i4 < size3; i4++) {
                    o oVar = this.f1564c.get(i4);
                    printWriter.print(str);
                    printWriter.print("  #");
                    printWriter.print(i4);
                    printWriter.print(": ");
                    printWriter.println(oVar);
                }
            }
        }
        printWriter.print(str);
        printWriter.println("FragmentManager misc state:");
        printWriter.print(str);
        printWriter.print("  mHost=");
        printWriter.println(this.t);
        printWriter.print(str);
        printWriter.print("  mContainer=");
        printWriter.println(this.u);
        if (this.v != null) {
            printWriter.print(str);
            printWriter.print("  mParent=");
            printWriter.println(this.v);
        }
        printWriter.print(str);
        printWriter.print("  mCurState=");
        printWriter.print(this.s);
        printWriter.print(" mStateSaved=");
        printWriter.print(this.G);
        printWriter.print(" mStopped=");
        printWriter.print(this.H);
        printWriter.print(" mDestroyed=");
        printWriter.println(this.I);
        if (this.F) {
            printWriter.print(str);
            printWriter.print("  mNeedMenuInvalidate=");
            printWriter.println(this.F);
        }
    }

    boolean X0(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2, String str, int i2, int i3) {
        int i4;
        ArrayList<androidx.fragment.app.a> arrayList3 = this.f1567f;
        if (arrayList3 == null) {
            return false;
        }
        if (str == null && i2 < 0 && (i3 & 1) == 0) {
            int size = arrayList3.size() - 1;
            if (size < 0) {
                return false;
            }
            arrayList.add(this.f1567f.remove(size));
            arrayList2.add(Boolean.TRUE);
        } else {
            if (str != null || i2 >= 0) {
                int size2 = arrayList3.size() - 1;
                while (size2 >= 0) {
                    androidx.fragment.app.a aVar = this.f1567f.get(size2);
                    if ((str != null && str.equals(aVar.D())) || (i2 >= 0 && i2 == aVar.v)) {
                        break;
                    }
                    size2--;
                }
                if (size2 < 0) {
                    return false;
                }
                if ((i3 & 1) != 0) {
                    while (true) {
                        size2--;
                        if (size2 < 0) {
                            break;
                        }
                        androidx.fragment.app.a aVar2 = this.f1567f.get(size2);
                        if (str == null || !str.equals(aVar2.D())) {
                            if (i2 < 0 || i2 != aVar2.v) {
                                break;
                            }
                        }
                    }
                }
                i4 = size2;
            } else {
                i4 = -1;
            }
            if (i4 == this.f1567f.size() - 1) {
                return false;
            }
            for (int size3 = this.f1567f.size() - 1; size3 > i4; size3--) {
                arrayList.add(this.f1567f.remove(size3));
                arrayList2.add(Boolean.TRUE);
            }
        }
        return true;
    }

    void Y(o oVar, boolean z) {
        if (!z) {
            if (this.t == null) {
                if (!this.I) {
                    throw new IllegalStateException("FragmentManager has not been attached to a host.");
                }
                throw new IllegalStateException("FragmentManager has been destroyed");
            }
            o();
        }
        synchronized (this.f1564c) {
            if (this.t == null) {
                if (!z) {
                    throw new IllegalStateException("Activity has been destroyed");
                }
            } else {
                this.f1564c.add(oVar);
                g1();
            }
        }
    }

    void Z0(Fragment fragment, b.g.h.b bVar) {
        HashSet<b.g.h.b> hashSet = this.o.get(fragment);
        if (hashSet != null && hashSet.remove(bVar) && hashSet.isEmpty()) {
            this.o.remove(fragment);
            if (fragment.f1394c < 5) {
                w(fragment);
                O0(fragment);
            }
        }
    }

    boolean a0(boolean z) {
        Z(z);
        boolean z2 = false;
        while (k0(this.K, this.L)) {
            this.f1565d = true;
            try {
                b1(this.K, this.L);
                p();
                z2 = true;
            } catch (Throwable th) {
                p();
                throw th;
            }
        }
        n1();
        V();
        this.f1566e.b();
        return z2;
    }

    void a1(Fragment fragment) {
        if (E0(2)) {
            Log.v("FragmentManager", "remove: " + fragment + " nesting=" + fragment.t);
        }
        boolean z = !fragment.i0();
        if (!fragment.C || z) {
            this.f1566e.s(fragment);
            if (F0(fragment)) {
                this.F = true;
            }
            fragment.o = true;
            k1(fragment);
        }
    }

    void b0(o oVar, boolean z) {
        if (z && (this.t == null || this.I)) {
            return;
        }
        Z(z);
        if (oVar.a(this.K, this.L)) {
            this.f1565d = true;
            try {
                b1(this.K, this.L);
                p();
            } catch (Throwable th) {
                p();
                throw th;
            }
        }
        n1();
        V();
        this.f1566e.b();
    }

    void d1(Parcelable parcelable) {
        v vVar;
        if (parcelable == null) {
            return;
        }
        androidx.fragment.app.p pVar = (androidx.fragment.app.p) parcelable;
        if (pVar.f1594b == null) {
            return;
        }
        this.f1566e.t();
        for (u uVar : pVar.f1594b) {
            if (uVar != null) {
                Fragment fragmentG = this.O.g(uVar.f1615c);
                if (fragmentG != null) {
                    if (E0(2)) {
                        Log.v("FragmentManager", "restoreSaveState: re-attaching retained " + fragmentG);
                    }
                    vVar = new v(this.q, this.f1566e, fragmentG, uVar);
                } else {
                    vVar = new v(this.q, this.f1566e, this.t.j().getClassLoader(), p0(), uVar);
                }
                Fragment fragmentK = vVar.k();
                fragmentK.u = this;
                if (E0(2)) {
                    Log.v("FragmentManager", "restoreSaveState: active (" + fragmentK.f1399h + "): " + fragmentK);
                }
                vVar.o(this.t.j().getClassLoader());
                this.f1566e.p(vVar);
                vVar.t(this.s);
            }
        }
        for (Fragment fragment : this.O.j()) {
            if (!this.f1566e.c(fragment.f1399h)) {
                if (E0(2)) {
                    Log.v("FragmentManager", "Discarding retained Fragment " + fragment + " that was not found in the set of active Fragments " + pVar.f1594b);
                }
                this.O.m(fragment);
                fragment.u = this;
                v vVar2 = new v(this.q, this.f1566e, fragment);
                vVar2.t(1);
                vVar2.m();
                fragment.o = true;
                vVar2.m();
            }
        }
        this.f1566e.u(pVar.f1595c);
        if (pVar.f1596d != null) {
            this.f1567f = new ArrayList<>(pVar.f1596d.length);
            int i2 = 0;
            while (true) {
                androidx.fragment.app.b[] bVarArr = pVar.f1596d;
                if (i2 >= bVarArr.length) {
                    break;
                }
                androidx.fragment.app.a aVarJ = bVarArr[i2].j(this);
                if (E0(2)) {
                    Log.v("FragmentManager", "restoreAllState: back stack #" + i2 + " (index " + aVarJ.v + "): " + aVarJ);
                    PrintWriter printWriter = new PrintWriter(new c0("FragmentManager"));
                    aVarJ.z("  ", printWriter, false);
                    printWriter.close();
                }
                this.f1567f.add(aVarJ);
                i2++;
            }
        } else {
            this.f1567f = null;
        }
        this.k.set(pVar.f1597e);
        String str = pVar.f1598f;
        if (str != null) {
            Fragment fragmentF0 = f0(str);
            this.w = fragmentF0;
            L(fragmentF0);
        }
        ArrayList<String> arrayList = pVar.f1599g;
        if (arrayList != null) {
            for (int i3 = 0; i3 < arrayList.size(); i3++) {
                Bundle bundle = pVar.f1600h.get(i3);
                bundle.setClassLoader(this.t.j().getClassLoader());
                this.l.put(arrayList.get(i3), bundle);
            }
        }
        this.E = new ArrayDeque<>(pVar.f1601i);
    }

    void e(androidx.fragment.app.a aVar) {
        if (this.f1567f == null) {
            this.f1567f = new ArrayList<>();
        }
        this.f1567f.add(aVar);
    }

    void f(Fragment fragment, b.g.h.b bVar) {
        if (this.o.get(fragment) == null) {
            this.o.put(fragment, new HashSet<>());
        }
        this.o.get(fragment).add(bVar);
    }

    Fragment f0(String str) {
        return this.f1566e.f(str);
    }

    Parcelable f1() {
        int size;
        j0();
        X();
        a0(true);
        this.G = true;
        this.O.n(true);
        ArrayList<u> arrayListV = this.f1566e.v();
        androidx.fragment.app.b[] bVarArr = null;
        if (arrayListV.isEmpty()) {
            if (E0(2)) {
                Log.v("FragmentManager", "saveAllState: no fragments!");
            }
            return null;
        }
        ArrayList<String> arrayListW = this.f1566e.w();
        ArrayList<androidx.fragment.app.a> arrayList = this.f1567f;
        if (arrayList != null && (size = arrayList.size()) > 0) {
            bVarArr = new androidx.fragment.app.b[size];
            for (int i2 = 0; i2 < size; i2++) {
                bVarArr[i2] = new androidx.fragment.app.b(this.f1567f.get(i2));
                if (E0(2)) {
                    Log.v("FragmentManager", "saveAllState: adding back stack #" + i2 + ": " + this.f1567f.get(i2));
                }
            }
        }
        androidx.fragment.app.p pVar = new androidx.fragment.app.p();
        pVar.f1594b = arrayListV;
        pVar.f1595c = arrayListW;
        pVar.f1596d = bVarArr;
        pVar.f1597e = this.k.get();
        Fragment fragment = this.w;
        if (fragment != null) {
            pVar.f1598f = fragment.f1399h;
        }
        pVar.f1599g.addAll(this.l.keySet());
        pVar.f1600h.addAll(this.l.values());
        pVar.f1601i = new ArrayList<>(this.E);
        return pVar;
    }

    v g(Fragment fragment) {
        if (E0(2)) {
            Log.v("FragmentManager", "add: " + fragment);
        }
        v vVarV = v(fragment);
        fragment.u = this;
        this.f1566e.p(vVarV);
        if (!fragment.C) {
            this.f1566e.a(fragment);
            fragment.o = false;
            if (fragment.J == null) {
                fragment.P = false;
            }
            if (F0(fragment)) {
                this.F = true;
            }
        }
        return vVarV;
    }

    public Fragment g0(int i2) {
        return this.f1566e.g(i2);
    }

    void g1() {
        synchronized (this.f1564c) {
            ArrayList<q> arrayList = this.N;
            boolean z = (arrayList == null || arrayList.isEmpty()) ? false : true;
            boolean z2 = this.f1564c.size() == 1;
            if (z || z2) {
                this.t.k().removeCallbacks(this.P);
                this.t.k().post(this.P);
                n1();
            }
        }
    }

    public void h(r rVar) {
        this.r.add(rVar);
    }

    public Fragment h0(String str) {
        return this.f1566e.h(str);
    }

    void h1(Fragment fragment, boolean z) {
        ViewGroup viewGroupO0 = o0(fragment);
        if (viewGroupO0 == null || !(viewGroupO0 instanceof androidx.fragment.app.h)) {
            return;
        }
        ((androidx.fragment.app.h) viewGroupO0).setDrawDisappearingViewsLast(!z);
    }

    int i() {
        return this.k.getAndIncrement();
    }

    Fragment i0(String str) {
        return this.f1566e.i(str);
    }

    void i1(Fragment fragment, androidx.lifecycle.g.c cVar) {
        if (fragment.equals(f0(fragment.f1399h)) && (fragment.v == null || fragment.u == this)) {
            fragment.T = cVar;
            return;
        }
        throw new IllegalArgumentException("Fragment " + fragment + " is not an active fragment of FragmentManager " + this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"SyntheticAccessor"})
    void j(androidx.fragment.app.k<?> kVar, androidx.fragment.app.g gVar, Fragment fragment) {
        String str;
        androidx.lifecycle.k kVar2;
        if (this.t != null) {
            throw new IllegalStateException("Already attached");
        }
        this.t = kVar;
        this.u = gVar;
        this.v = fragment;
        if (fragment != null) {
            h(new i(fragment));
        } else if (kVar instanceof r) {
            h((r) kVar);
        }
        if (this.v != null) {
            n1();
        }
        if (kVar instanceof androidx.activity.c) {
            androidx.activity.c cVar = (androidx.activity.c) kVar;
            OnBackPressedDispatcher onBackPressedDispatcherC = cVar.c();
            this.f1570i = onBackPressedDispatcherC;
            if (fragment != null) {
                kVar2 = cVar;
                kVar2 = fragment;
            }
            kVar2 = cVar;
            onBackPressedDispatcherC.a(kVar2, this.j);
        }
        if (fragment != null) {
            this.O = fragment.u.m0(fragment);
        } else if (kVar instanceof androidx.lifecycle.x) {
            this.O = androidx.fragment.app.q.i(((androidx.lifecycle.x) kVar).m());
        } else {
            this.O = new androidx.fragment.app.q(false);
        }
        this.O.n(J0());
        this.f1566e.x(this.O);
        Object obj = this.t;
        if (obj instanceof androidx.activity.result.e) {
            androidx.activity.result.d dVarF = ((androidx.activity.result.e) obj).f();
            if (fragment != null) {
                str = fragment.f1399h + ":";
            } else {
                str = "";
            }
            String str2 = "FragmentManager:" + str;
            this.B = dVarF.i(str2 + "StartActivityForResult", new androidx.activity.result.g.c(), new j());
            this.C = dVarF.i(str2 + "StartIntentSenderForResult", new k(), new a());
            this.D = dVarF.i(str2 + "RequestPermissions", new androidx.activity.result.g.b(), new b());
        }
    }

    void j1(Fragment fragment) {
        if (fragment == null || (fragment.equals(f0(fragment.f1399h)) && (fragment.v == null || fragment.u == this))) {
            Fragment fragment2 = this.w;
            this.w = fragment;
            L(fragment2);
            L(this.w);
            return;
        }
        throw new IllegalArgumentException("Fragment " + fragment + " is not an active fragment of FragmentManager " + this);
    }

    void k(Fragment fragment) {
        if (E0(2)) {
            Log.v("FragmentManager", "attach: " + fragment);
        }
        if (fragment.C) {
            fragment.C = false;
            if (fragment.n) {
                return;
            }
            this.f1566e.a(fragment);
            if (E0(2)) {
                Log.v("FragmentManager", "add from attach: " + fragment);
            }
            if (F0(fragment)) {
                this.F = true;
            }
        }
    }

    public x l() {
        return new androidx.fragment.app.a(this);
    }

    public int l0() {
        ArrayList<androidx.fragment.app.a> arrayList = this.f1567f;
        if (arrayList != null) {
            return arrayList.size();
        }
        return 0;
    }

    void l1(Fragment fragment) {
        if (E0(2)) {
            Log.v("FragmentManager", "show: " + fragment);
        }
        if (fragment.B) {
            fragment.B = false;
            fragment.P = !fragment.P;
        }
    }

    boolean n() {
        boolean zF0 = false;
        for (Fragment fragment : this.f1566e.l()) {
            if (fragment != null) {
                zF0 = F0(fragment);
            }
            if (zF0) {
                return true;
            }
        }
        return false;
    }

    androidx.fragment.app.g n0() {
        return this.u;
    }

    public androidx.fragment.app.j p0() {
        androidx.fragment.app.j jVar = this.x;
        if (jVar != null) {
            return jVar;
        }
        Fragment fragment = this.v;
        return fragment != null ? fragment.u.p0() : this.y;
    }

    public final void q(String str) {
        this.l.remove(str);
    }

    w q0() {
        return this.f1566e;
    }

    public List<Fragment> r0() {
        return this.f1566e.n();
    }

    androidx.fragment.app.k<?> s0() {
        return this.t;
    }

    void t(androidx.fragment.app.a aVar, boolean z, boolean z2, boolean z3) {
        if (z) {
            aVar.B(z3);
        } else {
            aVar.A();
        }
        ArrayList arrayList = new ArrayList(1);
        ArrayList arrayList2 = new ArrayList(1);
        arrayList.add(aVar);
        arrayList2.add(Boolean.valueOf(z));
        if (z2 && this.s >= 1) {
            y.B(this.t.j(), this.u, arrayList, arrayList2, 0, 1, true, this.p);
        }
        if (z3) {
            N0(this.s, true);
        }
        for (Fragment fragment : this.f1566e.l()) {
            if (fragment != null && fragment.J != null && fragment.O && aVar.E(fragment.z)) {
                float f2 = fragment.Q;
                if (f2 > 0.0f) {
                    fragment.J.setAlpha(f2);
                }
                if (z3) {
                    fragment.Q = 0.0f;
                } else {
                    fragment.Q = -1.0f;
                    fragment.O = false;
                }
            }
        }
    }

    LayoutInflater.Factory2 t0() {
        return this.f1569h;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(128);
        sb.append("FragmentManager{");
        sb.append(Integer.toHexString(System.identityHashCode(this)));
        sb.append(" in ");
        Fragment fragment = this.v;
        if (fragment != null) {
            sb.append(fragment.getClass().getSimpleName());
            sb.append("{");
            sb.append(Integer.toHexString(System.identityHashCode(this.v)));
            sb.append("}");
        } else {
            androidx.fragment.app.k<?> kVar = this.t;
            if (kVar != null) {
                sb.append(kVar.getClass().getSimpleName());
                sb.append("{");
                sb.append(Integer.toHexString(System.identityHashCode(this.t)));
                sb.append("}");
            } else {
                sb.append("null");
            }
        }
        sb.append("}}");
        return sb.toString();
    }

    androidx.fragment.app.m u0() {
        return this.q;
    }

    v v(Fragment fragment) {
        v vVarM = this.f1566e.m(fragment.f1399h);
        if (vVarM != null) {
            return vVarM;
        }
        v vVar = new v(this.q, this.f1566e, fragment);
        vVar.o(this.t.j().getClassLoader());
        vVar.t(this.s);
        return vVar;
    }

    Fragment v0() {
        return this.v;
    }

    public Fragment w0() {
        return this.w;
    }

    void x(Fragment fragment) {
        if (E0(2)) {
            Log.v("FragmentManager", "detach: " + fragment);
        }
        if (fragment.C) {
            return;
        }
        fragment.C = true;
        if (fragment.n) {
            if (E0(2)) {
                Log.v("FragmentManager", "remove from detach: " + fragment);
            }
            this.f1566e.s(fragment);
            if (F0(fragment)) {
                this.F = true;
            }
            k1(fragment);
        }
    }

    e0 x0() {
        e0 e0Var = this.z;
        if (e0Var != null) {
            return e0Var;
        }
        Fragment fragment = this.v;
        return fragment != null ? fragment.u.x0() : this.A;
    }

    void y() {
        this.G = false;
        this.H = false;
        this.O.n(false);
        S(4);
    }

    void z() {
        this.G = false;
        this.H = false;
        this.O.n(false);
        S(0);
    }

    androidx.lifecycle.w z0(Fragment fragment) {
        return this.O.k(fragment);
    }

    /* JADX INFO: compiled from: FragmentManager.java */
    @SuppressLint({"BanParcelableUsage"})
    static class m implements Parcelable {
        public static final Parcelable.Creator<m> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f1585b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f1586c;

        /* JADX INFO: compiled from: FragmentManager.java */
        class a implements Parcelable.Creator<m> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public m createFromParcel(Parcel parcel) {
                return new m(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public m[] newArray(int i2) {
                return new m[i2];
            }
        }

        m(String str, int i2) {
            this.f1585b = str;
            this.f1586c = i2;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            parcel.writeString(this.f1585b);
            parcel.writeInt(this.f1586c);
        }

        m(Parcel parcel) {
            this.f1585b = parcel.readString();
            this.f1586c = parcel.readInt();
        }
    }
}
