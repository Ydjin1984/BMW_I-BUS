package com.google.android.material.datepicker;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import b.g.l.b0;

/* JADX INFO: compiled from: MonthsPagerAdapter.java */
/* JADX INFO: loaded from: classes.dex */
class n extends RecyclerView.g<b> {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Context f6701c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final com.google.android.material.datepicker.a f6702d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final d<?> f6703e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final h.l f6704f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f6705g;

    /* JADX INFO: compiled from: MonthsPagerAdapter.java */
    class a implements AdapterView.OnItemClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ MaterialCalendarGridView f6706b;

        a(MaterialCalendarGridView materialCalendarGridView) {
            this.f6706b = materialCalendarGridView;
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
            if (this.f6706b.getAdapter().n(i2)) {
                n.this.f6704f.a(this.f6706b.getAdapter().getItem(i2).longValue());
            }
        }
    }

    /* JADX INFO: compiled from: MonthsPagerAdapter.java */
    public static class b extends RecyclerView.d0 {
        final TextView t;
        final MaterialCalendarGridView u;

        b(LinearLayout linearLayout, boolean z) {
            super(linearLayout);
            TextView textView = (TextView) linearLayout.findViewById(c.b.a.b.f.s);
            this.t = textView;
            b0.r0(textView, true);
            this.u = (MaterialCalendarGridView) linearLayout.findViewById(c.b.a.b.f.o);
            if (z) {
                return;
            }
            textView.setVisibility(8);
        }
    }

    n(Context context, d<?> dVar, com.google.android.material.datepicker.a aVar, h.l lVar) {
        l lVarS = aVar.s();
        l lVarP = aVar.p();
        l lVarR = aVar.r();
        if (lVarS.compareTo(lVarR) > 0) {
            throw new IllegalArgumentException("firstPage cannot be after currentPage");
        }
        if (lVarR.compareTo(lVarP) > 0) {
            throw new IllegalArgumentException("currentPage cannot be after lastPage");
        }
        int iI2 = m.f6695b * h.i2(context);
        int iI3 = i.w2(context) ? h.i2(context) : 0;
        this.f6701c = context;
        this.f6705g = iI2 + iI3;
        this.f6702d = aVar;
        this.f6703e = dVar;
        this.f6704f = lVar;
        B(true);
    }

    l E(int i2) {
        return this.f6702d.s().s(i2);
    }

    CharSequence F(int i2) {
        return E(i2).q(this.f6701c);
    }

    int G(l lVar) {
        return this.f6702d.s().t(lVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    /* JADX INFO: renamed from: H, reason: merged with bridge method [inline-methods] */
    public void s(b bVar, int i2) {
        l lVarS = this.f6702d.s().s(i2);
        bVar.t.setText(lVarS.q(bVar.f2104b.getContext()));
        MaterialCalendarGridView materialCalendarGridView = (MaterialCalendarGridView) bVar.u.findViewById(c.b.a.b.f.o);
        if (materialCalendarGridView.getAdapter() == null || !lVarS.equals(materialCalendarGridView.getAdapter().f6696c)) {
            m mVar = new m(lVarS, this.f6703e, this.f6702d);
            materialCalendarGridView.setNumColumns(lVarS.f6691e);
            materialCalendarGridView.setAdapter((ListAdapter) mVar);
        } else {
            materialCalendarGridView.invalidate();
            materialCalendarGridView.getAdapter().m(materialCalendarGridView);
        }
        materialCalendarGridView.setOnItemClickListener(new a(materialCalendarGridView));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    /* JADX INFO: renamed from: I, reason: merged with bridge method [inline-methods] */
    public b u(ViewGroup viewGroup, int i2) {
        LinearLayout linearLayout = (LinearLayout) LayoutInflater.from(viewGroup.getContext()).inflate(c.b.a.b.h.t, viewGroup, false);
        if (!i.w2(viewGroup.getContext())) {
            return new b(linearLayout, false);
        }
        linearLayout.setLayoutParams(new RecyclerView.p(-1, this.f6705g));
        return new b(linearLayout, true);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    public int g() {
        return this.f6702d.q();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    public long h(int i2) {
        return this.f6702d.s().s(i2).r();
    }
}
