package androidx.preference;

import android.os.Bundle;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: compiled from: PreferenceRecyclerViewAccessibilityDelegate.java */
/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class k extends androidx.recyclerview.widget.p {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final RecyclerView f2009f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final b.g.l.d f2010g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final b.g.l.d f2011h;

    /* JADX INFO: compiled from: PreferenceRecyclerViewAccessibilityDelegate.java */
    class a extends b.g.l.d {
        a() {
        }

        @Override // b.g.l.d
        public void g(View view, b.g.l.k0.c cVar) {
            Preference preferenceG;
            k.this.f2010g.g(view, cVar);
            int iD0 = k.this.f2009f.d0(view);
            RecyclerView.g adapter = k.this.f2009f.getAdapter();
            if ((adapter instanceof h) && (preferenceG = ((h) adapter).G(iD0)) != null) {
                preferenceG.Y(cVar);
            }
        }

        @Override // b.g.l.d
        public boolean j(View view, int i2, Bundle bundle) {
            return k.this.f2010g.j(view, i2, bundle);
        }
    }

    public k(RecyclerView recyclerView) {
        super(recyclerView);
        this.f2010g = super.n();
        this.f2011h = new a();
        this.f2009f = recyclerView;
    }

    @Override // androidx.recyclerview.widget.p
    public b.g.l.d n() {
        return this.f2011h;
    }
}
