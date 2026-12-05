package androidx.fragment.app;

import android.os.Parcelable;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: FragmentPagerAdapter.java */
/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class s extends androidx.viewpager.widget.a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final n f1609c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f1610d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private x f1611e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Fragment f1612f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f1613g;

    @Deprecated
    public s(n nVar) {
        this(nVar, 0);
    }

    private static String r(int i2, long j) {
        return "android:switcher:" + i2 + ":" + j;
    }

    @Override // androidx.viewpager.widget.a
    public void a(ViewGroup viewGroup, int i2, Object obj) {
        Fragment fragment = (Fragment) obj;
        if (this.f1611e == null) {
            this.f1611e = this.f1609c.l();
        }
        this.f1611e.m(fragment);
        if (fragment.equals(this.f1612f)) {
            this.f1612f = null;
        }
    }

    @Override // androidx.viewpager.widget.a
    public void b(ViewGroup viewGroup) {
        x xVar = this.f1611e;
        if (xVar != null) {
            if (!this.f1613g) {
                try {
                    this.f1613g = true;
                    xVar.l();
                    this.f1613g = false;
                } catch (Throwable th) {
                    this.f1613g = false;
                    throw th;
                }
            }
            this.f1611e = null;
        }
    }

    @Override // androidx.viewpager.widget.a
    public Object g(ViewGroup viewGroup, int i2) {
        if (this.f1611e == null) {
            this.f1611e = this.f1609c.l();
        }
        long jQ = q(i2);
        Fragment fragmentH0 = this.f1609c.h0(r(viewGroup.getId(), jQ));
        if (fragmentH0 != null) {
            this.f1611e.h(fragmentH0);
        } else {
            fragmentH0 = p(i2);
            this.f1611e.b(viewGroup.getId(), fragmentH0, r(viewGroup.getId(), jQ));
        }
        if (fragmentH0 != this.f1612f) {
            fragmentH0.G1(false);
            if (this.f1610d == 1) {
                this.f1611e.t(fragmentH0, androidx.lifecycle.g.c.STARTED);
            } else {
                fragmentH0.N1(false);
            }
        }
        return fragmentH0;
    }

    @Override // androidx.viewpager.widget.a
    public boolean h(View view, Object obj) {
        return ((Fragment) obj).a0() == view;
    }

    @Override // androidx.viewpager.widget.a
    public void j(Parcelable parcelable, ClassLoader classLoader) {
    }

    @Override // androidx.viewpager.widget.a
    public Parcelable k() {
        return null;
    }

    @Override // androidx.viewpager.widget.a
    public void l(ViewGroup viewGroup, int i2, Object obj) {
        Fragment fragment = (Fragment) obj;
        Fragment fragment2 = this.f1612f;
        if (fragment != fragment2) {
            if (fragment2 != null) {
                fragment2.G1(false);
                if (this.f1610d == 1) {
                    if (this.f1611e == null) {
                        this.f1611e = this.f1609c.l();
                    }
                    this.f1611e.t(this.f1612f, androidx.lifecycle.g.c.STARTED);
                } else {
                    this.f1612f.N1(false);
                }
            }
            fragment.G1(true);
            if (this.f1610d == 1) {
                if (this.f1611e == null) {
                    this.f1611e = this.f1609c.l();
                }
                this.f1611e.t(fragment, androidx.lifecycle.g.c.RESUMED);
            } else {
                fragment.N1(true);
            }
            this.f1612f = fragment;
        }
    }

    @Override // androidx.viewpager.widget.a
    public void n(ViewGroup viewGroup) {
        if (viewGroup.getId() != -1) {
            return;
        }
        throw new IllegalStateException("ViewPager with adapter " + this + " requires a view id");
    }

    public abstract Fragment p(int i2);

    public long q(int i2) {
        return i2;
    }

    public s(n nVar, int i2) {
        this.f1611e = null;
        this.f1612f = null;
        this.f1609c = nVar;
        this.f1610d = i2;
    }
}
