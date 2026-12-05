package androidx.savedstate;

import android.os.Bundle;
import androidx.lifecycle.g;

/* JADX INFO: compiled from: SavedStateRegistryController.java */
/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final c f2373a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final SavedStateRegistry f2374b = new SavedStateRegistry();

    private b(c cVar) {
        this.f2373a = cVar;
    }

    public static b a(c cVar) {
        return new b(cVar);
    }

    public SavedStateRegistry b() {
        return this.f2374b;
    }

    public void c(Bundle bundle) {
        g gVarA = this.f2373a.a();
        if (gVarA.b() != g.c.INITIALIZED) {
            throw new IllegalStateException("Restarter must be created only during owner's initialization stage");
        }
        gVarA.a(new Recreator(this.f2373a));
        this.f2374b.b(gVarA, bundle);
    }

    public void d(Bundle bundle) {
        this.f2374b.c(bundle);
    }
}
