package com.github.mikephil.charting.charts;

import android.content.Context;
import android.util.AttributeSet;
import android.util.Log;
import c.a.a.a.c.i;

/* JADX INFO: loaded from: classes.dex */
public class BarChart extends a<c.a.a.a.d.a> implements c.a.a.a.g.a.a {
    protected boolean s0;
    private boolean t0;
    private boolean u0;
    private boolean v0;

    public BarChart(Context context) {
        super(context);
        this.s0 = false;
        this.t0 = true;
        this.u0 = false;
        this.v0 = false;
    }

    @Override // c.a.a.a.g.a.a
    public boolean b() {
        return this.u0;
    }

    @Override // c.a.a.a.g.a.a
    public boolean d() {
        return this.t0;
    }

    @Override // c.a.a.a.g.a.a
    public boolean e() {
        return this.s0;
    }

    @Override // c.a.a.a.g.a.a
    public c.a.a.a.d.a getBarData() {
        return (c.a.a.a.d.a) this.f6434c;
    }

    @Override // com.github.mikephil.charting.charts.b
    public c.a.a.a.f.c m(float f2, float f3) {
        if (this.f6434c == 0) {
            Log.e("MPAndroidChart", "Can't select by touch. No data set.");
            return null;
        }
        c.a.a.a.f.c cVarA = getHighlighter().a(f2, f3);
        return (cVarA == null || !e()) ? cVarA : new c.a.a.a.f.c(cVarA.g(), cVarA.i(), cVarA.h(), cVarA.j(), cVarA.c(), -1, cVarA.b());
    }

    @Override // com.github.mikephil.charting.charts.a, com.github.mikephil.charting.charts.b
    protected void p() {
        super.p();
        this.s = new c.a.a.a.k.b(this, this.v, this.u);
        setHighlighter(new c.a.a.a.f.a(this));
        getXAxis().G(0.5f);
        getXAxis().F(0.5f);
    }

    public void setDrawBarShadow(boolean z) {
        this.u0 = z;
    }

    public void setDrawValueAboveBar(boolean z) {
        this.t0 = z;
    }

    public void setFitBars(boolean z) {
        this.v0 = z;
    }

    public void setHighlightFullBarEnabled(boolean z) {
        this.s0 = z;
    }

    @Override // com.github.mikephil.charting.charts.a
    protected void z() {
        if (this.v0) {
            this.j.i(((c.a.a.a.d.a) this.f6434c).m() - (((c.a.a.a.d.a) this.f6434c).s() / 2.0f), ((c.a.a.a.d.a) this.f6434c).l() + (((c.a.a.a.d.a) this.f6434c).s() / 2.0f));
        } else {
            this.j.i(((c.a.a.a.d.a) this.f6434c).m(), ((c.a.a.a.d.a) this.f6434c).l());
        }
        i iVar = this.b0;
        c.a.a.a.d.a aVar = (c.a.a.a.d.a) this.f6434c;
        i.a aVar2 = i.a.LEFT;
        iVar.i(aVar.q(aVar2), ((c.a.a.a.d.a) this.f6434c).o(aVar2));
        i iVar2 = this.c0;
        c.a.a.a.d.a aVar3 = (c.a.a.a.d.a) this.f6434c;
        i.a aVar4 = i.a.RIGHT;
        iVar2.i(aVar3.q(aVar4), ((c.a.a.a.d.a) this.f6434c).o(aVar4));
    }

    public BarChart(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.s0 = false;
        this.t0 = true;
        this.u0 = false;
        this.v0 = false;
    }
}
