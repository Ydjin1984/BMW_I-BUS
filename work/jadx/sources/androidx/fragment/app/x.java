package androidx.fragment.app;

import android.view.View;
import android.view.ViewGroup;
import java.lang.reflect.Modifier;
import java.util.ArrayList;

/* JADX INFO: compiled from: FragmentTransaction.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final j f1633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final ClassLoader f1634b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f1636d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    int f1637e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f1638f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f1639g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f1640h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    boolean f1641i;
    String k;
    int l;
    CharSequence m;
    int n;
    CharSequence o;
    ArrayList<String> p;
    ArrayList<String> q;
    ArrayList<Runnable> s;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    ArrayList<a> f1635c = new ArrayList<>();
    boolean j = true;
    boolean r = false;

    /* JADX INFO: compiled from: FragmentTransaction.java */
    static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f1642a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        Fragment f1643b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f1644c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f1645d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f1646e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f1647f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        androidx.lifecycle.g.c f1648g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        androidx.lifecycle.g.c f1649h;

        a() {
        }

        a(int i2, Fragment fragment) {
            this.f1642a = i2;
            this.f1643b = fragment;
            androidx.lifecycle.g.c cVar = androidx.lifecycle.g.c.RESUMED;
            this.f1648g = cVar;
            this.f1649h = cVar;
        }

        a(int i2, Fragment fragment, androidx.lifecycle.g.c cVar) {
            this.f1642a = i2;
            this.f1643b = fragment;
            this.f1648g = fragment.T;
            this.f1649h = cVar;
        }
    }

    x(j jVar, ClassLoader classLoader) {
        this.f1633a = jVar;
        this.f1634b = classLoader;
    }

    public x b(int i2, Fragment fragment, String str) {
        o(i2, fragment, str, 1);
        return this;
    }

    x c(ViewGroup viewGroup, Fragment fragment, String str) {
        fragment.I = viewGroup;
        return b(viewGroup.getId(), fragment, str);
    }

    public x d(Fragment fragment, String str) {
        o(0, fragment, str, 1);
        return this;
    }

    void e(a aVar) {
        this.f1635c.add(aVar);
        aVar.f1644c = this.f1636d;
        aVar.f1645d = this.f1637e;
        aVar.f1646e = this.f1638f;
        aVar.f1647f = this.f1639g;
    }

    public x f(View view, String str) {
        if (y.C()) {
            String strM = b.g.l.b0.M(view);
            if (strM == null) {
                throw new IllegalArgumentException("Unique transitionNames are required for all sharedElements");
            }
            if (this.p == null) {
                this.p = new ArrayList<>();
                this.q = new ArrayList<>();
            } else {
                if (this.q.contains(str)) {
                    throw new IllegalArgumentException("A shared element with the target name '" + str + "' has already been added to the transaction.");
                }
                if (this.p.contains(strM)) {
                    throw new IllegalArgumentException("A shared element with the source name '" + strM + "' has already been added to the transaction.");
                }
            }
            this.p.add(strM);
            this.q.add(str);
        }
        return this;
    }

    public x g(String str) {
        if (!this.j) {
            throw new IllegalStateException("This FragmentTransaction is not allowed to be added to the back stack.");
        }
        this.f1641i = true;
        this.k = str;
        return this;
    }

    public x h(Fragment fragment) {
        e(new a(7, fragment));
        return this;
    }

    public abstract int i();

    public abstract int j();

    public abstract void k();

    public abstract void l();

    public x m(Fragment fragment) {
        e(new a(6, fragment));
        return this;
    }

    public x n() {
        if (this.f1641i) {
            throw new IllegalStateException("This transaction is already being added to the back stack");
        }
        this.j = false;
        return this;
    }

    void o(int i2, Fragment fragment, String str, int i3) {
        Class<?> cls = fragment.getClass();
        int modifiers = cls.getModifiers();
        if (cls.isAnonymousClass() || !Modifier.isPublic(modifiers) || (cls.isMemberClass() && !Modifier.isStatic(modifiers))) {
            throw new IllegalStateException("Fragment " + cls.getCanonicalName() + " must be a public static class to be  properly recreated from instance state.");
        }
        if (str != null) {
            String str2 = fragment.A;
            if (str2 != null && !str.equals(str2)) {
                throw new IllegalStateException("Can't change tag of fragment " + fragment + ": was " + fragment.A + " now " + str);
            }
            fragment.A = str;
        }
        if (i2 != 0) {
            if (i2 == -1) {
                throw new IllegalArgumentException("Can't add fragment " + fragment + " with tag " + str + " to container view with no id");
            }
            int i4 = fragment.y;
            if (i4 != 0 && i4 != i2) {
                throw new IllegalStateException("Can't change container ID of fragment " + fragment + ": was " + fragment.y + " now " + i2);
            }
            fragment.y = i2;
            fragment.z = i2;
        }
        e(new a(i3, fragment));
    }

    public x p(Fragment fragment) {
        e(new a(3, fragment));
        return this;
    }

    public x q(int i2, Fragment fragment) {
        return r(i2, fragment, null);
    }

    public x r(int i2, Fragment fragment, String str) {
        if (i2 == 0) {
            throw new IllegalArgumentException("Must use non-zero containerViewId");
        }
        o(i2, fragment, str, 2);
        return this;
    }

    public x s(int i2, int i3, int i4, int i5) {
        this.f1636d = i2;
        this.f1637e = i3;
        this.f1638f = i4;
        this.f1639g = i5;
        return this;
    }

    public x t(Fragment fragment, androidx.lifecycle.g.c cVar) {
        e(new a(10, fragment, cVar));
        return this;
    }

    public x u(Fragment fragment) {
        e(new a(8, fragment));
        return this;
    }

    public x v(boolean z) {
        this.r = z;
        return this;
    }
}
