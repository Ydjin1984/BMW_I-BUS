package b.s;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.graphics.Path;
import android.util.SparseArray;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ListView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: Transition.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class m implements Cloneable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f3545b = {2, 1, 3, 4};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final g f3546c = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static ThreadLocal<b.d.a<Animator, d>> f3547d = new ThreadLocal<>();
    p H;
    private e I;
    private b.d.a<String, String> J;
    private ArrayList<s> x;
    private ArrayList<s> y;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f3548e = getClass().getName();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f3549f = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    long f3550g = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private TimeInterpolator f3551h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    ArrayList<Integer> f3552i = new ArrayList<>();
    ArrayList<View> j = new ArrayList<>();
    private ArrayList<String> k = null;
    private ArrayList<Class<?>> l = null;
    private ArrayList<Integer> m = null;
    private ArrayList<View> n = null;
    private ArrayList<Class<?>> o = null;
    private ArrayList<String> p = null;
    private ArrayList<Integer> q = null;
    private ArrayList<View> r = null;
    private ArrayList<Class<?>> s = null;
    private t t = new t();
    private t u = new t();
    q v = null;
    private int[] w = f3545b;
    private ViewGroup z = null;
    boolean A = false;
    ArrayList<Animator> B = new ArrayList<>();
    private int C = 0;
    private boolean D = false;
    private boolean E = false;
    private ArrayList<f> F = null;
    private ArrayList<Animator> G = new ArrayList<>();
    private g K = f3546c;

    /* JADX INFO: compiled from: Transition.java */
    static class a extends g {
        a() {
        }

        @Override // b.s.g
        public Path a(float f2, float f3, float f4, float f5) {
            Path path = new Path();
            path.moveTo(f2, f3);
            path.lineTo(f4, f5);
            return path;
        }
    }

    /* JADX INFO: compiled from: Transition.java */
    class b extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ b.d.a f3553a;

        b(b.d.a aVar) {
            this.f3553a = aVar;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f3553a.remove(animator);
            m.this.B.remove(animator);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            m.this.B.add(animator);
        }
    }

    /* JADX INFO: compiled from: Transition.java */
    class c extends AnimatorListenerAdapter {
        c() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            m.this.p();
            animator.removeListener(this);
        }
    }

    /* JADX INFO: compiled from: Transition.java */
    private static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        View f3556a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f3557b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        s f3558c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        m0 f3559d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        m f3560e;

        d(View view, String str, m mVar, m0 m0Var, s sVar) {
            this.f3556a = view;
            this.f3557b = str;
            this.f3558c = sVar;
            this.f3559d = m0Var;
            this.f3560e = mVar;
        }
    }

    /* JADX INFO: compiled from: Transition.java */
    public static abstract class e {
    }

    /* JADX INFO: compiled from: Transition.java */
    public interface f {
        void a(m mVar);

        void b(m mVar);

        void c(m mVar);

        void d(m mVar);

        void e(m mVar);
    }

    private static boolean H(s sVar, s sVar2, String str) {
        Object obj = sVar.f3574a.get(str);
        Object obj2 = sVar2.f3574a.get(str);
        if (obj == null && obj2 == null) {
            return false;
        }
        if (obj == null || obj2 == null) {
            return true;
        }
        return true ^ obj.equals(obj2);
    }

    private void I(b.d.a<View, s> aVar, b.d.a<View, s> aVar2, SparseArray<View> sparseArray, SparseArray<View> sparseArray2) {
        View view;
        int size = sparseArray.size();
        for (int i2 = 0; i2 < size; i2++) {
            View viewValueAt = sparseArray.valueAt(i2);
            if (viewValueAt != null && G(viewValueAt) && (view = sparseArray2.get(sparseArray.keyAt(i2))) != null && G(view)) {
                s sVar = aVar.get(viewValueAt);
                s sVar2 = aVar2.get(view);
                if (sVar != null && sVar2 != null) {
                    this.x.add(sVar);
                    this.y.add(sVar2);
                    aVar.remove(viewValueAt);
                    aVar2.remove(view);
                }
            }
        }
    }

    private void J(b.d.a<View, s> aVar, b.d.a<View, s> aVar2) {
        s sVarRemove;
        for (int size = aVar.size() - 1; size >= 0; size--) {
            View viewK = aVar.k(size);
            if (viewK != null && G(viewK) && (sVarRemove = aVar2.remove(viewK)) != null && G(sVarRemove.f3575b)) {
                this.x.add(aVar.m(size));
                this.y.add(sVarRemove);
            }
        }
    }

    private void K(b.d.a<View, s> aVar, b.d.a<View, s> aVar2, b.d.d<View> dVar, b.d.d<View> dVar2) {
        View viewE;
        int iL = dVar.l();
        for (int i2 = 0; i2 < iL; i2++) {
            View viewM = dVar.m(i2);
            if (viewM != null && G(viewM) && (viewE = dVar2.e(dVar.h(i2))) != null && G(viewE)) {
                s sVar = aVar.get(viewM);
                s sVar2 = aVar2.get(viewE);
                if (sVar != null && sVar2 != null) {
                    this.x.add(sVar);
                    this.y.add(sVar2);
                    aVar.remove(viewM);
                    aVar2.remove(viewE);
                }
            }
        }
    }

    private void L(b.d.a<View, s> aVar, b.d.a<View, s> aVar2, b.d.a<String, View> aVar3, b.d.a<String, View> aVar4) {
        View view;
        int size = aVar3.size();
        for (int i2 = 0; i2 < size; i2++) {
            View viewO = aVar3.o(i2);
            if (viewO != null && G(viewO) && (view = aVar4.get(aVar3.k(i2))) != null && G(view)) {
                s sVar = aVar.get(viewO);
                s sVar2 = aVar2.get(view);
                if (sVar != null && sVar2 != null) {
                    this.x.add(sVar);
                    this.y.add(sVar2);
                    aVar.remove(viewO);
                    aVar2.remove(view);
                }
            }
        }
    }

    private void M(t tVar, t tVar2) {
        b.d.a<View, s> aVar = new b.d.a<>(tVar.f3577a);
        b.d.a<View, s> aVar2 = new b.d.a<>(tVar2.f3577a);
        int i2 = 0;
        while (true) {
            int[] iArr = this.w;
            if (i2 >= iArr.length) {
                c(aVar, aVar2);
                return;
            }
            int i3 = iArr[i2];
            if (i3 == 1) {
                J(aVar, aVar2);
            } else if (i3 == 2) {
                L(aVar, aVar2, tVar.f3580d, tVar2.f3580d);
            } else if (i3 == 3) {
                I(aVar, aVar2, tVar.f3578b, tVar2.f3578b);
            } else if (i3 == 4) {
                K(aVar, aVar2, tVar.f3579c, tVar2.f3579c);
            }
            i2++;
        }
    }

    private void S(Animator animator, b.d.a<Animator, d> aVar) {
        if (animator != null) {
            animator.addListener(new b(aVar));
            e(animator);
        }
    }

    private void c(b.d.a<View, s> aVar, b.d.a<View, s> aVar2) {
        for (int i2 = 0; i2 < aVar.size(); i2++) {
            s sVarO = aVar.o(i2);
            if (G(sVarO.f3575b)) {
                this.x.add(sVarO);
                this.y.add(null);
            }
        }
        for (int i3 = 0; i3 < aVar2.size(); i3++) {
            s sVarO2 = aVar2.o(i3);
            if (G(sVarO2.f3575b)) {
                this.y.add(sVarO2);
                this.x.add(null);
            }
        }
    }

    private static void d(t tVar, View view, s sVar) {
        tVar.f3577a.put(view, sVar);
        int id = view.getId();
        if (id >= 0) {
            if (tVar.f3578b.indexOfKey(id) >= 0) {
                tVar.f3578b.put(id, null);
            } else {
                tVar.f3578b.put(id, view);
            }
        }
        String strM = b.g.l.b0.M(view);
        if (strM != null) {
            if (tVar.f3580d.containsKey(strM)) {
                tVar.f3580d.put(strM, null);
            } else {
                tVar.f3580d.put(strM, view);
            }
        }
        if (view.getParent() instanceof ListView) {
            ListView listView = (ListView) view.getParent();
            if (listView.getAdapter().hasStableIds()) {
                long itemIdAtPosition = listView.getItemIdAtPosition(listView.getPositionForView(view));
                if (tVar.f3579c.g(itemIdAtPosition) < 0) {
                    b.g.l.b0.z0(view, true);
                    tVar.f3579c.i(itemIdAtPosition, view);
                    return;
                }
                View viewE = tVar.f3579c.e(itemIdAtPosition);
                if (viewE != null) {
                    b.g.l.b0.z0(viewE, false);
                    tVar.f3579c.i(itemIdAtPosition, null);
                }
            }
        }
    }

    private void h(View view, boolean z) {
        if (view == null) {
            return;
        }
        int id = view.getId();
        ArrayList<Integer> arrayList = this.m;
        if (arrayList == null || !arrayList.contains(Integer.valueOf(id))) {
            ArrayList<View> arrayList2 = this.n;
            if (arrayList2 == null || !arrayList2.contains(view)) {
                ArrayList<Class<?>> arrayList3 = this.o;
                if (arrayList3 != null) {
                    int size = arrayList3.size();
                    for (int i2 = 0; i2 < size; i2++) {
                        if (this.o.get(i2).isInstance(view)) {
                            return;
                        }
                    }
                }
                if (view.getParent() instanceof ViewGroup) {
                    s sVar = new s(view);
                    if (z) {
                        j(sVar);
                    } else {
                        g(sVar);
                    }
                    sVar.f3576c.add(this);
                    i(sVar);
                    if (z) {
                        d(this.t, view, sVar);
                    } else {
                        d(this.u, view, sVar);
                    }
                }
                if (view instanceof ViewGroup) {
                    ArrayList<Integer> arrayList4 = this.q;
                    if (arrayList4 == null || !arrayList4.contains(Integer.valueOf(id))) {
                        ArrayList<View> arrayList5 = this.r;
                        if (arrayList5 == null || !arrayList5.contains(view)) {
                            ArrayList<Class<?>> arrayList6 = this.s;
                            if (arrayList6 != null) {
                                int size2 = arrayList6.size();
                                for (int i3 = 0; i3 < size2; i3++) {
                                    if (this.s.get(i3).isInstance(view)) {
                                        return;
                                    }
                                }
                            }
                            ViewGroup viewGroup = (ViewGroup) view;
                            for (int i4 = 0; i4 < viewGroup.getChildCount(); i4++) {
                                h(viewGroup.getChildAt(i4), z);
                            }
                        }
                    }
                }
            }
        }
    }

    private static b.d.a<Animator, d> x() {
        b.d.a<Animator, d> aVar = f3547d.get();
        if (aVar != null) {
            return aVar;
        }
        b.d.a<Animator, d> aVar2 = new b.d.a<>();
        f3547d.set(aVar2);
        return aVar2;
    }

    public List<String> A() {
        return this.k;
    }

    public List<Class<?>> B() {
        return this.l;
    }

    public List<View> C() {
        return this.j;
    }

    public String[] D() {
        return null;
    }

    public s E(View view, boolean z) {
        q qVar = this.v;
        if (qVar != null) {
            return qVar.E(view, z);
        }
        return (z ? this.t : this.u).f3577a.get(view);
    }

    public boolean F(s sVar, s sVar2) {
        if (sVar == null || sVar2 == null) {
            return false;
        }
        String[] strArrD = D();
        if (strArrD == null) {
            Iterator<String> it = sVar.f3574a.keySet().iterator();
            while (it.hasNext()) {
                if (H(sVar, sVar2, it.next())) {
                }
            }
            return false;
        }
        for (String str : strArrD) {
            if (!H(sVar, sVar2, str)) {
            }
        }
        return false;
        return true;
    }

    boolean G(View view) {
        ArrayList<Class<?>> arrayList;
        ArrayList<String> arrayList2;
        int id = view.getId();
        ArrayList<Integer> arrayList3 = this.m;
        if (arrayList3 != null && arrayList3.contains(Integer.valueOf(id))) {
            return false;
        }
        ArrayList<View> arrayList4 = this.n;
        if (arrayList4 != null && arrayList4.contains(view)) {
            return false;
        }
        ArrayList<Class<?>> arrayList5 = this.o;
        if (arrayList5 != null) {
            int size = arrayList5.size();
            for (int i2 = 0; i2 < size; i2++) {
                if (this.o.get(i2).isInstance(view)) {
                    return false;
                }
            }
        }
        if (this.p != null && b.g.l.b0.M(view) != null && this.p.contains(b.g.l.b0.M(view))) {
            return false;
        }
        if ((this.f3552i.size() == 0 && this.j.size() == 0 && (((arrayList = this.l) == null || arrayList.isEmpty()) && ((arrayList2 = this.k) == null || arrayList2.isEmpty()))) || this.f3552i.contains(Integer.valueOf(id)) || this.j.contains(view)) {
            return true;
        }
        ArrayList<String> arrayList6 = this.k;
        if (arrayList6 != null && arrayList6.contains(b.g.l.b0.M(view))) {
            return true;
        }
        if (this.l != null) {
            for (int i3 = 0; i3 < this.l.size(); i3++) {
                if (this.l.get(i3).isInstance(view)) {
                    return true;
                }
            }
        }
        return false;
    }

    public void N(View view) {
        if (this.E) {
            return;
        }
        b.d.a<Animator, d> aVarX = x();
        int size = aVarX.size();
        m0 m0VarD = c0.d(view);
        for (int i2 = size - 1; i2 >= 0; i2--) {
            d dVarO = aVarX.o(i2);
            if (dVarO.f3556a != null && m0VarD.equals(dVarO.f3559d)) {
                b.s.a.b(aVarX.k(i2));
            }
        }
        ArrayList<f> arrayList = this.F;
        if (arrayList != null && arrayList.size() > 0) {
            ArrayList arrayList2 = (ArrayList) this.F.clone();
            int size2 = arrayList2.size();
            for (int i3 = 0; i3 < size2; i3++) {
                ((f) arrayList2.get(i3)).a(this);
            }
        }
        this.D = true;
    }

    void O(ViewGroup viewGroup) {
        d dVar;
        this.x = new ArrayList<>();
        this.y = new ArrayList<>();
        M(this.t, this.u);
        b.d.a<Animator, d> aVarX = x();
        int size = aVarX.size();
        m0 m0VarD = c0.d(viewGroup);
        for (int i2 = size - 1; i2 >= 0; i2--) {
            Animator animatorK = aVarX.k(i2);
            if (animatorK != null && (dVar = aVarX.get(animatorK)) != null && dVar.f3556a != null && m0VarD.equals(dVar.f3559d)) {
                s sVar = dVar.f3558c;
                View view = dVar.f3556a;
                s sVarE = E(view, true);
                s sVarT = t(view, true);
                if (sVarE == null && sVarT == null) {
                    sVarT = this.u.f3577a.get(view);
                }
                if (!(sVarE == null && sVarT == null) && dVar.f3560e.F(sVar, sVarT)) {
                    if (animatorK.isRunning() || animatorK.isStarted()) {
                        animatorK.cancel();
                    } else {
                        aVarX.remove(animatorK);
                    }
                }
            }
        }
        o(viewGroup, this.t, this.u, this.x, this.y);
        T();
    }

    public m P(f fVar) {
        ArrayList<f> arrayList = this.F;
        if (arrayList == null) {
            return this;
        }
        arrayList.remove(fVar);
        if (this.F.size() == 0) {
            this.F = null;
        }
        return this;
    }

    public m Q(View view) {
        this.j.remove(view);
        return this;
    }

    public void R(View view) {
        if (this.D) {
            if (!this.E) {
                b.d.a<Animator, d> aVarX = x();
                int size = aVarX.size();
                m0 m0VarD = c0.d(view);
                for (int i2 = size - 1; i2 >= 0; i2--) {
                    d dVarO = aVarX.o(i2);
                    if (dVarO.f3556a != null && m0VarD.equals(dVarO.f3559d)) {
                        b.s.a.c(aVarX.k(i2));
                    }
                }
                ArrayList<f> arrayList = this.F;
                if (arrayList != null && arrayList.size() > 0) {
                    ArrayList arrayList2 = (ArrayList) this.F.clone();
                    int size2 = arrayList2.size();
                    for (int i3 = 0; i3 < size2; i3++) {
                        ((f) arrayList2.get(i3)).b(this);
                    }
                }
            }
            this.D = false;
        }
    }

    protected void T() {
        a0();
        b.d.a<Animator, d> aVarX = x();
        for (Animator animator : this.G) {
            if (aVarX.containsKey(animator)) {
                a0();
                S(animator, aVarX);
            }
        }
        this.G.clear();
        p();
    }

    public m U(long j) {
        this.f3550g = j;
        return this;
    }

    public void V(e eVar) {
        this.I = eVar;
    }

    public m W(TimeInterpolator timeInterpolator) {
        this.f3551h = timeInterpolator;
        return this;
    }

    public void X(g gVar) {
        if (gVar == null) {
            this.K = f3546c;
        } else {
            this.K = gVar;
        }
    }

    public void Y(p pVar) {
    }

    public m Z(long j) {
        this.f3549f = j;
        return this;
    }

    public m a(f fVar) {
        if (this.F == null) {
            this.F = new ArrayList<>();
        }
        this.F.add(fVar);
        return this;
    }

    protected void a0() {
        if (this.C == 0) {
            ArrayList<f> arrayList = this.F;
            if (arrayList != null && arrayList.size() > 0) {
                ArrayList arrayList2 = (ArrayList) this.F.clone();
                int size = arrayList2.size();
                for (int i2 = 0; i2 < size; i2++) {
                    ((f) arrayList2.get(i2)).c(this);
                }
            }
            this.E = false;
        }
        this.C++;
    }

    public m b(View view) {
        this.j.add(view);
        return this;
    }

    String b0(String str) {
        String str2 = str + getClass().getSimpleName() + "@" + Integer.toHexString(hashCode()) + ": ";
        if (this.f3550g != -1) {
            str2 = str2 + "dur(" + this.f3550g + ") ";
        }
        if (this.f3549f != -1) {
            str2 = str2 + "dly(" + this.f3549f + ") ";
        }
        if (this.f3551h != null) {
            str2 = str2 + "interp(" + this.f3551h + ") ";
        }
        if (this.f3552i.size() <= 0 && this.j.size() <= 0) {
            return str2;
        }
        String str3 = str2 + "tgts(";
        if (this.f3552i.size() > 0) {
            for (int i2 = 0; i2 < this.f3552i.size(); i2++) {
                if (i2 > 0) {
                    str3 = str3 + ", ";
                }
                str3 = str3 + this.f3552i.get(i2);
            }
        }
        if (this.j.size() > 0) {
            for (int i3 = 0; i3 < this.j.size(); i3++) {
                if (i3 > 0) {
                    str3 = str3 + ", ";
                }
                str3 = str3 + this.j.get(i3);
            }
        }
        return str3 + ")";
    }

    protected void e(Animator animator) {
        if (animator == null) {
            p();
            return;
        }
        if (q() >= 0) {
            animator.setDuration(q());
        }
        if (y() >= 0) {
            animator.setStartDelay(y() + animator.getStartDelay());
        }
        if (s() != null) {
            animator.setInterpolator(s());
        }
        animator.addListener(new c());
        animator.start();
    }

    protected void f() {
        for (int size = this.B.size() - 1; size >= 0; size--) {
            this.B.get(size).cancel();
        }
        ArrayList<f> arrayList = this.F;
        if (arrayList == null || arrayList.size() <= 0) {
            return;
        }
        ArrayList arrayList2 = (ArrayList) this.F.clone();
        int size2 = arrayList2.size();
        for (int i2 = 0; i2 < size2; i2++) {
            ((f) arrayList2.get(i2)).d(this);
        }
    }

    public abstract void g(s sVar);

    void i(s sVar) {
        if (this.H != null && !sVar.f3574a.isEmpty()) {
            throw null;
        }
    }

    public abstract void j(s sVar);

    void k(ViewGroup viewGroup, boolean z) {
        ArrayList<String> arrayList;
        ArrayList<Class<?>> arrayList2;
        b.d.a<String, String> aVar;
        l(z);
        if ((this.f3552i.size() > 0 || this.j.size() > 0) && (((arrayList = this.k) == null || arrayList.isEmpty()) && ((arrayList2 = this.l) == null || arrayList2.isEmpty()))) {
            for (int i2 = 0; i2 < this.f3552i.size(); i2++) {
                View viewFindViewById = viewGroup.findViewById(this.f3552i.get(i2).intValue());
                if (viewFindViewById != null) {
                    s sVar = new s(viewFindViewById);
                    if (z) {
                        j(sVar);
                    } else {
                        g(sVar);
                    }
                    sVar.f3576c.add(this);
                    i(sVar);
                    if (z) {
                        d(this.t, viewFindViewById, sVar);
                    } else {
                        d(this.u, viewFindViewById, sVar);
                    }
                }
            }
            for (int i3 = 0; i3 < this.j.size(); i3++) {
                View view = this.j.get(i3);
                s sVar2 = new s(view);
                if (z) {
                    j(sVar2);
                } else {
                    g(sVar2);
                }
                sVar2.f3576c.add(this);
                i(sVar2);
                if (z) {
                    d(this.t, view, sVar2);
                } else {
                    d(this.u, view, sVar2);
                }
            }
        } else {
            h(viewGroup, z);
        }
        if (z || (aVar = this.J) == null) {
            return;
        }
        int size = aVar.size();
        ArrayList arrayList3 = new ArrayList(size);
        for (int i4 = 0; i4 < size; i4++) {
            arrayList3.add(this.t.f3580d.remove(this.J.k(i4)));
        }
        for (int i5 = 0; i5 < size; i5++) {
            View view2 = (View) arrayList3.get(i5);
            if (view2 != null) {
                this.t.f3580d.put(this.J.o(i5), view2);
            }
        }
    }

    void l(boolean z) {
        if (z) {
            this.t.f3577a.clear();
            this.t.f3578b.clear();
            this.t.f3579c.b();
        } else {
            this.u.f3577a.clear();
            this.u.f3578b.clear();
            this.u.f3579c.b();
        }
    }

    @Override // 
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public m clone() {
        try {
            m mVar = (m) super.clone();
            mVar.G = new ArrayList<>();
            mVar.t = new t();
            mVar.u = new t();
            mVar.x = null;
            mVar.y = null;
            return mVar;
        } catch (CloneNotSupportedException unused) {
            return null;
        }
    }

    public Animator n(ViewGroup viewGroup, s sVar, s sVar2) {
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x003c  */
    protected void o(ViewGroup viewGroup, t tVar, t tVar2, ArrayList<s> arrayList, ArrayList<s> arrayList2) {
        int i2;
        View view;
        Animator animator;
        s sVar;
        Animator animator2;
        s sVar2;
        b.d.a<Animator, d> aVarX = x();
        SparseIntArray sparseIntArray = new SparseIntArray();
        int size = arrayList.size();
        int i3 = 0;
        while (i3 < size) {
            s sVar3 = arrayList.get(i3);
            s sVar4 = arrayList2.get(i3);
            if (sVar3 != null && !sVar3.f3576c.contains(this)) {
                sVar3 = null;
            }
            if (sVar4 != null && !sVar4.f3576c.contains(this)) {
                sVar4 = null;
            }
            if (sVar3 == null && sVar4 == null) {
                i2 = size;
            } else {
                if (sVar3 == null || sVar4 == null || F(sVar3, sVar4)) {
                    Animator animatorN = n(viewGroup, sVar3, sVar4);
                    if (animatorN != null) {
                        if (sVar4 != null) {
                            View view2 = sVar4.f3575b;
                            String[] strArrD = D();
                            if (strArrD != null && strArrD.length > 0) {
                                sVar2 = new s(view2);
                                s sVar5 = tVar2.f3577a.get(view2);
                                if (sVar5 != null) {
                                    int i4 = 0;
                                    while (i4 < strArrD.length) {
                                        sVar2.f3574a.put(strArrD[i4], sVar5.f3574a.get(strArrD[i4]));
                                        i4++;
                                        animatorN = animatorN;
                                        size = size;
                                        sVar5 = sVar5;
                                    }
                                }
                                Animator animator3 = animatorN;
                                i2 = size;
                                int size2 = aVarX.size();
                                int i5 = 0;
                                while (true) {
                                    if (i5 >= size2) {
                                        animator2 = animator3;
                                        break;
                                    }
                                    d dVar = aVarX.get(aVarX.k(i5));
                                    if (dVar.f3558c != null && dVar.f3556a == view2 && dVar.f3557b.equals(u()) && dVar.f3558c.equals(sVar2)) {
                                        animator2 = null;
                                        break;
                                    }
                                    i5++;
                                }
                            } else {
                                i2 = size;
                                animator2 = animatorN;
                                sVar2 = null;
                            }
                            view = view2;
                            animator = animator2;
                            sVar = sVar2;
                        } else {
                            i2 = size;
                            view = sVar3.f3575b;
                            animator = animatorN;
                            sVar = null;
                        }
                        if (animator == null) {
                            continue;
                        } else {
                            if (this.H != null) {
                                throw null;
                            }
                            aVarX.put(animator, new d(view, u(), this, c0.d(viewGroup), sVar));
                            this.G.add(animator);
                        }
                    }
                }
                i2 = size;
            }
            i3++;
            size = i2;
        }
        if (sparseIntArray.size() != 0) {
            for (int i6 = 0; i6 < sparseIntArray.size(); i6++) {
                Animator animator4 = this.G.get(sparseIntArray.keyAt(i6));
                animator4.setStartDelay((((long) sparseIntArray.valueAt(i6)) - Long.MAX_VALUE) + animator4.getStartDelay());
            }
        }
    }

    protected void p() {
        int i2 = this.C - 1;
        this.C = i2;
        if (i2 == 0) {
            ArrayList<f> arrayList = this.F;
            if (arrayList != null && arrayList.size() > 0) {
                ArrayList arrayList2 = (ArrayList) this.F.clone();
                int size = arrayList2.size();
                for (int i3 = 0; i3 < size; i3++) {
                    ((f) arrayList2.get(i3)).e(this);
                }
            }
            for (int i4 = 0; i4 < this.t.f3579c.l(); i4++) {
                View viewM = this.t.f3579c.m(i4);
                if (viewM != null) {
                    b.g.l.b0.z0(viewM, false);
                }
            }
            for (int i5 = 0; i5 < this.u.f3579c.l(); i5++) {
                View viewM2 = this.u.f3579c.m(i5);
                if (viewM2 != null) {
                    b.g.l.b0.z0(viewM2, false);
                }
            }
            this.E = true;
        }
    }

    public long q() {
        return this.f3550g;
    }

    public e r() {
        return this.I;
    }

    public TimeInterpolator s() {
        return this.f3551h;
    }

    s t(View view, boolean z) {
        q qVar = this.v;
        if (qVar != null) {
            return qVar.t(view, z);
        }
        ArrayList<s> arrayList = z ? this.x : this.y;
        if (arrayList == null) {
            return null;
        }
        int size = arrayList.size();
        int i2 = -1;
        for (int i3 = 0; i3 < size; i3++) {
            s sVar = arrayList.get(i3);
            if (sVar == null) {
                return null;
            }
            if (sVar.f3575b == view) {
                i2 = i3;
                break;
            }
        }
        if (i2 >= 0) {
            return (z ? this.y : this.x).get(i2);
        }
        return null;
    }

    public String toString() {
        return b0("");
    }

    public String u() {
        return this.f3548e;
    }

    public g v() {
        return this.K;
    }

    public p w() {
        return this.H;
    }

    public long y() {
        return this.f3549f;
    }

    public List<Integer> z() {
        return this.f3552i;
    }
}
