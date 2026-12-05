package androidx.appcompat.view.menu;

import android.content.Context;
import android.view.MenuItem;
import android.view.SubMenu;

/* JADX INFO: compiled from: BaseMenuWrapper.java */
/* JADX INFO: loaded from: classes.dex */
abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final Context f358a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private b.d.g<b.g.f.a.b, MenuItem> f359b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b.d.g<b.g.f.a.c, SubMenu> f360c;

    c(Context context) {
        this.f358a = context;
    }

    final MenuItem c(MenuItem menuItem) {
        if (!(menuItem instanceof b.g.f.a.b)) {
            return menuItem;
        }
        b.g.f.a.b bVar = (b.g.f.a.b) menuItem;
        if (this.f359b == null) {
            this.f359b = new b.d.g<>();
        }
        MenuItem menuItem2 = this.f359b.get(menuItem);
        if (menuItem2 != null) {
            return menuItem2;
        }
        j jVar = new j(this.f358a, bVar);
        this.f359b.put(bVar, jVar);
        return jVar;
    }

    final SubMenu d(SubMenu subMenu) {
        if (!(subMenu instanceof b.g.f.a.c)) {
            return subMenu;
        }
        b.g.f.a.c cVar = (b.g.f.a.c) subMenu;
        if (this.f360c == null) {
            this.f360c = new b.d.g<>();
        }
        SubMenu subMenu2 = this.f360c.get(cVar);
        if (subMenu2 != null) {
            return subMenu2;
        }
        s sVar = new s(this.f358a, cVar);
        this.f360c.put(cVar, sVar);
        return sVar;
    }

    final void e() {
        b.d.g<b.g.f.a.b, MenuItem> gVar = this.f359b;
        if (gVar != null) {
            gVar.clear();
        }
        b.d.g<b.g.f.a.c, SubMenu> gVar2 = this.f360c;
        if (gVar2 != null) {
            gVar2.clear();
        }
    }

    final void f(int i2) {
        if (this.f359b == null) {
            return;
        }
        int i3 = 0;
        while (i3 < this.f359b.size()) {
            if (this.f359b.k(i3).getGroupId() == i2) {
                this.f359b.m(i3);
                i3--;
            }
            i3++;
        }
    }

    final void g(int i2) {
        if (this.f359b == null) {
            return;
        }
        for (int i3 = 0; i3 < this.f359b.size(); i3++) {
            if (this.f359b.k(i3).getItemId() == i2) {
                this.f359b.m(i3);
                return;
            }
        }
    }
}
