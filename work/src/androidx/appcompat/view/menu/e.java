package androidx.appcompat.view.menu;

import android.content.Context;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.SparseArray;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.ListAdapter;
import java.util.ArrayList;

/* JADX INFO: compiled from: ListMenuPresenter.java */
/* JADX INFO: loaded from: classes.dex */
public class e implements m, AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Context f378b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    LayoutInflater f379c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    g f380d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    ExpandedMenuView f381e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f382f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f383g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f384h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private m.a f385i;
    a j;
    private int k;

    /* JADX INFO: compiled from: ListMenuPresenter.java */
    private class a extends BaseAdapter {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f386b = -1;

        public a() {
            a();
        }

        void a() {
            i iVarX = e.this.f380d.x();
            if (iVarX != null) {
                ArrayList<i> arrayListB = e.this.f380d.B();
                int size = arrayListB.size();
                for (int i2 = 0; i2 < size; i2++) {
                    if (arrayListB.get(i2) == iVarX) {
                        this.f386b = i2;
                        return;
                    }
                }
            }
            this.f386b = -1;
        }

        @Override // android.widget.Adapter
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public i getItem(int i2) {
            ArrayList<i> arrayListB = e.this.f380d.B();
            int i3 = i2 + e.this.f382f;
            int i4 = this.f386b;
            if (i4 >= 0 && i3 >= i4) {
                i3++;
            }
            return arrayListB.get(i3);
        }

        @Override // android.widget.Adapter
        public int getCount() {
            int size = e.this.f380d.B().size() - e.this.f382f;
            return this.f386b < 0 ? size : size - 1;
        }

        @Override // android.widget.Adapter
        public long getItemId(int i2) {
            return i2;
        }

        @Override // android.widget.Adapter
        public View getView(int i2, View view, ViewGroup viewGroup) {
            if (view == null) {
                e eVar = e.this;
                view = eVar.f379c.inflate(eVar.f384h, viewGroup, false);
            }
            ((n.a) view).e(getItem(i2), 0);
            return view;
        }

        @Override // android.widget.BaseAdapter
        public void notifyDataSetChanged() {
            a();
            super.notifyDataSetChanged();
        }
    }

    public e(Context context, int i2) {
        this(i2, 0);
        this.f378b = context;
        this.f379c = LayoutInflater.from(context);
    }

    @Override // androidx.appcompat.view.menu.m
    public void a(g gVar, boolean z) {
        m.a aVar = this.f385i;
        if (aVar != null) {
            aVar.a(gVar, z);
        }
    }

    public ListAdapter b() {
        if (this.j == null) {
            this.j = new a();
        }
        return this.j;
    }

    @Override // androidx.appcompat.view.menu.m
    public int c() {
        return this.k;
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean d() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public Parcelable e() {
        if (this.f381e == null) {
            return null;
        }
        Bundle bundle = new Bundle();
        o(bundle);
        return bundle;
    }

    @Override // androidx.appcompat.view.menu.m
    public void f(Context context, g gVar) {
        if (this.f383g != 0) {
            ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, this.f383g);
            this.f378b = contextThemeWrapper;
            this.f379c = LayoutInflater.from(contextThemeWrapper);
        } else if (this.f378b != null) {
            this.f378b = context;
            if (this.f379c == null) {
                this.f379c = LayoutInflater.from(context);
            }
        }
        this.f380d = gVar;
        a aVar = this.j;
        if (aVar != null) {
            aVar.notifyDataSetChanged();
        }
    }

    public n g(ViewGroup viewGroup) {
        if (this.f381e == null) {
            this.f381e = (ExpandedMenuView) this.f379c.inflate(b.a.g.f2482g, viewGroup, false);
            if (this.j == null) {
                this.j = new a();
            }
            this.f381e.setAdapter((ListAdapter) this.j);
            this.f381e.setOnItemClickListener(this);
        }
        return this.f381e;
    }

    @Override // androidx.appcompat.view.menu.m
    public void h(Parcelable parcelable) {
        l((Bundle) parcelable);
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean i(g gVar, i iVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean j(g gVar, i iVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public void k(m.a aVar) {
        this.f385i = aVar;
    }

    public void l(Bundle bundle) {
        SparseArray<Parcelable> sparseParcelableArray = bundle.getSparseParcelableArray("android:menu:list");
        if (sparseParcelableArray != null) {
            this.f381e.restoreHierarchyState(sparseParcelableArray);
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean m(r rVar) {
        if (!rVar.hasVisibleItems()) {
            return false;
        }
        new h(rVar).d(null);
        m.a aVar = this.f385i;
        if (aVar == null) {
            return true;
        }
        aVar.b(rVar);
        return true;
    }

    @Override // androidx.appcompat.view.menu.m
    public void n(boolean z) {
        a aVar = this.j;
        if (aVar != null) {
            aVar.notifyDataSetChanged();
        }
    }

    public void o(Bundle bundle) {
        SparseArray<Parcelable> sparseArray = new SparseArray<>();
        ExpandedMenuView expandedMenuView = this.f381e;
        if (expandedMenuView != null) {
            expandedMenuView.saveHierarchyState(sparseArray);
        }
        bundle.putSparseParcelableArray("android:menu:list", sparseArray);
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
        this.f380d.O(this.j.getItem(i2), this, 0);
    }

    public e(int i2, int i3) {
        this.f384h = i2;
        this.f383g = i3;
    }
}
