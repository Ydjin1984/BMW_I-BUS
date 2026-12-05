package androidx.appcompat.widget;

import android.content.Context;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.widget.PopupWindow;

/* JADX INFO: compiled from: PopupMenu.java */
/* JADX INFO: loaded from: classes.dex */
public class q0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f774a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final androidx.appcompat.view.menu.g f775b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final View f776c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final androidx.appcompat.view.menu.l f777d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    d f778e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    c f779f;

    /* JADX INFO: compiled from: PopupMenu.java */
    class a implements androidx.appcompat.view.menu.g.a {
        a() {
        }

        @Override // androidx.appcompat.view.menu.g.a
        public boolean a(androidx.appcompat.view.menu.g gVar, MenuItem menuItem) {
            d dVar = q0.this.f778e;
            if (dVar != null) {
                return dVar.onMenuItemClick(menuItem);
            }
            return false;
        }

        @Override // androidx.appcompat.view.menu.g.a
        public void b(androidx.appcompat.view.menu.g gVar) {
        }
    }

    /* JADX INFO: compiled from: PopupMenu.java */
    class b implements PopupWindow.OnDismissListener {
        b() {
        }

        @Override // android.widget.PopupWindow.OnDismissListener
        public void onDismiss() {
            q0 q0Var = q0.this;
            c cVar = q0Var.f779f;
            if (cVar != null) {
                cVar.a(q0Var);
            }
        }
    }

    /* JADX INFO: compiled from: PopupMenu.java */
    public interface c {
        void a(q0 q0Var);
    }

    /* JADX INFO: compiled from: PopupMenu.java */
    public interface d {
        boolean onMenuItemClick(MenuItem menuItem);
    }

    public q0(Context context, View view) {
        this(context, view, 0);
    }

    public Menu a() {
        return this.f775b;
    }

    public MenuInflater b() {
        return new b.a.o.g(this.f774a);
    }

    public void c(d dVar) {
        this.f778e = dVar;
    }

    public void d() {
        this.f777d.k();
    }

    public q0(Context context, View view, int i2) {
        this(context, view, i2, b.a.a.J, 0);
    }

    public q0(Context context, View view, int i2, int i3, int i4) {
        this.f774a = context;
        this.f776c = view;
        androidx.appcompat.view.menu.g gVar = new androidx.appcompat.view.menu.g(context);
        this.f775b = gVar;
        gVar.V(new a());
        androidx.appcompat.view.menu.l lVar = new androidx.appcompat.view.menu.l(context, gVar, view, false, i3, i4);
        this.f777d = lVar;
        lVar.h(i2);
        lVar.i(new b());
    }
}
