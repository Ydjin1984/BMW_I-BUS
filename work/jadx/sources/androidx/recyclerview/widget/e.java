package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewPropertyAnimator;
import b.g.l.b0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: DefaultItemAnimator.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends r {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static TimeInterpolator f2231h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ArrayList<RecyclerView.d0> f2232i = new ArrayList<>();
    private ArrayList<RecyclerView.d0> j = new ArrayList<>();
    private ArrayList<j> k = new ArrayList<>();
    private ArrayList<i> l = new ArrayList<>();
    ArrayList<ArrayList<RecyclerView.d0>> m = new ArrayList<>();
    ArrayList<ArrayList<j>> n = new ArrayList<>();
    ArrayList<ArrayList<i>> o = new ArrayList<>();
    ArrayList<RecyclerView.d0> p = new ArrayList<>();
    ArrayList<RecyclerView.d0> q = new ArrayList<>();
    ArrayList<RecyclerView.d0> r = new ArrayList<>();
    ArrayList<RecyclerView.d0> s = new ArrayList<>();

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayList f2233b;

        a(ArrayList arrayList) {
            this.f2233b = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            for (j jVar : this.f2233b) {
                e.this.S(jVar.f2267a, jVar.f2268b, jVar.f2269c, jVar.f2270d, jVar.f2271e);
            }
            this.f2233b.clear();
            e.this.n.remove(this.f2233b);
        }
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayList f2235b;

        b(ArrayList arrayList) {
            this.f2235b = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            Iterator it = this.f2235b.iterator();
            while (it.hasNext()) {
                e.this.R((i) it.next());
            }
            this.f2235b.clear();
            e.this.o.remove(this.f2235b);
        }
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayList f2237b;

        c(ArrayList arrayList) {
            this.f2237b = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            Iterator it = this.f2237b.iterator();
            while (it.hasNext()) {
                e.this.Q((RecyclerView.d0) it.next());
            }
            this.f2237b.clear();
            e.this.m.remove(this.f2237b);
        }
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class d extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ RecyclerView.d0 f2239a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ViewPropertyAnimator f2240b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ View f2241c;

        d(RecyclerView.d0 d0Var, ViewPropertyAnimator viewPropertyAnimator, View view) {
            this.f2239a = d0Var;
            this.f2240b = viewPropertyAnimator;
            this.f2241c = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f2240b.setListener(null);
            this.f2241c.setAlpha(1.0f);
            e.this.G(this.f2239a);
            e.this.r.remove(this.f2239a);
            e.this.V();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            e.this.H(this.f2239a);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.e$e, reason: collision with other inner class name */
    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class C0040e extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ RecyclerView.d0 f2243a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f2244b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ ViewPropertyAnimator f2245c;

        C0040e(RecyclerView.d0 d0Var, View view, ViewPropertyAnimator viewPropertyAnimator) {
            this.f2243a = d0Var;
            this.f2244b = view;
            this.f2245c = viewPropertyAnimator;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
            this.f2244b.setAlpha(1.0f);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f2245c.setListener(null);
            e.this.A(this.f2243a);
            e.this.p.remove(this.f2243a);
            e.this.V();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            e.this.B(this.f2243a);
        }
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class f extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ RecyclerView.d0 f2247a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f2248b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ View f2249c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ int f2250d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ ViewPropertyAnimator f2251e;

        f(RecyclerView.d0 d0Var, int i2, View view, int i3, ViewPropertyAnimator viewPropertyAnimator) {
            this.f2247a = d0Var;
            this.f2248b = i2;
            this.f2249c = view;
            this.f2250d = i3;
            this.f2251e = viewPropertyAnimator;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
            if (this.f2248b != 0) {
                this.f2249c.setTranslationX(0.0f);
            }
            if (this.f2250d != 0) {
                this.f2249c.setTranslationY(0.0f);
            }
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f2251e.setListener(null);
            e.this.E(this.f2247a);
            e.this.q.remove(this.f2247a);
            e.this.V();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            e.this.F(this.f2247a);
        }
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class g extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ i f2253a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ViewPropertyAnimator f2254b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ View f2255c;

        g(i iVar, ViewPropertyAnimator viewPropertyAnimator, View view) {
            this.f2253a = iVar;
            this.f2254b = viewPropertyAnimator;
            this.f2255c = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f2254b.setListener(null);
            this.f2255c.setAlpha(1.0f);
            this.f2255c.setTranslationX(0.0f);
            this.f2255c.setTranslationY(0.0f);
            e.this.C(this.f2253a.f2261a, true);
            e.this.s.remove(this.f2253a.f2261a);
            e.this.V();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            e.this.D(this.f2253a.f2261a, true);
        }
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    class h extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ i f2257a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ViewPropertyAnimator f2258b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ View f2259c;

        h(i iVar, ViewPropertyAnimator viewPropertyAnimator, View view) {
            this.f2257a = iVar;
            this.f2258b = viewPropertyAnimator;
            this.f2259c = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f2258b.setListener(null);
            this.f2259c.setAlpha(1.0f);
            this.f2259c.setTranslationX(0.0f);
            this.f2259c.setTranslationY(0.0f);
            e.this.C(this.f2257a.f2262b, false);
            e.this.s.remove(this.f2257a.f2262b);
            e.this.V();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            e.this.D(this.f2257a.f2262b, false);
        }
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    private static class j {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public RecyclerView.d0 f2267a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2268b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2269c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2270d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2271e;

        j(RecyclerView.d0 d0Var, int i2, int i3, int i4, int i5) {
            this.f2267a = d0Var;
            this.f2268b = i2;
            this.f2269c = i3;
            this.f2270d = i4;
            this.f2271e = i5;
        }
    }

    private void T(RecyclerView.d0 d0Var) {
        View view = d0Var.f2104b;
        ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        this.r.add(d0Var);
        viewPropertyAnimatorAnimate.setDuration(o()).alpha(0.0f).setListener(new d(d0Var, viewPropertyAnimatorAnimate, view)).start();
    }

    private void W(List<i> list, RecyclerView.d0 d0Var) {
        for (int size = list.size() - 1; size >= 0; size--) {
            i iVar = list.get(size);
            if (Y(iVar, d0Var) && iVar.f2261a == null && iVar.f2262b == null) {
                list.remove(iVar);
            }
        }
    }

    private void X(i iVar) {
        RecyclerView.d0 d0Var = iVar.f2261a;
        if (d0Var != null) {
            Y(iVar, d0Var);
        }
        RecyclerView.d0 d0Var2 = iVar.f2262b;
        if (d0Var2 != null) {
            Y(iVar, d0Var2);
        }
    }

    private boolean Y(i iVar, RecyclerView.d0 d0Var) {
        boolean z = false;
        if (iVar.f2262b == d0Var) {
            iVar.f2262b = null;
        } else {
            if (iVar.f2261a != d0Var) {
                return false;
            }
            iVar.f2261a = null;
            z = true;
        }
        d0Var.f2104b.setAlpha(1.0f);
        d0Var.f2104b.setTranslationX(0.0f);
        d0Var.f2104b.setTranslationY(0.0f);
        C(d0Var, z);
        return true;
    }

    private void Z(RecyclerView.d0 d0Var) {
        if (f2231h == null) {
            f2231h = new ValueAnimator().getInterpolator();
        }
        d0Var.f2104b.animate().setInterpolator(f2231h);
        j(d0Var);
    }

    void Q(RecyclerView.d0 d0Var) {
        View view = d0Var.f2104b;
        ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        this.p.add(d0Var);
        viewPropertyAnimatorAnimate.alpha(1.0f).setDuration(l()).setListener(new C0040e(d0Var, view, viewPropertyAnimatorAnimate)).start();
    }

    void R(i iVar) {
        RecyclerView.d0 d0Var = iVar.f2261a;
        View view = d0Var == null ? null : d0Var.f2104b;
        RecyclerView.d0 d0Var2 = iVar.f2262b;
        View view2 = d0Var2 != null ? d0Var2.f2104b : null;
        if (view != null) {
            ViewPropertyAnimator duration = view.animate().setDuration(m());
            this.s.add(iVar.f2261a);
            duration.translationX(iVar.f2265e - iVar.f2263c);
            duration.translationY(iVar.f2266f - iVar.f2264d);
            duration.alpha(0.0f).setListener(new g(iVar, duration, view)).start();
        }
        if (view2 != null) {
            ViewPropertyAnimator viewPropertyAnimatorAnimate = view2.animate();
            this.s.add(iVar.f2262b);
            viewPropertyAnimatorAnimate.translationX(0.0f).translationY(0.0f).setDuration(m()).alpha(1.0f).setListener(new h(iVar, viewPropertyAnimatorAnimate, view2)).start();
        }
    }

    void S(RecyclerView.d0 d0Var, int i2, int i3, int i4, int i5) {
        View view = d0Var.f2104b;
        int i6 = i4 - i2;
        int i7 = i5 - i3;
        if (i6 != 0) {
            view.animate().translationX(0.0f);
        }
        if (i7 != 0) {
            view.animate().translationY(0.0f);
        }
        ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        this.q.add(d0Var);
        viewPropertyAnimatorAnimate.setDuration(n()).setListener(new f(d0Var, i6, view, i7, viewPropertyAnimatorAnimate)).start();
    }

    void U(List<RecyclerView.d0> list) {
        for (int size = list.size() - 1; size >= 0; size--) {
            list.get(size).f2104b.animate().cancel();
        }
    }

    void V() {
        if (p()) {
            return;
        }
        i();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public boolean g(RecyclerView.d0 d0Var, List<Object> list) {
        return !list.isEmpty() || super.g(d0Var, list);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public void j(RecyclerView.d0 d0Var) {
        View view = d0Var.f2104b;
        view.animate().cancel();
        int size = this.k.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            if (this.k.get(size).f2267a == d0Var) {
                view.setTranslationY(0.0f);
                view.setTranslationX(0.0f);
                E(d0Var);
                this.k.remove(size);
            }
        }
        W(this.l, d0Var);
        if (this.f2232i.remove(d0Var)) {
            view.setAlpha(1.0f);
            G(d0Var);
        }
        if (this.j.remove(d0Var)) {
            view.setAlpha(1.0f);
            A(d0Var);
        }
        for (int size2 = this.o.size() - 1; size2 >= 0; size2--) {
            ArrayList<i> arrayList = this.o.get(size2);
            W(arrayList, d0Var);
            if (arrayList.isEmpty()) {
                this.o.remove(size2);
            }
        }
        for (int size3 = this.n.size() - 1; size3 >= 0; size3--) {
            ArrayList<j> arrayList2 = this.n.get(size3);
            for (int size4 = arrayList2.size() - 1; size4 >= 0; size4--) {
                if (arrayList2.get(size4).f2267a == d0Var) {
                    view.setTranslationY(0.0f);
                    view.setTranslationX(0.0f);
                    E(d0Var);
                    arrayList2.remove(size4);
                    if (!arrayList2.isEmpty()) {
                        break;
                    }
                    this.n.remove(size3);
                    break;
                }
            }
        }
        for (int size5 = this.m.size() - 1; size5 >= 0; size5--) {
            ArrayList<RecyclerView.d0> arrayList3 = this.m.get(size5);
            if (arrayList3.remove(d0Var)) {
                view.setAlpha(1.0f);
                A(d0Var);
                if (arrayList3.isEmpty()) {
                    this.m.remove(size5);
                }
            }
        }
        this.r.remove(d0Var);
        this.p.remove(d0Var);
        this.s.remove(d0Var);
        this.q.remove(d0Var);
        V();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public void k() {
        int size = this.k.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            j jVar = this.k.get(size);
            View view = jVar.f2267a.f2104b;
            view.setTranslationY(0.0f);
            view.setTranslationX(0.0f);
            E(jVar.f2267a);
            this.k.remove(size);
        }
        for (int size2 = this.f2232i.size() - 1; size2 >= 0; size2--) {
            G(this.f2232i.get(size2));
            this.f2232i.remove(size2);
        }
        int size3 = this.j.size();
        while (true) {
            size3--;
            if (size3 < 0) {
                break;
            }
            RecyclerView.d0 d0Var = this.j.get(size3);
            d0Var.f2104b.setAlpha(1.0f);
            A(d0Var);
            this.j.remove(size3);
        }
        for (int size4 = this.l.size() - 1; size4 >= 0; size4--) {
            X(this.l.get(size4));
        }
        this.l.clear();
        if (p()) {
            for (int size5 = this.n.size() - 1; size5 >= 0; size5--) {
                ArrayList<j> arrayList = this.n.get(size5);
                for (int size6 = arrayList.size() - 1; size6 >= 0; size6--) {
                    j jVar2 = arrayList.get(size6);
                    View view2 = jVar2.f2267a.f2104b;
                    view2.setTranslationY(0.0f);
                    view2.setTranslationX(0.0f);
                    E(jVar2.f2267a);
                    arrayList.remove(size6);
                    if (arrayList.isEmpty()) {
                        this.n.remove(arrayList);
                    }
                }
            }
            for (int size7 = this.m.size() - 1; size7 >= 0; size7--) {
                ArrayList<RecyclerView.d0> arrayList2 = this.m.get(size7);
                for (int size8 = arrayList2.size() - 1; size8 >= 0; size8--) {
                    RecyclerView.d0 d0Var2 = arrayList2.get(size8);
                    d0Var2.f2104b.setAlpha(1.0f);
                    A(d0Var2);
                    arrayList2.remove(size8);
                    if (arrayList2.isEmpty()) {
                        this.m.remove(arrayList2);
                    }
                }
            }
            for (int size9 = this.o.size() - 1; size9 >= 0; size9--) {
                ArrayList<i> arrayList3 = this.o.get(size9);
                for (int size10 = arrayList3.size() - 1; size10 >= 0; size10--) {
                    X(arrayList3.get(size10));
                    if (arrayList3.isEmpty()) {
                        this.o.remove(arrayList3);
                    }
                }
            }
            U(this.r);
            U(this.q);
            U(this.p);
            U(this.s);
            i();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public boolean p() {
        return (this.j.isEmpty() && this.l.isEmpty() && this.k.isEmpty() && this.f2232i.isEmpty() && this.q.isEmpty() && this.r.isEmpty() && this.p.isEmpty() && this.s.isEmpty() && this.n.isEmpty() && this.m.isEmpty() && this.o.isEmpty()) ? false : true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public void u() {
        boolean z = !this.f2232i.isEmpty();
        boolean z2 = !this.k.isEmpty();
        boolean z3 = !this.l.isEmpty();
        boolean z4 = !this.j.isEmpty();
        if (z || z2 || z4 || z3) {
            Iterator<RecyclerView.d0> it = this.f2232i.iterator();
            while (it.hasNext()) {
                T(it.next());
            }
            this.f2232i.clear();
            if (z2) {
                ArrayList<j> arrayList = new ArrayList<>();
                arrayList.addAll(this.k);
                this.n.add(arrayList);
                this.k.clear();
                a aVar = new a(arrayList);
                if (z) {
                    b0.j0(arrayList.get(0).f2267a.f2104b, aVar, o());
                } else {
                    aVar.run();
                }
            }
            if (z3) {
                ArrayList<i> arrayList2 = new ArrayList<>();
                arrayList2.addAll(this.l);
                this.o.add(arrayList2);
                this.l.clear();
                b bVar = new b(arrayList2);
                if (z) {
                    b0.j0(arrayList2.get(0).f2261a.f2104b, bVar, o());
                } else {
                    bVar.run();
                }
            }
            if (z4) {
                ArrayList<RecyclerView.d0> arrayList3 = new ArrayList<>();
                arrayList3.addAll(this.j);
                this.m.add(arrayList3);
                this.j.clear();
                c cVar = new c(arrayList3);
                if (z || z2 || z3) {
                    b0.j0(arrayList3.get(0).f2104b, cVar, (z ? o() : 0L) + Math.max(z2 ? n() : 0L, z3 ? m() : 0L));
                } else {
                    cVar.run();
                }
            }
        }
    }

    @Override // androidx.recyclerview.widget.r
    public boolean w(RecyclerView.d0 d0Var) {
        Z(d0Var);
        d0Var.f2104b.setAlpha(0.0f);
        this.j.add(d0Var);
        return true;
    }

    @Override // androidx.recyclerview.widget.r
    public boolean x(RecyclerView.d0 d0Var, RecyclerView.d0 d0Var2, int i2, int i3, int i4, int i5) {
        if (d0Var == d0Var2) {
            return y(d0Var, i2, i3, i4, i5);
        }
        float translationX = d0Var.f2104b.getTranslationX();
        float translationY = d0Var.f2104b.getTranslationY();
        float alpha = d0Var.f2104b.getAlpha();
        Z(d0Var);
        int i6 = (int) ((i4 - i2) - translationX);
        int i7 = (int) ((i5 - i3) - translationY);
        d0Var.f2104b.setTranslationX(translationX);
        d0Var.f2104b.setTranslationY(translationY);
        d0Var.f2104b.setAlpha(alpha);
        if (d0Var2 != null) {
            Z(d0Var2);
            d0Var2.f2104b.setTranslationX(-i6);
            d0Var2.f2104b.setTranslationY(-i7);
            d0Var2.f2104b.setAlpha(0.0f);
        }
        this.l.add(new i(d0Var, d0Var2, i2, i3, i4, i5));
        return true;
    }

    @Override // androidx.recyclerview.widget.r
    public boolean y(RecyclerView.d0 d0Var, int i2, int i3, int i4, int i5) {
        View view = d0Var.f2104b;
        int translationX = i2 + ((int) view.getTranslationX());
        int translationY = i3 + ((int) d0Var.f2104b.getTranslationY());
        Z(d0Var);
        int i6 = i4 - translationX;
        int i7 = i5 - translationY;
        if (i6 == 0 && i7 == 0) {
            E(d0Var);
            return false;
        }
        if (i6 != 0) {
            view.setTranslationX(-i6);
        }
        if (i7 != 0) {
            view.setTranslationY(-i7);
        }
        this.k.add(new j(d0Var, translationX, translationY, i4, i5));
        return true;
    }

    @Override // androidx.recyclerview.widget.r
    public boolean z(RecyclerView.d0 d0Var) {
        Z(d0Var);
        this.f2232i.add(d0Var);
        return true;
    }

    /* JADX INFO: compiled from: DefaultItemAnimator.java */
    private static class i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public RecyclerView.d0 f2261a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public RecyclerView.d0 f2262b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2263c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2264d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2265e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2266f;

        private i(RecyclerView.d0 d0Var, RecyclerView.d0 d0Var2) {
            this.f2261a = d0Var;
            this.f2262b = d0Var2;
        }

        public String toString() {
            return "ChangeInfo{oldHolder=" + this.f2261a + ", newHolder=" + this.f2262b + ", fromX=" + this.f2263c + ", fromY=" + this.f2264d + ", toX=" + this.f2265e + ", toY=" + this.f2266f + '}';
        }

        i(RecyclerView.d0 d0Var, RecyclerView.d0 d0Var2, int i2, int i3, int i4, int i5) {
            this(d0Var, d0Var2);
            this.f2263c = i2;
            this.f2264d = i3;
            this.f2265e = i4;
            this.f2266f = i5;
        }
    }
}
