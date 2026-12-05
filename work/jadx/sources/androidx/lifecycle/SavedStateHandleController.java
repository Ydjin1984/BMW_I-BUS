package androidx.lifecycle;

import androidx.savedstate.SavedStateRegistry;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
final class SavedStateHandleController implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f1729a;

    static final class a implements SavedStateRegistry.a {
        a() {
        }

        @Override // androidx.savedstate.SavedStateRegistry.a
        public void a(androidx.savedstate.c cVar) {
            if (!(cVar instanceof x)) {
                throw new IllegalStateException("Internal error: OnRecreation should be registered only on componentsthat implement ViewModelStoreOwner");
            }
            w wVarM = ((x) cVar).m();
            SavedStateRegistry savedStateRegistryD = cVar.d();
            Iterator<String> it = wVarM.c().iterator();
            while (it.hasNext()) {
                SavedStateHandleController.h(wVarM.b(it.next()), savedStateRegistryD, cVar.a());
            }
            if (wVarM.c().isEmpty()) {
                return;
            }
            savedStateRegistryD.e(a.class);
        }
    }

    static void h(u uVar, SavedStateRegistry savedStateRegistry, g gVar) {
        SavedStateHandleController savedStateHandleController = (SavedStateHandleController) uVar.c("androidx.lifecycle.savedstate.vm.tag");
        if (savedStateHandleController == null || savedStateHandleController.j()) {
            return;
        }
        savedStateHandleController.i(savedStateRegistry, gVar);
        k(savedStateRegistry, gVar);
    }

    private static void k(final SavedStateRegistry savedStateRegistry, final g gVar) {
        g.c cVarB = gVar.b();
        if (cVarB == g.c.INITIALIZED || cVarB.a(g.c.STARTED)) {
            savedStateRegistry.e(a.class);
        } else {
            gVar.a(new i() { // from class: androidx.lifecycle.SavedStateHandleController.1
                @Override // androidx.lifecycle.i
                public void d(k kVar, g.b bVar) {
                    if (bVar == g.b.ON_START) {
                        gVar.c(this);
                        savedStateRegistry.e(a.class);
                    }
                }
            });
        }
    }

    @Override // androidx.lifecycle.i
    public void d(k kVar, g.b bVar) {
        if (bVar == g.b.ON_DESTROY) {
            this.f1729a = false;
            kVar.a().c(this);
        }
    }

    void i(SavedStateRegistry savedStateRegistry, g gVar) {
        if (this.f1729a) {
            throw new IllegalStateException("Already attached to lifecycleOwner");
        }
        this.f1729a = true;
        gVar.a(this);
        throw null;
    }

    boolean j() {
        return this.f1729a;
    }
}
