package androidx.preference;

import android.R;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import b.g.l.b0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: PreferenceGroupAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public class h extends RecyclerView.g<l> implements Preference.c, PreferenceGroup.c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private PreferenceGroup f1977c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private List<Preference> f1978d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private List<Preference> f1979e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private List<d> f1980f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Runnable f1982h = new a();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Handler f1981g = new Handler();

    /* JADX INFO: compiled from: PreferenceGroupAdapter.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            h.this.K();
        }
    }

    /* JADX INFO: compiled from: PreferenceGroupAdapter.java */
    class b extends androidx.recyclerview.widget.f.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ List f1984a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ List f1985b;

        b(List list, List list2, j.d dVar) {
            this.f1984a = list;
            this.f1985b = list2;
        }

        @Override // androidx.recyclerview.widget.f.b
        public boolean a(int i2, int i3) {
            throw null;
        }

        @Override // androidx.recyclerview.widget.f.b
        public boolean b(int i2, int i3) {
            throw null;
        }

        @Override // androidx.recyclerview.widget.f.b
        public int d() {
            return this.f1985b.size();
        }

        @Override // androidx.recyclerview.widget.f.b
        public int e() {
            return this.f1984a.size();
        }
    }

    /* JADX INFO: compiled from: PreferenceGroupAdapter.java */
    class c implements Preference.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ PreferenceGroup f1987a;

        c(PreferenceGroup preferenceGroup) {
            this.f1987a = preferenceGroup;
        }

        @Override // androidx.preference.Preference.e
        public boolean a(Preference preference) {
            this.f1987a.Y0(Integer.MAX_VALUE);
            h.this.a(preference);
            PreferenceGroup.b bVarQ0 = this.f1987a.Q0();
            if (bVarQ0 == null) {
                return true;
            }
            bVarQ0.a();
            return true;
        }
    }

    /* JADX INFO: compiled from: PreferenceGroupAdapter.java */
    private static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f1989a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f1990b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        String f1991c;

        d(Preference preference) {
            this.f1991c = preference.getClass().getName();
            this.f1989a = preference.s();
            this.f1990b = preference.F();
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof d)) {
                return false;
            }
            d dVar = (d) obj;
            return this.f1989a == dVar.f1989a && this.f1990b == dVar.f1990b && TextUtils.equals(this.f1991c, dVar.f1991c);
        }

        public int hashCode() {
            return ((((527 + this.f1989a) * 31) + this.f1990b) * 31) + this.f1991c.hashCode();
        }
    }

    public h(PreferenceGroup preferenceGroup) {
        this.f1977c = preferenceGroup;
        this.f1977c.x0(this);
        this.f1978d = new ArrayList();
        this.f1979e = new ArrayList();
        this.f1980f = new ArrayList();
        PreferenceGroup preferenceGroup2 = this.f1977c;
        if (preferenceGroup2 instanceof PreferenceScreen) {
            B(((PreferenceScreen) preferenceGroup2).b1());
        } else {
            B(true);
        }
        K();
    }

    private androidx.preference.b D(PreferenceGroup preferenceGroup, List<Preference> list) {
        androidx.preference.b bVar = new androidx.preference.b(preferenceGroup.k(), list, preferenceGroup.p());
        bVar.z0(new c(preferenceGroup));
        return bVar;
    }

    private List<Preference> E(PreferenceGroup preferenceGroup) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int iS0 = preferenceGroup.S0();
        int i2 = 0;
        for (int i3 = 0; i3 < iS0; i3++) {
            Preference preferenceR0 = preferenceGroup.R0(i3);
            if (preferenceR0.M()) {
                if (!H(preferenceGroup) || i2 < preferenceGroup.P0()) {
                    arrayList.add(preferenceR0);
                } else {
                    arrayList2.add(preferenceR0);
                }
                if (preferenceR0 instanceof PreferenceGroup) {
                    PreferenceGroup preferenceGroup2 = (PreferenceGroup) preferenceR0;
                    if (!preferenceGroup2.T0()) {
                        continue;
                    } else {
                        if (H(preferenceGroup) && H(preferenceGroup2)) {
                            throw new IllegalStateException("Nesting an expandable group inside of another expandable group is not supported!");
                        }
                        for (Preference preference : E(preferenceGroup2)) {
                            if (!H(preferenceGroup) || i2 < preferenceGroup.P0()) {
                                arrayList.add(preference);
                            } else {
                                arrayList2.add(preference);
                            }
                            i2++;
                        }
                    }
                } else {
                    i2++;
                }
            }
        }
        if (H(preferenceGroup) && i2 > preferenceGroup.P0()) {
            arrayList.add(D(preferenceGroup, arrayList2));
        }
        return arrayList;
    }

    private void F(List<Preference> list, PreferenceGroup preferenceGroup) {
        preferenceGroup.a1();
        int iS0 = preferenceGroup.S0();
        for (int i2 = 0; i2 < iS0; i2++) {
            Preference preferenceR0 = preferenceGroup.R0(i2);
            list.add(preferenceR0);
            d dVar = new d(preferenceR0);
            if (!this.f1980f.contains(dVar)) {
                this.f1980f.add(dVar);
            }
            if (preferenceR0 instanceof PreferenceGroup) {
                PreferenceGroup preferenceGroup2 = (PreferenceGroup) preferenceR0;
                if (preferenceGroup2.T0()) {
                    F(list, preferenceGroup2);
                }
            }
            preferenceR0.x0(this);
        }
    }

    private boolean H(PreferenceGroup preferenceGroup) {
        return preferenceGroup.P0() != Integer.MAX_VALUE;
    }

    public Preference G(int i2) {
        if (i2 < 0 || i2 >= g()) {
            return null;
        }
        return this.f1979e.get(i2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    /* JADX INFO: renamed from: I, reason: merged with bridge method [inline-methods] */
    public void s(l lVar, int i2) {
        G(i2).T(lVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    /* JADX INFO: renamed from: J, reason: merged with bridge method [inline-methods] */
    public l u(ViewGroup viewGroup, int i2) {
        d dVar = this.f1980f.get(i2);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        TypedArray typedArrayObtainStyledAttributes = viewGroup.getContext().obtainStyledAttributes((AttributeSet) null, t.p);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(t.q);
        if (drawable == null) {
            drawable = b.a.k.a.a.b(viewGroup.getContext(), R.drawable.list_selector_background);
        }
        typedArrayObtainStyledAttributes.recycle();
        View viewInflate = layoutInflaterFrom.inflate(dVar.f1989a, viewGroup, false);
        if (viewInflate.getBackground() == null) {
            b0.u0(viewInflate, drawable);
        }
        ViewGroup viewGroup2 = (ViewGroup) viewInflate.findViewById(R.id.widget_frame);
        if (viewGroup2 != null) {
            int i3 = dVar.f1990b;
            if (i3 != 0) {
                layoutInflaterFrom.inflate(i3, viewGroup2);
            } else {
                viewGroup2.setVisibility(8);
            }
        }
        return new l(viewInflate);
    }

    void K() {
        Iterator<Preference> it = this.f1978d.iterator();
        while (it.hasNext()) {
            it.next().x0(null);
        }
        ArrayList arrayList = new ArrayList(this.f1978d.size());
        this.f1978d = arrayList;
        F(arrayList, this.f1977c);
        List<Preference> list = this.f1979e;
        List<Preference> listE = E(this.f1977c);
        this.f1979e = listE;
        j jVarA = this.f1977c.A();
        if (jVarA == null || jVarA.i() == null) {
            l();
        } else {
            androidx.recyclerview.widget.f.a(new b(list, listE, jVarA.i())).e(this);
        }
        Iterator<Preference> it2 = this.f1978d.iterator();
        while (it2.hasNext()) {
            it2.next().e();
        }
    }

    @Override // androidx.preference.Preference.c
    public void a(Preference preference) {
        this.f1981g.removeCallbacks(this.f1982h);
        this.f1981g.post(this.f1982h);
    }

    @Override // androidx.preference.Preference.c
    public void b(Preference preference) {
        int iIndexOf = this.f1979e.indexOf(preference);
        if (iIndexOf != -1) {
            m(iIndexOf, preference);
        }
    }

    @Override // androidx.preference.PreferenceGroup.c
    public int c(String str) {
        int size = this.f1979e.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (TextUtils.equals(str, this.f1979e.get(i2).r())) {
                return i2;
            }
        }
        return -1;
    }

    @Override // androidx.preference.PreferenceGroup.c
    public int d(Preference preference) {
        int size = this.f1979e.size();
        for (int i2 = 0; i2 < size; i2++) {
            Preference preference2 = this.f1979e.get(i2);
            if (preference2 != null && preference2.equals(preference)) {
                return i2;
            }
        }
        return -1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    public int g() {
        return this.f1979e.size();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    public long h(int i2) {
        if (k()) {
            return G(i2).p();
        }
        return -1L;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    public int i(int i2) {
        d dVar = new d(G(i2));
        int iIndexOf = this.f1980f.indexOf(dVar);
        if (iIndexOf != -1) {
            return iIndexOf;
        }
        int size = this.f1980f.size();
        this.f1980f.add(dVar);
        return size;
    }
}
