package androidx.navigation;

import android.content.Context;
import android.os.Bundle;
import androidx.lifecycle.w;
import androidx.lifecycle.x;
import androidx.savedstate.SavedStateRegistry;
import java.util.UUID;

/* JADX INFO: compiled from: NavBackStackEntry.java */
/* JADX INFO: loaded from: classes.dex */
public final class e implements androidx.lifecycle.k, x, androidx.savedstate.c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f1816b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final j f1817c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Bundle f1818d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final androidx.lifecycle.l f1819e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final androidx.savedstate.b f1820f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final UUID f1821g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private androidx.lifecycle.g.c f1822h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private androidx.lifecycle.g.c f1823i;
    private g j;

    /* JADX INFO: compiled from: NavBackStackEntry.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f1824a;

        static {
            int[] iArr = new int[androidx.lifecycle.g.b.values().length];
            f1824a = iArr;
            try {
                iArr[androidx.lifecycle.g.b.ON_CREATE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f1824a[androidx.lifecycle.g.b.ON_STOP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f1824a[androidx.lifecycle.g.b.ON_START.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f1824a[androidx.lifecycle.g.b.ON_PAUSE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f1824a[androidx.lifecycle.g.b.ON_RESUME.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f1824a[androidx.lifecycle.g.b.ON_DESTROY.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f1824a[androidx.lifecycle.g.b.ON_ANY.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    e(Context context, j jVar, Bundle bundle, androidx.lifecycle.k kVar, g gVar) {
        this(context, jVar, bundle, kVar, gVar, UUID.randomUUID(), null);
    }

    private static androidx.lifecycle.g.c g(androidx.lifecycle.g.b bVar) {
        switch (a.f1824a[bVar.ordinal()]) {
            case 1:
            case 2:
                return androidx.lifecycle.g.c.CREATED;
            case 3:
            case 4:
                return androidx.lifecycle.g.c.STARTED;
            case 5:
                return androidx.lifecycle.g.c.RESUMED;
            case 6:
                return androidx.lifecycle.g.c.DESTROYED;
            default:
                throw new IllegalArgumentException("Unexpected event value " + bVar);
        }
    }

    @Override // androidx.lifecycle.k
    public androidx.lifecycle.g a() {
        return this.f1819e;
    }

    public Bundle b() {
        return this.f1818d;
    }

    @Override // androidx.savedstate.c
    public SavedStateRegistry d() {
        return this.f1820f.b();
    }

    public j e() {
        return this.f1817c;
    }

    androidx.lifecycle.g.c f() {
        return this.f1823i;
    }

    void h(androidx.lifecycle.g.b bVar) {
        this.f1822h = g(bVar);
        l();
    }

    void i(Bundle bundle) {
        this.f1818d = bundle;
    }

    void j(Bundle bundle) {
        this.f1820f.d(bundle);
    }

    void k(androidx.lifecycle.g.c cVar) {
        this.f1823i = cVar;
        l();
    }

    void l() {
        if (this.f1822h.ordinal() < this.f1823i.ordinal()) {
            this.f1819e.o(this.f1822h);
        } else {
            this.f1819e.o(this.f1823i);
        }
    }

    @Override // androidx.lifecycle.x
    public w m() {
        g gVar = this.j;
        if (gVar != null) {
            return gVar.g(this.f1821g);
        }
        throw new IllegalStateException("You must call setViewModelStore() on your NavHostController before accessing the ViewModelStore of a navigation graph.");
    }

    e(Context context, j jVar, Bundle bundle, androidx.lifecycle.k kVar, g gVar, UUID uuid, Bundle bundle2) {
        this.f1819e = new androidx.lifecycle.l(this);
        androidx.savedstate.b bVarA = androidx.savedstate.b.a(this);
        this.f1820f = bVarA;
        this.f1822h = androidx.lifecycle.g.c.CREATED;
        this.f1823i = androidx.lifecycle.g.c.RESUMED;
        this.f1816b = context;
        this.f1821g = uuid;
        this.f1817c = jVar;
        this.f1818d = bundle;
        this.j = gVar;
        bVarA.c(bundle2);
        if (kVar != null) {
            this.f1822h = kVar.a().b();
        }
    }
}
