package androidx.appcompat.app;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.Window;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.c1;
import androidx.appcompat.widget.h0;
import b.g.l.b0;
import java.util.ArrayList;

/* JADX INFO: compiled from: ToolbarActionBar.java */
/* JADX INFO: loaded from: classes.dex */
class m extends androidx.appcompat.app.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final h0 f282a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final Window.Callback f283b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final h.i f284c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    boolean f285d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f286e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f287f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ArrayList<androidx.appcompat.app.a.b> f288g = new ArrayList<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Runnable f289h = new a();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Toolbar.f f290i;

    /* JADX INFO: compiled from: ToolbarActionBar.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            m.this.D();
        }
    }

    /* JADX INFO: compiled from: ToolbarActionBar.java */
    class b implements Toolbar.f {
        b() {
        }

        @Override // androidx.appcompat.widget.Toolbar.f
        public boolean onMenuItemClick(MenuItem menuItem) {
            return m.this.f283b.onMenuItemSelected(0, menuItem);
        }
    }

    /* JADX INFO: compiled from: ToolbarActionBar.java */
    private final class c implements androidx.appcompat.view.menu.m.a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private boolean f293b;

        c() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public void a(androidx.appcompat.view.menu.g gVar, boolean z) {
            if (this.f293b) {
                return;
            }
            this.f293b = true;
            m.this.f282a.h();
            m.this.f283b.onPanelClosed(108, gVar);
            this.f293b = false;
        }

        @Override // androidx.appcompat.view.menu.m.a
        public boolean b(androidx.appcompat.view.menu.g gVar) {
            m.this.f283b.onMenuOpened(108, gVar);
            return true;
        }
    }

    /* JADX INFO: compiled from: ToolbarActionBar.java */
    private final class d implements androidx.appcompat.view.menu.g.a {
        d() {
        }

        @Override // androidx.appcompat.view.menu.g.a
        public boolean a(androidx.appcompat.view.menu.g gVar, MenuItem menuItem) {
            return false;
        }

        @Override // androidx.appcompat.view.menu.g.a
        public void b(androidx.appcompat.view.menu.g gVar) {
            if (m.this.f282a.c()) {
                m.this.f283b.onPanelClosed(108, gVar);
            } else if (m.this.f283b.onPreparePanel(0, null, gVar)) {
                m.this.f283b.onMenuOpened(108, gVar);
            }
        }
    }

    /* JADX INFO: compiled from: ToolbarActionBar.java */
    private class e implements h.i {
        e() {
        }

        @Override // androidx.appcompat.app.h.i
        public boolean a(int i2) {
            if (i2 != 0) {
                return false;
            }
            m mVar = m.this;
            if (mVar.f285d) {
                return false;
            }
            mVar.f282a.f();
            m.this.f285d = true;
            return false;
        }

        @Override // androidx.appcompat.app.h.i
        public View onCreatePanelView(int i2) {
            if (i2 == 0) {
                return new View(m.this.f282a.t());
            }
            return null;
        }
    }

    m(Toolbar toolbar, CharSequence charSequence, Window.Callback callback) {
        b bVar = new b();
        this.f290i = bVar;
        b.g.k.h.f(toolbar);
        c1 c1Var = new c1(toolbar, false);
        this.f282a = c1Var;
        this.f283b = (Window.Callback) b.g.k.h.f(callback);
        c1Var.setWindowCallback(callback);
        toolbar.setOnMenuItemClickListener(bVar);
        c1Var.setWindowTitle(charSequence);
        this.f284c = new e();
    }

    private Menu C() {
        if (!this.f286e) {
            this.f282a.i(new c(), new d());
            this.f286e = true;
        }
        return this.f282a.m();
    }

    @Override // androidx.appcompat.app.a
    public void A(CharSequence charSequence) {
        this.f282a.setWindowTitle(charSequence);
    }

    void D() {
        Menu menuC = C();
        androidx.appcompat.view.menu.g gVar = menuC instanceof androidx.appcompat.view.menu.g ? (androidx.appcompat.view.menu.g) menuC : null;
        if (gVar != null) {
            gVar.h0();
        }
        try {
            menuC.clear();
            if (!this.f283b.onCreatePanelMenu(0, menuC) || !this.f283b.onPreparePanel(0, null, menuC)) {
                menuC.clear();
            }
        } finally {
            if (gVar != null) {
                gVar.g0();
            }
        }
    }

    public void E(int i2, int i3) {
        this.f282a.B((i2 & i3) | ((i3 ^ (-1)) & this.f282a.k()));
    }

    @Override // androidx.appcompat.app.a
    public boolean g() {
        return this.f282a.d();
    }

    @Override // androidx.appcompat.app.a
    public boolean h() {
        if (!this.f282a.x()) {
            return false;
        }
        this.f282a.collapseActionView();
        return true;
    }

    @Override // androidx.appcompat.app.a
    public void i(boolean z) {
        if (z == this.f287f) {
            return;
        }
        this.f287f = z;
        int size = this.f288g.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.f288g.get(i2).a(z);
        }
    }

    @Override // androidx.appcompat.app.a
    public int j() {
        return this.f282a.k();
    }

    @Override // androidx.appcompat.app.a
    public Context k() {
        return this.f282a.t();
    }

    @Override // androidx.appcompat.app.a
    public boolean l() {
        this.f282a.p().removeCallbacks(this.f289h);
        b0.i0(this.f282a.p(), this.f289h);
        return true;
    }

    @Override // androidx.appcompat.app.a
    public void m(Configuration configuration) {
        super.m(configuration);
    }

    @Override // androidx.appcompat.app.a
    void n() {
        this.f282a.p().removeCallbacks(this.f289h);
    }

    @Override // androidx.appcompat.app.a
    public boolean o(int i2, KeyEvent keyEvent) {
        Menu menuC = C();
        if (menuC == null) {
            return false;
        }
        menuC.setQwertyMode(KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1);
        return menuC.performShortcut(i2, keyEvent, 0);
    }

    @Override // androidx.appcompat.app.a
    public boolean p(KeyEvent keyEvent) {
        if (keyEvent.getAction() == 1) {
            q();
        }
        return true;
    }

    @Override // androidx.appcompat.app.a
    public boolean q() {
        return this.f282a.e();
    }

    @Override // androidx.appcompat.app.a
    public void r(boolean z) {
    }

    @Override // androidx.appcompat.app.a
    public void s(boolean z) {
        E(z ? 4 : 0, 4);
    }

    @Override // androidx.appcompat.app.a
    public void t(boolean z) {
        E(z ? 2 : 0, 2);
    }

    @Override // androidx.appcompat.app.a
    public void u(int i2) {
        this.f282a.q(i2);
    }

    @Override // androidx.appcompat.app.a
    public void v(Drawable drawable) {
        this.f282a.z(drawable);
    }

    @Override // androidx.appcompat.app.a
    public void w(Drawable drawable) {
        this.f282a.s(drawable);
    }

    @Override // androidx.appcompat.app.a
    public void x(boolean z) {
    }

    @Override // androidx.appcompat.app.a
    public void y(CharSequence charSequence) {
        this.f282a.j(charSequence);
    }

    @Override // androidx.appcompat.app.a
    public void z(CharSequence charSequence) {
        this.f282a.setTitle(charSequence);
    }
}
