package androidx.fragment.app;

import android.os.Bundle;
import androidx.savedstate.SavedStateRegistry;

/* JADX INFO: compiled from: FragmentViewLifecycleOwner.java */
/* JADX INFO: loaded from: classes.dex */
class b0 implements androidx.savedstate.c, androidx.lifecycle.x {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Fragment f1440b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final androidx.lifecycle.w f1441c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private androidx.lifecycle.l f1442d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private androidx.savedstate.b f1443e = null;

    b0(Fragment fragment, androidx.lifecycle.w wVar) {
        this.f1440b = fragment;
        this.f1441c = wVar;
    }

    @Override // androidx.lifecycle.k
    public androidx.lifecycle.g a() {
        e();
        return this.f1442d;
    }

    void b(androidx.lifecycle.g.b bVar) {
        this.f1442d.h(bVar);
    }

    @Override // androidx.savedstate.c
    public SavedStateRegistry d() {
        e();
        return this.f1443e.b();
    }

    void e() {
        if (this.f1442d == null) {
            this.f1442d = new androidx.lifecycle.l(this);
            this.f1443e = androidx.savedstate.b.a(this);
        }
    }

    boolean f() {
        return this.f1442d != null;
    }

    void g(Bundle bundle) {
        this.f1443e.c(bundle);
    }

    void h(Bundle bundle) {
        this.f1443e.d(bundle);
    }

    void i(androidx.lifecycle.g.c cVar) {
        this.f1442d.o(cVar);
    }

    @Override // androidx.lifecycle.x
    public androidx.lifecycle.w m() {
        e();
        return this.f1441c;
    }
}
