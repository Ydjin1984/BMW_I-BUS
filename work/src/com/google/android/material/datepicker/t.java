package com.google.android.material.datepicker;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Calendar;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: compiled from: YearGridAdapter.java */
/* JADX INFO: loaded from: classes.dex */
class t extends RecyclerView.g<b> {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final h<?> f6712c;

    /* JADX INFO: compiled from: YearGridAdapter.java */
    class a implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f6713b;

        a(int i2) {
            this.f6713b = i2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            t.this.f6712c.m2(t.this.f6712c.e2().n(l.k(this.f6713b, t.this.f6712c.g2().f6689c)));
            t.this.f6712c.n2(h.k.DAY);
        }
    }

    /* JADX INFO: compiled from: YearGridAdapter.java */
    public static class b extends RecyclerView.d0 {
        final TextView t;

        b(TextView textView) {
            super(textView);
            this.t = textView;
        }
    }

    t(h<?> hVar) {
        this.f6712c = hVar;
    }

    private View.OnClickListener E(int i2) {
        return new a(i2);
    }

    int F(int i2) {
        return i2 - this.f6712c.e2().s().f6690d;
    }

    int G(int i2) {
        return this.f6712c.e2().s().f6690d + i2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    /* JADX INFO: renamed from: H, reason: merged with bridge method [inline-methods] */
    public void s(b bVar, int i2) {
        int iG = G(i2);
        String string = bVar.t.getContext().getString(c.b.a.b.j.o);
        bVar.t.setText(String.format(Locale.getDefault(), "%d", Integer.valueOf(iG)));
        bVar.t.setContentDescription(String.format(string, Integer.valueOf(iG)));
        c cVarF2 = this.f6712c.f2();
        Calendar calendarI = s.i();
        com.google.android.material.datepicker.b bVar2 = calendarI.get(1) == iG ? cVarF2.f6656f : cVarF2.f6654d;
        Iterator<Long> it = this.f6712c.h2().i().iterator();
        while (it.hasNext()) {
            calendarI.setTimeInMillis(it.next().longValue());
            if (calendarI.get(1) == iG) {
                bVar2 = cVarF2.f6655e;
            }
        }
        bVar2.d(bVar.t);
        bVar.t.setOnClickListener(E(iG));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    /* JADX INFO: renamed from: I, reason: merged with bridge method [inline-methods] */
    public b u(ViewGroup viewGroup, int i2) {
        return new b((TextView) LayoutInflater.from(viewGroup.getContext()).inflate(c.b.a.b.h.v, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.g
    public int g() {
        return this.f6712c.e2().t();
    }
}
