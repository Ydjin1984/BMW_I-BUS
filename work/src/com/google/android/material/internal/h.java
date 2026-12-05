package com.google.android.material.internal;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.SubMenu;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import b.g.l.b0;
import b.g.l.j0;
import java.util.ArrayList;

/* JADX INFO: compiled from: NavigationMenuPresenter.java */
/* JADX INFO: loaded from: classes.dex */
public class h implements androidx.appcompat.view.menu.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private NavigationMenuView f6801b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    LinearLayout f6802c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private androidx.appcompat.view.menu.m.a f6803d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    androidx.appcompat.view.menu.g f6804e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f6805f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    c f6806g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    LayoutInflater f6807h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    int f6808i;
    boolean j;
    ColorStateList k;
    ColorStateList l;
    Drawable m;
    int n;
    int o;
    int p;
    boolean q;
    private int s;
    private int t;
    int u;
    boolean r = true;
    private int v = -1;
    final View.OnClickListener w = new a();

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            boolean z = true;
            h.this.K(true);
            androidx.appcompat.view.menu.i itemData = ((NavigationMenuItemView) view).getItemData();
            h hVar = h.this;
            boolean zO = hVar.f6804e.O(itemData, hVar, 0);
            if (itemData != null && itemData.isCheckable() && zO) {
                h.this.f6806g.M(itemData);
            } else {
                z = false;
            }
            h.this.K(false);
            if (z) {
                h.this.n(false);
            }
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static class b extends l {
        public b(View view) {
            super(view);
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private class c extends RecyclerView.g<l> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final ArrayList<e> f6810c = new ArrayList<>();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private androidx.appcompat.view.menu.i f6811d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private boolean f6812e;

        c() {
            K();
        }

        private void D(int i2, int i3) {
            while (i2 < i3) {
                ((g) this.f6810c.get(i2)).f6817b = true;
                i2++;
            }
        }

        private void K() {
            if (this.f6812e) {
                return;
            }
            this.f6812e = true;
            this.f6810c.clear();
            this.f6810c.add(new d());
            int i2 = -1;
            int size = h.this.f6804e.G().size();
            boolean z = false;
            int size2 = 0;
            for (int i3 = 0; i3 < size; i3++) {
                androidx.appcompat.view.menu.i iVar = h.this.f6804e.G().get(i3);
                if (iVar.isChecked()) {
                    M(iVar);
                }
                if (iVar.isCheckable()) {
                    iVar.t(false);
                }
                if (iVar.hasSubMenu()) {
                    SubMenu subMenu = iVar.getSubMenu();
                    if (subMenu.hasVisibleItems()) {
                        if (i3 != 0) {
                            this.f6810c.add(new f(h.this.u, 0));
                        }
                        this.f6810c.add(new g(iVar));
                        int size3 = this.f6810c.size();
                        int size4 = subMenu.size();
                        boolean z2 = false;
                        for (int i4 = 0; i4 < size4; i4++) {
                            androidx.appcompat.view.menu.i iVar2 = (androidx.appcompat.view.menu.i) subMenu.getItem(i4);
                            if (iVar2.isVisible()) {
                                if (!z2 && iVar2.getIcon() != null) {
                                    z2 = true;
                                }
                                if (iVar2.isCheckable()) {
                                    iVar2.t(false);
                                }
                                if (iVar.isChecked()) {
                                    M(iVar);
                                }
                                this.f6810c.add(new g(iVar2));
                            }
                        }
                        if (z2) {
                            D(size3, this.f6810c.size());
                        }
                    }
                } else {
                    int groupId = iVar.getGroupId();
                    if (groupId != i2) {
                        size2 = this.f6810c.size();
                        z = iVar.getIcon() != null;
                        if (i3 != 0) {
                            size2++;
                            ArrayList<e> arrayList = this.f6810c;
                            int i5 = h.this.u;
                            arrayList.add(new f(i5, i5));
                        }
                    } else if (!z && iVar.getIcon() != null) {
                        D(size2, this.f6810c.size());
                        z = true;
                    }
                    g gVar = new g(iVar);
                    gVar.f6817b = z;
                    this.f6810c.add(gVar);
                    i2 = groupId;
                }
            }
            this.f6812e = false;
        }

        public Bundle E() {
            Bundle bundle = new Bundle();
            androidx.appcompat.view.menu.i iVar = this.f6811d;
            if (iVar != null) {
                bundle.putInt("android:menu:checked", iVar.getItemId());
            }
            SparseArray<? extends Parcelable> sparseArray = new SparseArray<>();
            int size = this.f6810c.size();
            for (int i2 = 0; i2 < size; i2++) {
                e eVar = this.f6810c.get(i2);
                if (eVar instanceof g) {
                    androidx.appcompat.view.menu.i iVarA = ((g) eVar).a();
                    View actionView = iVarA != null ? iVarA.getActionView() : null;
                    if (actionView != null) {
                        com.google.android.material.internal.j jVar = new com.google.android.material.internal.j();
                        actionView.saveHierarchyState(jVar);
                        sparseArray.put(iVarA.getItemId(), jVar);
                    }
                }
            }
            bundle.putSparseParcelableArray("android:menu:action_views", sparseArray);
            return bundle;
        }

        public androidx.appcompat.view.menu.i F() {
            return this.f6811d;
        }

        int G() {
            int i2 = h.this.f6802c.getChildCount() == 0 ? 0 : 1;
            for (int i3 = 0; i3 < h.this.f6806g.g(); i3++) {
                if (h.this.f6806g.i(i3) == 0) {
                    i2++;
                }
            }
            return i2;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.g
        /* JADX INFO: renamed from: H, reason: merged with bridge method [inline-methods] */
        public void s(l lVar, int i2) {
            int i3 = i(i2);
            if (i3 != 0) {
                if (i3 == 1) {
                    ((TextView) lVar.f2104b).setText(((g) this.f6810c.get(i2)).a().getTitle());
                    return;
                } else {
                    if (i3 != 2) {
                        return;
                    }
                    f fVar = (f) this.f6810c.get(i2);
                    lVar.f2104b.setPadding(0, fVar.b(), 0, fVar.a());
                    return;
                }
            }
            NavigationMenuItemView navigationMenuItemView = (NavigationMenuItemView) lVar.f2104b;
            navigationMenuItemView.setIconTintList(h.this.l);
            h hVar = h.this;
            if (hVar.j) {
                navigationMenuItemView.setTextAppearance(hVar.f6808i);
            }
            ColorStateList colorStateList = h.this.k;
            if (colorStateList != null) {
                navigationMenuItemView.setTextColor(colorStateList);
            }
            Drawable drawable = h.this.m;
            b0.u0(navigationMenuItemView, drawable != null ? drawable.getConstantState().newDrawable() : null);
            g gVar = (g) this.f6810c.get(i2);
            navigationMenuItemView.setNeedsEmptyIcon(gVar.f6817b);
            navigationMenuItemView.setHorizontalPadding(h.this.n);
            navigationMenuItemView.setIconPadding(h.this.o);
            h hVar2 = h.this;
            if (hVar2.q) {
                navigationMenuItemView.setIconSize(hVar2.p);
            }
            navigationMenuItemView.setMaxLines(h.this.s);
            navigationMenuItemView.e(gVar.a(), 0);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.g
        /* JADX INFO: renamed from: I, reason: merged with bridge method [inline-methods] */
        public l u(ViewGroup viewGroup, int i2) {
            if (i2 == 0) {
                h hVar = h.this;
                return new i(hVar.f6807h, viewGroup, hVar.w);
            }
            if (i2 == 1) {
                return new k(h.this.f6807h, viewGroup);
            }
            if (i2 == 2) {
                return new j(h.this.f6807h, viewGroup);
            }
            if (i2 != 3) {
                return null;
            }
            return new b(h.this.f6802c);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.g
        /* JADX INFO: renamed from: J, reason: merged with bridge method [inline-methods] */
        public void z(l lVar) {
            if (lVar instanceof i) {
                ((NavigationMenuItemView) lVar.f2104b).D();
            }
        }

        public void L(Bundle bundle) {
            androidx.appcompat.view.menu.i iVarA;
            View actionView;
            com.google.android.material.internal.j jVar;
            androidx.appcompat.view.menu.i iVarA2;
            int i2 = bundle.getInt("android:menu:checked", 0);
            if (i2 != 0) {
                this.f6812e = true;
                int size = this.f6810c.size();
                for (int i3 = 0; i3 < size; i3++) {
                    e eVar = this.f6810c.get(i3);
                    if ((eVar instanceof g) && (iVarA2 = ((g) eVar).a()) != null && iVarA2.getItemId() == i2) {
                        M(iVarA2);
                        break;
                    }
                }
                this.f6812e = false;
                K();
            }
            SparseArray sparseParcelableArray = bundle.getSparseParcelableArray("android:menu:action_views");
            if (sparseParcelableArray != null) {
                int size2 = this.f6810c.size();
                for (int i4 = 0; i4 < size2; i4++) {
                    e eVar2 = this.f6810c.get(i4);
                    if ((eVar2 instanceof g) && (iVarA = ((g) eVar2).a()) != null && (actionView = iVarA.getActionView()) != null && (jVar = (com.google.android.material.internal.j) sparseParcelableArray.get(iVarA.getItemId())) != null) {
                        actionView.restoreHierarchyState(jVar);
                    }
                }
            }
        }

        public void M(androidx.appcompat.view.menu.i iVar) {
            if (this.f6811d == iVar || !iVar.isCheckable()) {
                return;
            }
            androidx.appcompat.view.menu.i iVar2 = this.f6811d;
            if (iVar2 != null) {
                iVar2.setChecked(false);
            }
            this.f6811d = iVar;
            iVar.setChecked(true);
        }

        public void N(boolean z) {
            this.f6812e = z;
        }

        public void O() {
            K();
            l();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.g
        public int g() {
            return this.f6810c.size();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.g
        public long h(int i2) {
            return i2;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.g
        public int i(int i2) {
            e eVar = this.f6810c.get(i2);
            if (eVar instanceof f) {
                return 2;
            }
            if (eVar instanceof d) {
                return 3;
            }
            if (eVar instanceof g) {
                return ((g) eVar).a().hasSubMenu() ? 1 : 0;
            }
            throw new RuntimeException("Unknown item type.");
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static class d implements e {
        d() {
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private interface e {
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static class f implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int f6814a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f6815b;

        public f(int i2, int i3) {
            this.f6814a = i2;
            this.f6815b = i3;
        }

        public int a() {
            return this.f6815b;
        }

        public int b() {
            return this.f6814a;
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static class g implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final androidx.appcompat.view.menu.i f6816a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f6817b;

        g(androidx.appcompat.view.menu.i iVar) {
            this.f6816a = iVar;
        }

        public androidx.appcompat.view.menu.i a() {
            return this.f6816a;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.internal.h$h, reason: collision with other inner class name */
    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private class C0178h extends androidx.recyclerview.widget.p {
        C0178h(RecyclerView recyclerView) {
            super(recyclerView);
        }

        @Override // androidx.recyclerview.widget.p, b.g.l.d
        public void g(View view, b.g.l.k0.c cVar) {
            super.g(view, cVar);
            cVar.d0(b.g.l.k0.c.b.a(h.this.f6806g.G(), 0, false));
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static class i extends l {
        public i(LayoutInflater layoutInflater, ViewGroup viewGroup, View.OnClickListener onClickListener) {
            super(layoutInflater.inflate(c.b.a.b.h.f4060c, viewGroup, false));
            this.f2104b.setOnClickListener(onClickListener);
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static class j extends l {
        public j(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            super(layoutInflater.inflate(c.b.a.b.h.f4062e, viewGroup, false));
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static class k extends l {
        public k(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            super(layoutInflater.inflate(c.b.a.b.h.f4063f, viewGroup, false));
        }
    }

    /* JADX INFO: compiled from: NavigationMenuPresenter.java */
    private static abstract class l extends RecyclerView.d0 {
        public l(View view) {
            super(view);
        }
    }

    private void L() {
        int i2 = (this.f6802c.getChildCount() == 0 && this.r) ? this.t : 0;
        NavigationMenuView navigationMenuView = this.f6801b;
        navigationMenuView.setPadding(0, i2, 0, navigationMenuView.getPaddingBottom());
    }

    public void A(int i2) {
        this.f6805f = i2;
    }

    public void B(Drawable drawable) {
        this.m = drawable;
        n(false);
    }

    public void C(int i2) {
        this.n = i2;
        n(false);
    }

    public void D(int i2) {
        this.o = i2;
        n(false);
    }

    public void E(int i2) {
        if (this.p != i2) {
            this.p = i2;
            this.q = true;
            n(false);
        }
    }

    public void F(ColorStateList colorStateList) {
        this.l = colorStateList;
        n(false);
    }

    public void G(int i2) {
        this.s = i2;
        n(false);
    }

    public void H(int i2) {
        this.f6808i = i2;
        this.j = true;
        n(false);
    }

    public void I(ColorStateList colorStateList) {
        this.k = colorStateList;
        n(false);
    }

    public void J(int i2) {
        this.v = i2;
        NavigationMenuView navigationMenuView = this.f6801b;
        if (navigationMenuView != null) {
            navigationMenuView.setOverScrollMode(i2);
        }
    }

    public void K(boolean z) {
        c cVar = this.f6806g;
        if (cVar != null) {
            cVar.N(z);
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public void a(androidx.appcompat.view.menu.g gVar, boolean z) {
        androidx.appcompat.view.menu.m.a aVar = this.f6803d;
        if (aVar != null) {
            aVar.a(gVar, z);
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public int c() {
        return this.f6805f;
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean d() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public Parcelable e() {
        Bundle bundle = new Bundle();
        if (this.f6801b != null) {
            SparseArray<Parcelable> sparseArray = new SparseArray<>();
            this.f6801b.saveHierarchyState(sparseArray);
            bundle.putSparseParcelableArray("android:menu:list", sparseArray);
        }
        c cVar = this.f6806g;
        if (cVar != null) {
            bundle.putBundle("android:menu:adapter", cVar.E());
        }
        if (this.f6802c != null) {
            SparseArray<? extends Parcelable> sparseArray2 = new SparseArray<>();
            this.f6802c.saveHierarchyState(sparseArray2);
            bundle.putSparseParcelableArray("android:menu:header", sparseArray2);
        }
        return bundle;
    }

    @Override // androidx.appcompat.view.menu.m
    public void f(Context context, androidx.appcompat.view.menu.g gVar) {
        this.f6807h = LayoutInflater.from(context);
        this.f6804e = gVar;
        this.u = context.getResources().getDimensionPixelOffset(c.b.a.b.d.f4035f);
    }

    public void g(View view) {
        this.f6802c.addView(view);
        NavigationMenuView navigationMenuView = this.f6801b;
        navigationMenuView.setPadding(0, 0, 0, navigationMenuView.getPaddingBottom());
    }

    @Override // androidx.appcompat.view.menu.m
    public void h(Parcelable parcelable) {
        if (parcelable instanceof Bundle) {
            Bundle bundle = (Bundle) parcelable;
            SparseArray<Parcelable> sparseParcelableArray = bundle.getSparseParcelableArray("android:menu:list");
            if (sparseParcelableArray != null) {
                this.f6801b.restoreHierarchyState(sparseParcelableArray);
            }
            Bundle bundle2 = bundle.getBundle("android:menu:adapter");
            if (bundle2 != null) {
                this.f6806g.L(bundle2);
            }
            SparseArray sparseParcelableArray2 = bundle.getSparseParcelableArray("android:menu:header");
            if (sparseParcelableArray2 != null) {
                this.f6802c.restoreHierarchyState(sparseParcelableArray2);
            }
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean i(androidx.appcompat.view.menu.g gVar, androidx.appcompat.view.menu.i iVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean j(androidx.appcompat.view.menu.g gVar, androidx.appcompat.view.menu.i iVar) {
        return false;
    }

    public void l(j0 j0Var) {
        int iM = j0Var.m();
        if (this.t != iM) {
            this.t = iM;
            L();
        }
        NavigationMenuView navigationMenuView = this.f6801b;
        navigationMenuView.setPadding(0, navigationMenuView.getPaddingTop(), 0, j0Var.j());
        b0.h(this.f6802c, j0Var);
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean m(androidx.appcompat.view.menu.r rVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public void n(boolean z) {
        c cVar = this.f6806g;
        if (cVar != null) {
            cVar.O();
        }
    }

    public androidx.appcompat.view.menu.i o() {
        return this.f6806g.F();
    }

    public int p() {
        return this.f6802c.getChildCount();
    }

    public Drawable q() {
        return this.m;
    }

    public int r() {
        return this.n;
    }

    public int s() {
        return this.o;
    }

    public int t() {
        return this.s;
    }

    public ColorStateList u() {
        return this.k;
    }

    public ColorStateList v() {
        return this.l;
    }

    public androidx.appcompat.view.menu.n w(ViewGroup viewGroup) {
        if (this.f6801b == null) {
            NavigationMenuView navigationMenuView = (NavigationMenuView) this.f6807h.inflate(c.b.a.b.h.f4064g, viewGroup, false);
            this.f6801b = navigationMenuView;
            navigationMenuView.setAccessibilityDelegateCompat(new C0178h(this.f6801b));
            if (this.f6806g == null) {
                this.f6806g = new c();
            }
            int i2 = this.v;
            if (i2 != -1) {
                this.f6801b.setOverScrollMode(i2);
            }
            this.f6802c = (LinearLayout) this.f6807h.inflate(c.b.a.b.h.f4061d, (ViewGroup) this.f6801b, false);
            this.f6801b.setAdapter(this.f6806g);
        }
        return this.f6801b;
    }

    public View x(int i2) {
        View viewInflate = this.f6807h.inflate(i2, (ViewGroup) this.f6802c, false);
        g(viewInflate);
        return viewInflate;
    }

    public void y(boolean z) {
        if (this.r != z) {
            this.r = z;
            L();
        }
    }

    public void z(androidx.appcompat.view.menu.i iVar) {
        this.f6806g.M(iVar);
    }
}
