package androidx.recyclerview.widget;

import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import b.g.l.b0;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: compiled from: RecyclerViewAccessibilityDelegate.java */
/* JADX INFO: loaded from: classes.dex */
public class p extends b.g.l.d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final RecyclerView f2341d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final a f2342e;

    /* JADX INFO: compiled from: RecyclerViewAccessibilityDelegate.java */
    public static class a extends b.g.l.d {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final p f2343d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private Map<View, b.g.l.d> f2344e = new WeakHashMap();

        public a(p pVar) {
            this.f2343d = pVar;
        }

        @Override // b.g.l.d
        public boolean a(View view, AccessibilityEvent accessibilityEvent) {
            b.g.l.d dVar = this.f2344e.get(view);
            return dVar != null ? dVar.a(view, accessibilityEvent) : super.a(view, accessibilityEvent);
        }

        @Override // b.g.l.d
        public b.g.l.k0.d b(View view) {
            b.g.l.d dVar = this.f2344e.get(view);
            return dVar != null ? dVar.b(view) : super.b(view);
        }

        @Override // b.g.l.d
        public void f(View view, AccessibilityEvent accessibilityEvent) {
            b.g.l.d dVar = this.f2344e.get(view);
            if (dVar != null) {
                dVar.f(view, accessibilityEvent);
            } else {
                super.f(view, accessibilityEvent);
            }
        }

        @Override // b.g.l.d
        public void g(View view, b.g.l.k0.c cVar) {
            if (this.f2343d.o() || this.f2343d.f2341d.getLayoutManager() == null) {
                super.g(view, cVar);
                return;
            }
            this.f2343d.f2341d.getLayoutManager().O0(view, cVar);
            b.g.l.d dVar = this.f2344e.get(view);
            if (dVar != null) {
                dVar.g(view, cVar);
            } else {
                super.g(view, cVar);
            }
        }

        @Override // b.g.l.d
        public void h(View view, AccessibilityEvent accessibilityEvent) {
            b.g.l.d dVar = this.f2344e.get(view);
            if (dVar != null) {
                dVar.h(view, accessibilityEvent);
            } else {
                super.h(view, accessibilityEvent);
            }
        }

        @Override // b.g.l.d
        public boolean i(ViewGroup viewGroup, View view, AccessibilityEvent accessibilityEvent) {
            b.g.l.d dVar = this.f2344e.get(viewGroup);
            return dVar != null ? dVar.i(viewGroup, view, accessibilityEvent) : super.i(viewGroup, view, accessibilityEvent);
        }

        @Override // b.g.l.d
        public boolean j(View view, int i2, Bundle bundle) {
            if (this.f2343d.o() || this.f2343d.f2341d.getLayoutManager() == null) {
                return super.j(view, i2, bundle);
            }
            b.g.l.d dVar = this.f2344e.get(view);
            if (dVar != null) {
                if (dVar.j(view, i2, bundle)) {
                    return true;
                }
            } else if (super.j(view, i2, bundle)) {
                return true;
            }
            return this.f2343d.f2341d.getLayoutManager().i1(view, i2, bundle);
        }

        @Override // b.g.l.d
        public void l(View view, int i2) {
            b.g.l.d dVar = this.f2344e.get(view);
            if (dVar != null) {
                dVar.l(view, i2);
            } else {
                super.l(view, i2);
            }
        }

        @Override // b.g.l.d
        public void m(View view, AccessibilityEvent accessibilityEvent) {
            b.g.l.d dVar = this.f2344e.get(view);
            if (dVar != null) {
                dVar.m(view, accessibilityEvent);
            } else {
                super.m(view, accessibilityEvent);
            }
        }

        b.g.l.d n(View view) {
            return this.f2344e.remove(view);
        }

        void o(View view) {
            b.g.l.d dVarM = b0.m(view);
            if (dVarM == null || dVarM == this) {
                return;
            }
            this.f2344e.put(view, dVarM);
        }
    }

    public p(RecyclerView recyclerView) {
        this.f2341d = recyclerView;
        b.g.l.d dVarN = n();
        if (dVarN == null || !(dVarN instanceof a)) {
            this.f2342e = new a(this);
        } else {
            this.f2342e = (a) dVarN;
        }
    }

    @Override // b.g.l.d
    public void f(View view, AccessibilityEvent accessibilityEvent) {
        super.f(view, accessibilityEvent);
        if (!(view instanceof RecyclerView) || o()) {
            return;
        }
        RecyclerView recyclerView = (RecyclerView) view;
        if (recyclerView.getLayoutManager() != null) {
            recyclerView.getLayoutManager().K0(accessibilityEvent);
        }
    }

    @Override // b.g.l.d
    public void g(View view, b.g.l.k0.c cVar) {
        super.g(view, cVar);
        if (o() || this.f2341d.getLayoutManager() == null) {
            return;
        }
        this.f2341d.getLayoutManager().M0(cVar);
    }

    @Override // b.g.l.d
    public boolean j(View view, int i2, Bundle bundle) {
        if (super.j(view, i2, bundle)) {
            return true;
        }
        if (o() || this.f2341d.getLayoutManager() == null) {
            return false;
        }
        return this.f2341d.getLayoutManager().g1(i2, bundle);
    }

    public b.g.l.d n() {
        return this.f2342e;
    }

    boolean o() {
        return this.f2341d.n0();
    }
}
