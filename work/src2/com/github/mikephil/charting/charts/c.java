package com.github.mikephil.charting.charts;

import android.graphics.RectF;
import android.util.Log;
import c.a.a.a.c.h;
import c.a.a.a.c.i;
import c.a.a.a.f.d;
import c.a.a.a.k.e;
import c.a.a.a.k.k;
import c.a.a.a.l.f;
import c.a.a.a.l.g;

/* JADX INFO: compiled from: HorizontalBarChart.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends BarChart {
    private RectF w0;

    @Override // com.github.mikephil.charting.charts.a
    protected void S() {
        f fVar = this.g0;
        i iVar = this.c0;
        float f2 = iVar.H;
        float f3 = iVar.I;
        h hVar = this.j;
        fVar.g(f2, f3, hVar.I, hVar.H);
        f fVar2 = this.f0;
        i iVar2 = this.b0;
        float f4 = iVar2.H;
        float f5 = iVar2.I;
        h hVar2 = this.j;
        fVar2.g(f4, f5, hVar2.I, hVar2.H);
    }

    @Override // com.github.mikephil.charting.charts.a
    public float getHighestVisibleX() {
        c(i.a.LEFT).c(this.u.h(), this.u.j(), this.q0);
        return (float) Math.min(this.j.G, this.q0.f3855f);
    }

    @Override // com.github.mikephil.charting.charts.a
    public float getLowestVisibleX() {
        c(i.a.LEFT).c(this.u.h(), this.u.f(), this.p0);
        return (float) Math.max(this.j.H, this.p0.f3855f);
    }

    @Override // com.github.mikephil.charting.charts.a, com.github.mikephil.charting.charts.b
    public void h() {
        A(this.w0);
        RectF rectF = this.w0;
        float f2 = rectF.left + 0.0f;
        float fM = rectF.top + 0.0f;
        float f3 = rectF.right + 0.0f;
        float fM2 = rectF.bottom + 0.0f;
        if (this.b0.W()) {
            fM += this.b0.M(this.d0.c());
        }
        if (this.c0.W()) {
            fM2 += this.c0.M(this.e0.c());
        }
        h hVar = this.j;
        float f4 = hVar.L;
        if (hVar.f()) {
            if (this.j.J() == h.a.BOTTOM) {
                f2 += f4;
            } else if (this.j.J() == h.a.TOP) {
                f3 += f4;
            } else if (this.j.J() == h.a.BOTH_SIDED) {
                f2 += f4;
                f3 += f4;
            }
        }
        float extraTopOffset = fM + getExtraTopOffset();
        float extraRightOffset = f3 + getExtraRightOffset();
        float extraBottomOffset = fM2 + getExtraBottomOffset();
        float extraLeftOffset = f2 + getExtraLeftOffset();
        float fE = c.a.a.a.l.h.e(this.V);
        this.u.K(Math.max(fE, extraLeftOffset), Math.max(fE, extraTopOffset), Math.max(fE, extraRightOffset), Math.max(fE, extraBottomOffset));
        if (this.f6433b) {
            Log.i("MPAndroidChart", "offsetLeft: " + extraLeftOffset + ", offsetTop: " + extraTopOffset + ", offsetRight: " + extraRightOffset + ", offsetBottom: " + extraBottomOffset);
            StringBuilder sb = new StringBuilder();
            sb.append("Content: ");
            sb.append(this.u.o().toString());
            Log.i("MPAndroidChart", sb.toString());
        }
        R();
        S();
    }

    @Override // com.github.mikephil.charting.charts.BarChart, com.github.mikephil.charting.charts.b
    public c.a.a.a.f.c m(float f2, float f3) {
        if (this.f6434c != 0) {
            return getHighlighter().a(f3, f2);
        }
        if (!this.f6433b) {
            return null;
        }
        Log.e("MPAndroidChart", "Can't select by touch. No data set.");
        return null;
    }

    @Override // com.github.mikephil.charting.charts.b
    protected float[] n(c.a.a.a.f.c cVar) {
        return new float[]{cVar.e(), cVar.d()};
    }

    @Override // com.github.mikephil.charting.charts.BarChart, com.github.mikephil.charting.charts.a, com.github.mikephil.charting.charts.b
    protected void p() {
        this.u = new c.a.a.a.l.b();
        super.p();
        this.f0 = new g(this.u);
        this.g0 = new g(this.u);
        this.s = new e(this, this.v, this.u);
        setHighlighter(new d(this));
        this.d0 = new k(this.u, this.b0, this.f0);
        this.e0 = new k(this.u, this.c0, this.g0);
        this.h0 = new c.a.a.a.k.i(this.u, this.j, this.f0, this);
    }

    @Override // com.github.mikephil.charting.charts.a
    public void setVisibleXRangeMaximum(float f2) {
        this.u.R(this.j.I / f2);
    }

    @Override // com.github.mikephil.charting.charts.a
    public void setVisibleXRangeMinimum(float f2) {
        this.u.P(this.j.I / f2);
    }
}
