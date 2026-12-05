package androidx.appcompat.view.menu;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import java.util.ArrayList;

/* JADX INFO: compiled from: MenuAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends BaseAdapter {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    g f388b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f389c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f390d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final boolean f391e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final LayoutInflater f392f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f393g;

    public f(g gVar, LayoutInflater layoutInflater, boolean z, int i2) {
        this.f391e = z;
        this.f392f = layoutInflater;
        this.f388b = gVar;
        this.f393g = i2;
        a();
    }

    void a() {
        i iVarX = this.f388b.x();
        if (iVarX != null) {
            ArrayList<i> arrayListB = this.f388b.B();
            int size = arrayListB.size();
            for (int i2 = 0; i2 < size; i2++) {
                if (arrayListB.get(i2) == iVarX) {
                    this.f389c = i2;
                    return;
                }
            }
        }
        this.f389c = -1;
    }

    public g b() {
        return this.f388b;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public i getItem(int i2) {
        ArrayList<i> arrayListB = this.f391e ? this.f388b.B() : this.f388b.G();
        int i3 = this.f389c;
        if (i3 >= 0 && i2 >= i3) {
            i2++;
        }
        return arrayListB.get(i2);
    }

    public void d(boolean z) {
        this.f390d = z;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        ArrayList<i> arrayListB = this.f391e ? this.f388b.B() : this.f388b.G();
        return this.f389c < 0 ? arrayListB.size() : arrayListB.size() - 1;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i2) {
        return i2;
    }

    @Override // android.widget.Adapter
    public View getView(int i2, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = this.f392f.inflate(this.f393g, viewGroup, false);
        }
        int groupId = getItem(i2).getGroupId();
        int i3 = i2 - 1;
        ListMenuItemView listMenuItemView = (ListMenuItemView) view;
        listMenuItemView.setGroupDividerEnabled(this.f388b.H() && groupId != (i3 >= 0 ? getItem(i3).getGroupId() : groupId));
        n.a aVar = (n.a) view;
        if (this.f390d) {
            listMenuItemView.setForceShowIcon(true);
        }
        aVar.e(getItem(i2), 0);
        return view;
    }

    @Override // android.widget.BaseAdapter
    public void notifyDataSetChanged() {
        a();
        super.notifyDataSetChanged();
    }
}
