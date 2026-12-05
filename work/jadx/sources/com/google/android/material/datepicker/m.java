package com.google.android.material.datepicker;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: compiled from: MonthAdapter.java */
/* JADX INFO: loaded from: classes.dex */
class m extends BaseAdapter {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final int f6695b = s.k().getMaximum(4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final l f6696c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final d<?> f6697d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Collection<Long> f6698e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    c f6699f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final a f6700g;

    m(l lVar, d<?> dVar, a aVar) {
        this.f6696c = lVar;
        this.f6697d = dVar;
        this.f6700g = aVar;
        this.f6698e = dVar.i();
    }

    private void e(Context context) {
        if (this.f6699f == null) {
            this.f6699f = new c(context);
        }
    }

    private boolean h(long j) {
        Iterator<Long> it = this.f6697d.i().iterator();
        while (it.hasNext()) {
            if (s.a(j) == s.a(it.next().longValue())) {
                return true;
            }
        }
        return false;
    }

    private void k(TextView textView, long j) {
        b bVar;
        if (textView == null) {
            return;
        }
        if (this.f6700g.o().e(j)) {
            textView.setEnabled(true);
            if (h(j)) {
                bVar = this.f6699f.f6652b;
            } else {
                bVar = s.i().getTimeInMillis() == j ? this.f6699f.f6653c : this.f6699f.f6651a;
            }
        } else {
            textView.setEnabled(false);
            bVar = this.f6699f.f6657g;
        }
        bVar.d(textView);
    }

    private void l(MaterialCalendarGridView materialCalendarGridView, long j) {
        if (l.l(j).equals(this.f6696c)) {
            k((TextView) materialCalendarGridView.getChildAt(materialCalendarGridView.getAdapter().a(this.f6696c.p(j)) - materialCalendarGridView.getFirstVisiblePosition()), j);
        }
    }

    int a(int i2) {
        return b() + (i2 - 1);
    }

    int b() {
        return this.f6696c.n();
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public Long getItem(int i2) {
        if (i2 < this.f6696c.n() || i2 > i()) {
            return null;
        }
        return Long.valueOf(this.f6696c.o(j(i2)));
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0075  */
    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public TextView getView(int i2, View view, ViewGroup viewGroup) {
        e(viewGroup.getContext());
        TextView textView = (TextView) view;
        if (view == null) {
            textView = (TextView) LayoutInflater.from(viewGroup.getContext()).inflate(c.b.a.b.h.q, viewGroup, false);
        }
        int iB = i2 - b();
        if (iB >= 0) {
            l lVar = this.f6696c;
            if (iB >= lVar.f6692f) {
                textView.setVisibility(8);
                textView.setEnabled(false);
            } else {
                int i3 = iB + 1;
                textView.setTag(lVar);
                textView.setText(String.format(textView.getResources().getConfiguration().locale, "%d", Integer.valueOf(i3)));
                long jO = this.f6696c.o(i3);
                if (this.f6696c.f6690d == l.m().f6690d) {
                    textView.setContentDescription(e.a(jO));
                } else {
                    textView.setContentDescription(e.d(jO));
                }
                textView.setVisibility(0);
                textView.setEnabled(true);
            }
        } else {
            textView.setVisibility(8);
            textView.setEnabled(false);
        }
        Long item = getItem(i2);
        if (item == null) {
            return textView;
        }
        k(textView, item.longValue());
        return textView;
    }

    boolean f(int i2) {
        return i2 % this.f6696c.f6691e == 0;
    }

    boolean g(int i2) {
        return (i2 + 1) % this.f6696c.f6691e == 0;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f6696c.f6692f + b();
    }

    @Override // android.widget.Adapter
    public long getItemId(int i2) {
        return i2 / this.f6696c.f6691e;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public boolean hasStableIds() {
        return true;
    }

    int i() {
        return (this.f6696c.n() + this.f6696c.f6692f) - 1;
    }

    int j(int i2) {
        return (i2 - this.f6696c.n()) + 1;
    }

    public void m(MaterialCalendarGridView materialCalendarGridView) {
        Iterator<Long> it = this.f6698e.iterator();
        while (it.hasNext()) {
            l(materialCalendarGridView, it.next().longValue());
        }
        d<?> dVar = this.f6697d;
        if (dVar != null) {
            Iterator<Long> it2 = dVar.i().iterator();
            while (it2.hasNext()) {
                l(materialCalendarGridView, it2.next().longValue());
            }
            this.f6698e = this.f6697d.i();
        }
    }

    boolean n(int i2) {
        return i2 >= b() && i2 <= i();
    }
}
