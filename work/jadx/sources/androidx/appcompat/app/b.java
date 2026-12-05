package androidx.appcompat.app;

import android.R;
import android.app.ActionBar;
import android.app.Activity;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.Log;
import android.view.View;
import androidx.appcompat.widget.Toolbar;
import androidx.drawerlayout.widget.DrawerLayout;

/* JADX INFO: compiled from: ActionBarDrawerToggle.java */
/* JADX INFO: loaded from: classes.dex */
public class b implements DrawerLayout.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final InterfaceC0010b f194a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final DrawerLayout f195b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b.a.l.a.d f196c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f197d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Drawable f198e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    boolean f199f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f200g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f201h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    View.OnClickListener f202i;
    private boolean j;

    /* JADX INFO: compiled from: ActionBarDrawerToggle.java */
    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            b bVar = b.this;
            if (bVar.f199f) {
                bVar.j();
                return;
            }
            View.OnClickListener onClickListener = bVar.f202i;
            if (onClickListener != null) {
                onClickListener.onClick(view);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.app.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ActionBarDrawerToggle.java */
    public interface InterfaceC0010b {
        void a(int i2);

        void b(Drawable drawable, int i2);

        Context c();

        boolean d();

        Drawable e();
    }

    /* JADX INFO: compiled from: ActionBarDrawerToggle.java */
    public interface c {
        InterfaceC0010b l();
    }

    /* JADX INFO: compiled from: ActionBarDrawerToggle.java */
    private static class d implements InterfaceC0010b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Activity f204a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private androidx.appcompat.app.c.a f205b;

        d(Activity activity) {
            this.f204a = activity;
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public void a(int i2) {
            if (Build.VERSION.SDK_INT < 18) {
                this.f205b = androidx.appcompat.app.c.b(this.f205b, this.f204a, i2);
                return;
            }
            ActionBar actionBar = this.f204a.getActionBar();
            if (actionBar != null) {
                actionBar.setHomeActionContentDescription(i2);
            }
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public void b(Drawable drawable, int i2) {
            ActionBar actionBar = this.f204a.getActionBar();
            if (actionBar != null) {
                if (Build.VERSION.SDK_INT >= 18) {
                    actionBar.setHomeAsUpIndicator(drawable);
                    actionBar.setHomeActionContentDescription(i2);
                } else {
                    actionBar.setDisplayShowHomeEnabled(true);
                    this.f205b = androidx.appcompat.app.c.c(this.f204a, drawable, i2);
                    actionBar.setDisplayShowHomeEnabled(false);
                }
            }
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public Context c() {
            ActionBar actionBar = this.f204a.getActionBar();
            return actionBar != null ? actionBar.getThemedContext() : this.f204a;
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public boolean d() {
            ActionBar actionBar = this.f204a.getActionBar();
            return (actionBar == null || (actionBar.getDisplayOptions() & 4) == 0) ? false : true;
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public Drawable e() {
            if (Build.VERSION.SDK_INT < 18) {
                return androidx.appcompat.app.c.a(this.f204a);
            }
            TypedArray typedArrayObtainStyledAttributes = c().obtainStyledAttributes(null, new int[]{R.attr.homeAsUpIndicator}, R.attr.actionBarStyle, 0);
            Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(0);
            typedArrayObtainStyledAttributes.recycle();
            return drawable;
        }
    }

    /* JADX INFO: compiled from: ActionBarDrawerToggle.java */
    static class e implements InterfaceC0010b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final Toolbar f206a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final Drawable f207b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final CharSequence f208c;

        e(Toolbar toolbar) {
            this.f206a = toolbar;
            this.f207b = toolbar.getNavigationIcon();
            this.f208c = toolbar.getNavigationContentDescription();
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public void a(int i2) {
            if (i2 == 0) {
                this.f206a.setNavigationContentDescription(this.f208c);
            } else {
                this.f206a.setNavigationContentDescription(i2);
            }
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public void b(Drawable drawable, int i2) {
            this.f206a.setNavigationIcon(drawable);
            a(i2);
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public Context c() {
            return this.f206a.getContext();
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public boolean d() {
            return true;
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public Drawable e() {
            return this.f207b;
        }
    }

    public b(Activity activity, DrawerLayout drawerLayout, Toolbar toolbar, int i2, int i3) {
        this(activity, toolbar, drawerLayout, null, i2, i3);
    }

    private void h(float f2) {
        if (f2 == 1.0f) {
            this.f196c.f(true);
        } else if (f2 == 0.0f) {
            this.f196c.f(false);
        }
        this.f196c.setProgress(f2);
    }

    @Override // androidx.drawerlayout.widget.DrawerLayout.e
    public void a(int i2) {
    }

    @Override // androidx.drawerlayout.widget.DrawerLayout.e
    public void b(View view) {
        h(1.0f);
        if (this.f199f) {
            f(this.f201h);
        }
    }

    @Override // androidx.drawerlayout.widget.DrawerLayout.e
    public void c(View view, float f2) {
        if (this.f197d) {
            h(Math.min(1.0f, Math.max(0.0f, f2)));
        } else {
            h(0.0f);
        }
    }

    @Override // androidx.drawerlayout.widget.DrawerLayout.e
    public void d(View view) {
        h(0.0f);
        if (this.f199f) {
            f(this.f200g);
        }
    }

    Drawable e() {
        return this.f194a.e();
    }

    void f(int i2) {
        this.f194a.a(i2);
    }

    void g(Drawable drawable, int i2) {
        if (!this.j && !this.f194a.d()) {
            Log.w("ActionBarDrawerToggle", "DrawerToggle may not show up because NavigationIcon is not visible. You may need to call actionbar.setDisplayHomeAsUpEnabled(true);");
            this.j = true;
        }
        this.f194a.b(drawable, i2);
    }

    public void i() {
        if (this.f195b.C(8388611)) {
            h(1.0f);
        } else {
            h(0.0f);
        }
        if (this.f199f) {
            g(this.f196c, this.f195b.C(8388611) ? this.f201h : this.f200g);
        }
    }

    void j() {
        int iQ = this.f195b.q(8388611);
        if (this.f195b.F(8388611) && iQ != 2) {
            this.f195b.d(8388611);
        } else if (iQ != 1) {
            this.f195b.K(8388611);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    b(Activity activity, Toolbar toolbar, DrawerLayout drawerLayout, b.a.l.a.d dVar, int i2, int i3) {
        this.f197d = true;
        this.f199f = true;
        this.j = false;
        if (toolbar != null) {
            this.f194a = new e(toolbar);
            toolbar.setNavigationOnClickListener(new a());
        } else if (activity instanceof c) {
            this.f194a = ((c) activity).l();
        } else {
            this.f194a = new d(activity);
        }
        this.f195b = drawerLayout;
        this.f200g = i2;
        this.f201h = i3;
        if (dVar == null) {
            this.f196c = new b.a.l.a.d(this.f194a.c());
        } else {
            this.f196c = dVar;
        }
        this.f198e = e();
    }
}
