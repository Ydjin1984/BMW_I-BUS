package b.a.o;

import android.content.Context;
import android.view.ActionMode;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.view.menu.j;
import androidx.appcompat.view.menu.o;
import java.util.ArrayList;

/* JADX INFO: compiled from: SupportActionModeWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends ActionMode {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final Context f2569a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final b f2570b;

    /* JADX INFO: compiled from: SupportActionModeWrapper.java */
    public static class a implements b.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final ActionMode.Callback f2571a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final Context f2572b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final ArrayList<f> f2573c = new ArrayList<>();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final b.d.g<Menu, Menu> f2574d = new b.d.g<>();

        public a(Context context, ActionMode.Callback callback) {
            this.f2572b = context;
            this.f2571a = callback;
        }

        private Menu f(Menu menu) {
            Menu menu2 = this.f2574d.get(menu);
            if (menu2 != null) {
                return menu2;
            }
            o oVar = new o(this.f2572b, (b.g.f.a.a) menu);
            this.f2574d.put(menu, oVar);
            return oVar;
        }

        @Override // b.a.o.b.a
        public boolean a(b bVar, Menu menu) {
            return this.f2571a.onPrepareActionMode(e(bVar), f(menu));
        }

        @Override // b.a.o.b.a
        public boolean b(b bVar, MenuItem menuItem) {
            return this.f2571a.onActionItemClicked(e(bVar), new j(this.f2572b, (b.g.f.a.b) menuItem));
        }

        @Override // b.a.o.b.a
        public boolean c(b bVar, Menu menu) {
            return this.f2571a.onCreateActionMode(e(bVar), f(menu));
        }

        @Override // b.a.o.b.a
        public void d(b bVar) {
            this.f2571a.onDestroyActionMode(e(bVar));
        }

        public ActionMode e(b bVar) {
            int size = this.f2573c.size();
            for (int i2 = 0; i2 < size; i2++) {
                f fVar = this.f2573c.get(i2);
                if (fVar != null && fVar.f2570b == bVar) {
                    return fVar;
                }
            }
            f fVar2 = new f(this.f2572b, bVar);
            this.f2573c.add(fVar2);
            return fVar2;
        }
    }

    public f(Context context, b bVar) {
        this.f2569a = context;
        this.f2570b = bVar;
    }

    @Override // android.view.ActionMode
    public void finish() {
        this.f2570b.c();
    }

    @Override // android.view.ActionMode
    public View getCustomView() {
        return this.f2570b.d();
    }

    @Override // android.view.ActionMode
    public Menu getMenu() {
        return new o(this.f2569a, (b.g.f.a.a) this.f2570b.e());
    }

    @Override // android.view.ActionMode
    public MenuInflater getMenuInflater() {
        return this.f2570b.f();
    }

    @Override // android.view.ActionMode
    public CharSequence getSubtitle() {
        return this.f2570b.g();
    }

    @Override // android.view.ActionMode
    public Object getTag() {
        return this.f2570b.h();
    }

    @Override // android.view.ActionMode
    public CharSequence getTitle() {
        return this.f2570b.i();
    }

    @Override // android.view.ActionMode
    public boolean getTitleOptionalHint() {
        return this.f2570b.j();
    }

    @Override // android.view.ActionMode
    public void invalidate() {
        this.f2570b.k();
    }

    @Override // android.view.ActionMode
    public boolean isTitleOptional() {
        return this.f2570b.l();
    }

    @Override // android.view.ActionMode
    public void setCustomView(View view) {
        this.f2570b.m(view);
    }

    @Override // android.view.ActionMode
    public void setSubtitle(CharSequence charSequence) {
        this.f2570b.o(charSequence);
    }

    @Override // android.view.ActionMode
    public void setTag(Object obj) {
        this.f2570b.p(obj);
    }

    @Override // android.view.ActionMode
    public void setTitle(CharSequence charSequence) {
        this.f2570b.r(charSequence);
    }

    @Override // android.view.ActionMode
    public void setTitleOptionalHint(boolean z) {
        this.f2570b.s(z);
    }

    @Override // android.view.ActionMode
    public void setSubtitle(int i2) {
        this.f2570b.n(i2);
    }

    @Override // android.view.ActionMode
    public void setTitle(int i2) {
        this.f2570b.q(i2);
    }
}
