package com.google.android.material.datepicker;

import android.content.Context;
import android.graphics.Canvas;
import android.os.Build;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import b.g.l.b0;
import com.google.android.material.button.MaterialButton;
import java.util.Calendar;
import java.util.Iterator;

/* JADX INFO: compiled from: MaterialCalendar.java */
/* JADX INFO: loaded from: classes.dex */
public final class h<S> extends p<S> {
    static final Object d0 = "MONTHS_VIEW_GROUP_TAG";
    static final Object e0 = "NAVIGATION_PREV_TAG";
    static final Object f0 = "NAVIGATION_NEXT_TAG";
    static final Object g0 = "SELECTOR_TOGGLE_TAG";
    private int h0;
    private com.google.android.material.datepicker.d<S> i0;
    private com.google.android.material.datepicker.a j0;
    private com.google.android.material.datepicker.l k0;
    private k l0;
    private com.google.android.material.datepicker.c m0;
    private RecyclerView n0;
    private RecyclerView o0;
    private View p0;
    private View q0;

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f6664b;

        a(int i2) {
            this.f6664b = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            h.this.o0.r1(this.f6664b);
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class b extends b.g.l.d {
        b() {
        }

        @Override // b.g.l.d
        public void g(View view, b.g.l.k0.c cVar) {
            super.g(view, cVar);
            cVar.d0(null);
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class c extends q {
        final /* synthetic */ int I;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        c(Context context, int i2, boolean z, int i3) {
            super(context, i2, z);
            this.I = i3;
        }

        @Override // androidx.recyclerview.widget.LinearLayoutManager
        protected void M1(RecyclerView.a0 a0Var, int[] iArr) {
            if (this.I == 0) {
                iArr[0] = h.this.o0.getWidth();
                iArr[1] = h.this.o0.getWidth();
            } else {
                iArr[0] = h.this.o0.getHeight();
                iArr[1] = h.this.o0.getHeight();
            }
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class d implements l {
        d() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.google.android.material.datepicker.h.l
        public void a(long j) {
            if (h.this.j0.o().e(j)) {
                h.this.i0.g(j);
                Iterator<o<S>> it = h.this.c0.iterator();
                while (it.hasNext()) {
                    it.next().a(h.this.i0.a());
                }
                h.this.o0.getAdapter().l();
                if (h.this.n0 != null) {
                    h.this.n0.getAdapter().l();
                }
            }
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class e extends RecyclerView.n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Calendar f6668a = s.k();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Calendar f6669b = s.k();

        e() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.n
        public void g(Canvas canvas, RecyclerView recyclerView, RecyclerView.a0 a0Var) {
            if ((recyclerView.getAdapter() instanceof t) && (recyclerView.getLayoutManager() instanceof GridLayoutManager)) {
                t tVar = (t) recyclerView.getAdapter();
                GridLayoutManager gridLayoutManager = (GridLayoutManager) recyclerView.getLayoutManager();
                for (b.g.k.d<Long, Long> dVar : h.this.i0.d()) {
                    Long l = dVar.f3135a;
                    if (l != null && dVar.f3136b != null) {
                        this.f6668a.setTimeInMillis(l.longValue());
                        this.f6669b.setTimeInMillis(dVar.f3136b.longValue());
                        int iF = tVar.F(this.f6668a.get(1));
                        int iF2 = tVar.F(this.f6669b.get(1));
                        View viewC = gridLayoutManager.C(iF);
                        View viewC2 = gridLayoutManager.C(iF2);
                        int iX2 = iF / gridLayoutManager.X2();
                        int iX3 = iF2 / gridLayoutManager.X2();
                        int i2 = iX2;
                        while (i2 <= iX3) {
                            View viewC3 = gridLayoutManager.C(gridLayoutManager.X2() * i2);
                            if (viewC3 != null) {
                                canvas.drawRect(i2 == iX2 ? viewC.getLeft() + (viewC.getWidth() / 2) : 0, viewC3.getTop() + h.this.m0.f6654d.c(), i2 == iX3 ? viewC2.getLeft() + (viewC2.getWidth() / 2) : recyclerView.getWidth(), viewC3.getBottom() - h.this.m0.f6654d.b(), h.this.m0.f6658h);
                            }
                            i2++;
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class f extends b.g.l.d {
        f() {
        }

        @Override // b.g.l.d
        public void g(View view, b.g.l.k0.c cVar) {
            super.g(view, cVar);
            cVar.l0(h.this.q0.getVisibility() == 0 ? h.this.X(c.b.a.b.j.s) : h.this.X(c.b.a.b.j.q));
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class g extends RecyclerView.t {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ n f6672a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ MaterialButton f6673b;

        g(n nVar, MaterialButton materialButton) {
            this.f6672a = nVar;
            this.f6673b = materialButton;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.t
        public void a(RecyclerView recyclerView, int i2) {
            if (i2 == 0) {
                CharSequence text = this.f6673b.getText();
                if (Build.VERSION.SDK_INT >= 16) {
                    recyclerView.announceForAccessibility(text);
                } else {
                    recyclerView.sendAccessibilityEvent(2048);
                }
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.t
        public void b(RecyclerView recyclerView, int i2, int i3) {
            int iZ1 = i2 < 0 ? h.this.j2().Z1() : h.this.j2().c2();
            h.this.k0 = this.f6672a.E(iZ1);
            this.f6673b.setText(this.f6672a.F(iZ1));
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.h$h, reason: collision with other inner class name */
    /* JADX INFO: compiled from: MaterialCalendar.java */
    class ViewOnClickListenerC0174h implements View.OnClickListener {
        ViewOnClickListenerC0174h() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            h.this.o2();
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class i implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ n f6676b;

        i(n nVar) {
            this.f6676b = nVar;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int iZ1 = h.this.j2().Z1() + 1;
            if (iZ1 < h.this.o0.getAdapter().g()) {
                h.this.m2(this.f6676b.E(iZ1));
            }
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    class j implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ n f6678b;

        j(n nVar) {
            this.f6678b = nVar;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int iC2 = h.this.j2().c2() - 1;
            if (iC2 >= 0) {
                h.this.m2(this.f6678b.E(iC2));
            }
        }
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    enum k {
        DAY,
        YEAR
    }

    /* JADX INFO: compiled from: MaterialCalendar.java */
    interface l {
        void a(long j);
    }

    private void c2(View view, n nVar) {
        MaterialButton materialButton = (MaterialButton) view.findViewById(c.b.a.b.f.p);
        materialButton.setTag(g0);
        b0.q0(materialButton, new f());
        MaterialButton materialButton2 = (MaterialButton) view.findViewById(c.b.a.b.f.r);
        materialButton2.setTag(e0);
        MaterialButton materialButton3 = (MaterialButton) view.findViewById(c.b.a.b.f.q);
        materialButton3.setTag(f0);
        this.p0 = view.findViewById(c.b.a.b.f.z);
        this.q0 = view.findViewById(c.b.a.b.f.u);
        n2(k.DAY);
        materialButton.setText(this.k0.q(view.getContext()));
        this.o0.k(new g(nVar, materialButton));
        materialButton.setOnClickListener(new ViewOnClickListenerC0174h());
        materialButton3.setOnClickListener(new i(nVar));
        materialButton2.setOnClickListener(new j(nVar));
    }

    private RecyclerView.n d2() {
        return new e();
    }

    static int i2(Context context) {
        return context.getResources().getDimensionPixelSize(c.b.a.b.d.J);
    }

    public static <T> h<T> k2(com.google.android.material.datepicker.d<T> dVar, int i2, com.google.android.material.datepicker.a aVar) {
        h<T> hVar = new h<>();
        Bundle bundle = new Bundle();
        bundle.putInt("THEME_RES_ID_KEY", i2);
        bundle.putParcelable("GRID_SELECTOR_KEY", dVar);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", aVar);
        bundle.putParcelable("CURRENT_MONTH_KEY", aVar.r());
        hVar.D1(bundle);
        return hVar;
    }

    private void l2(int i2) {
        this.o0.post(new a(i2));
    }

    @Override // androidx.fragment.app.Fragment
    public void R0(Bundle bundle) {
        super.R0(bundle);
        bundle.putInt("THEME_RES_ID_KEY", this.h0);
        bundle.putParcelable("GRID_SELECTOR_KEY", this.i0);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", this.j0);
        bundle.putParcelable("CURRENT_MONTH_KEY", this.k0);
    }

    @Override // com.google.android.material.datepicker.p
    public boolean T1(o<S> oVar) {
        return super.T1(oVar);
    }

    com.google.android.material.datepicker.a e2() {
        return this.j0;
    }

    com.google.android.material.datepicker.c f2() {
        return this.m0;
    }

    com.google.android.material.datepicker.l g2() {
        return this.k0;
    }

    public com.google.android.material.datepicker.d<S> h2() {
        return this.i0;
    }

    LinearLayoutManager j2() {
        return (LinearLayoutManager) this.o0.getLayoutManager();
    }

    void m2(com.google.android.material.datepicker.l lVar) {
        n nVar = (n) this.o0.getAdapter();
        int iG = nVar.G(lVar);
        int iG2 = iG - nVar.G(this.k0);
        boolean z = Math.abs(iG2) > 3;
        boolean z2 = iG2 > 0;
        this.k0 = lVar;
        if (z && z2) {
            this.o0.j1(iG - 3);
            l2(iG);
        } else if (!z) {
            l2(iG);
        } else {
            this.o0.j1(iG + 3);
            l2(iG);
        }
    }

    void n2(k kVar) {
        this.l0 = kVar;
        if (kVar == k.YEAR) {
            this.n0.getLayoutManager().x1(((t) this.n0.getAdapter()).F(this.k0.f6690d));
            this.p0.setVisibility(0);
            this.q0.setVisibility(8);
        } else if (kVar == k.DAY) {
            this.p0.setVisibility(8);
            this.q0.setVisibility(0);
            m2(this.k0);
        }
    }

    void o2() {
        k kVar = this.l0;
        k kVar2 = k.YEAR;
        if (kVar == kVar2) {
            n2(k.DAY);
        } else if (kVar == k.DAY) {
            n2(kVar2);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void v0(Bundle bundle) {
        super.v0(bundle);
        if (bundle == null) {
            bundle = t();
        }
        this.h0 = bundle.getInt("THEME_RES_ID_KEY");
        this.i0 = (com.google.android.material.datepicker.d) bundle.getParcelable("GRID_SELECTOR_KEY");
        this.j0 = (com.google.android.material.datepicker.a) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.k0 = (com.google.android.material.datepicker.l) bundle.getParcelable("CURRENT_MONTH_KEY");
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        int i2;
        int i3;
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(v(), this.h0);
        this.m0 = new com.google.android.material.datepicker.c(contextThemeWrapper);
        LayoutInflater layoutInflaterCloneInContext = layoutInflater.cloneInContext(contextThemeWrapper);
        com.google.android.material.datepicker.l lVarS = this.j0.s();
        if (com.google.android.material.datepicker.i.w2(contextThemeWrapper)) {
            i2 = c.b.a.b.h.u;
            i3 = 1;
        } else {
            i2 = c.b.a.b.h.s;
            i3 = 0;
        }
        View viewInflate = layoutInflaterCloneInContext.inflate(i2, viewGroup, false);
        GridView gridView = (GridView) viewInflate.findViewById(c.b.a.b.f.v);
        b0.q0(gridView, new b());
        gridView.setAdapter((ListAdapter) new com.google.android.material.datepicker.g());
        gridView.setNumColumns(lVarS.f6691e);
        gridView.setEnabled(false);
        this.o0 = (RecyclerView) viewInflate.findViewById(c.b.a.b.f.y);
        this.o0.setLayoutManager(new c(v(), i3, false, i3));
        this.o0.setTag(d0);
        n nVar = new n(contextThemeWrapper, this.i0, this.j0, new d());
        this.o0.setAdapter(nVar);
        int integer = contextThemeWrapper.getResources().getInteger(c.b.a.b.g.f4057b);
        RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(c.b.a.b.f.z);
        this.n0 = recyclerView;
        if (recyclerView != null) {
            recyclerView.setHasFixedSize(true);
            this.n0.setLayoutManager(new GridLayoutManager((Context) contextThemeWrapper, integer, 1, false));
            this.n0.setAdapter(new t(this));
            this.n0.h(d2());
        }
        if (viewInflate.findViewById(c.b.a.b.f.p) != null) {
            c2(viewInflate, nVar);
        }
        if (!com.google.android.material.datepicker.i.w2(contextThemeWrapper)) {
            new androidx.recyclerview.widget.o().b(this.o0);
        }
        this.o0.j1(nVar.G(this.k0));
        return viewInflate;
    }
}
