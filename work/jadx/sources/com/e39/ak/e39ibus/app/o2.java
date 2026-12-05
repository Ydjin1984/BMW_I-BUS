package com.e39.ak.e39ibus.app;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;

/* JADX INFO: compiled from: PDCView.java */
/* JADX INFO: loaded from: classes.dex */
public class o2 {
    ImageView A;
    ImageView B;
    ImageView C;
    ImageView D;
    ImageView E;
    ImageView F;
    ImageView G;
    ImageView H;
    ImageView I;
    ImageView J;
    ImageView K;
    ImageView L;
    ImageView M;
    ImageView N;
    ImageView O;
    ImageView P;
    ImageView Q;
    ImageView R;
    ImageView S;
    ImageView T;
    TextView U;
    TextView V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final int f5561a = 250;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final int f5562b = 100;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final int f5563c = 70;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final int f5564d = 40;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final int f5565e = 20;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    View f5566f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    ImageView f5567g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    ImageView f5568h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    ImageView f5569i;
    ImageView j;
    ImageView k;
    ImageView l;
    ImageView m;
    ImageView n;
    ImageView o;
    ImageView p;
    ImageView q;
    ImageView r;
    ImageView s;
    ImageView t;
    ImageView u;
    ImageView v;
    ImageView w;
    ImageView x;
    ImageView y;
    ImageView z;

    public o2(LayoutInflater layoutInflater) {
        View viewInflate = layoutInflater.inflate(R.layout.pdc_view, (ViewGroup) null);
        this.f5566f = viewInflate;
        d(viewInflate);
    }

    public boolean a(int[] iArr) {
        boolean z = false;
        for (int i2 = 5; i2 <= 12; i2++) {
            if (iArr[i2] < 255) {
                z = true;
            }
        }
        if (iArr[5] <= 255 || iArr[6] <= 255 || iArr[7] <= 255 || iArr[8] <= 255) {
            if (iArr[5] < 250) {
                this.Q.setVisibility(0);
            } else {
                this.Q.setVisibility(4);
            }
            if (iArr[6] < 250) {
                this.R.setVisibility(0);
            } else {
                this.R.setVisibility(4);
            }
            if (iArr[7] < 250) {
                this.S.setVisibility(0);
            } else {
                this.S.setVisibility(4);
            }
            if (iArr[8] < 250) {
                this.T.setVisibility(0);
            } else {
                this.T.setVisibility(4);
            }
            if (iArr[5] <= 100) {
                this.o.setVisibility(0);
            } else {
                this.o.setVisibility(4);
            }
            if (iArr[6] <= 100) {
                this.p.setVisibility(0);
            } else {
                this.p.setVisibility(4);
            }
            if (iArr[7] <= 100) {
                this.q.setVisibility(0);
            } else {
                this.q.setVisibility(4);
            }
            if (iArr[8] <= 100) {
                this.r.setVisibility(0);
            } else {
                this.r.setVisibility(4);
            }
            if (iArr[5] <= 70) {
                this.I.setVisibility(0);
            } else {
                this.I.setVisibility(4);
            }
            if (iArr[6] <= 70) {
                this.J.setVisibility(0);
            } else {
                this.J.setVisibility(4);
            }
            if (iArr[7] <= 70) {
                this.K.setVisibility(0);
            } else {
                this.K.setVisibility(4);
            }
            if (iArr[8] <= 70) {
                this.L.setVisibility(0);
            } else {
                this.L.setVisibility(4);
            }
            if (iArr[5] <= 40) {
                this.w.setVisibility(0);
            } else {
                this.w.setVisibility(4);
            }
            if (iArr[6] <= 40) {
                this.x.setVisibility(0);
            } else {
                this.x.setVisibility(4);
            }
            if (iArr[7] <= 40) {
                this.y.setVisibility(0);
            } else {
                this.y.setVisibility(4);
            }
            if (iArr[8] <= 40) {
                this.z.setVisibility(0);
            } else {
                this.z.setVisibility(4);
            }
            if (iArr[5] <= 20) {
                this.f5567g.setVisibility(0);
            } else {
                this.f5567g.setVisibility(4);
            }
            if (iArr[6] <= 20) {
                this.f5568h.setVisibility(0);
            } else {
                this.f5568h.setVisibility(4);
            }
            if (iArr[7] <= 20) {
                this.f5569i.setVisibility(0);
            } else {
                this.f5569i.setVisibility(4);
            }
            if (iArr[8] <= 20) {
                this.j.setVisibility(0);
            } else {
                this.j.setVisibility(4);
            }
        }
        if (iArr[9] <= 255 || iArr[10] <= 255 || iArr[11] <= 255 || iArr[12] <= 255) {
            if (iArr[9] < 250) {
                this.M.setVisibility(0);
            } else {
                this.M.setVisibility(4);
            }
            if (iArr[10] < 250) {
                this.N.setVisibility(0);
            } else {
                this.N.setVisibility(4);
            }
            if (iArr[11] < 250) {
                this.O.setVisibility(0);
            } else {
                this.O.setVisibility(4);
            }
            if (iArr[12] < 250) {
                this.P.setVisibility(0);
            } else {
                this.P.setVisibility(4);
            }
            if (iArr[9] <= 100) {
                this.s.setVisibility(0);
            } else {
                this.s.setVisibility(4);
            }
            if (iArr[10] <= 100) {
                this.t.setVisibility(0);
            } else {
                this.t.setVisibility(4);
            }
            if (iArr[11] <= 100) {
                this.u.setVisibility(0);
            } else {
                this.u.setVisibility(4);
            }
            if (iArr[12] <= 100) {
                this.v.setVisibility(0);
            } else {
                this.v.setVisibility(4);
            }
            if (iArr[9] <= 70) {
                this.E.setVisibility(0);
            } else {
                this.E.setVisibility(4);
            }
            if (iArr[10] <= 70) {
                this.F.setVisibility(0);
            } else {
                this.F.setVisibility(4);
            }
            if (iArr[11] <= 70) {
                this.G.setVisibility(0);
            } else {
                this.G.setVisibility(4);
            }
            if (iArr[12] <= 70) {
                this.H.setVisibility(0);
            } else {
                this.H.setVisibility(4);
            }
            if (iArr[9] <= 40) {
                this.A.setVisibility(0);
            } else {
                this.A.setVisibility(4);
            }
            if (iArr[10] <= 40) {
                this.B.setVisibility(0);
            } else {
                this.B.setVisibility(4);
            }
            if (iArr[11] <= 40) {
                this.C.setVisibility(0);
            } else {
                this.C.setVisibility(4);
            }
            if (iArr[12] <= 40) {
                this.D.setVisibility(0);
            } else {
                this.D.setVisibility(4);
            }
            if (iArr[9] <= 20) {
                this.k.setVisibility(0);
            } else {
                this.k.setVisibility(4);
            }
            if (iArr[10] <= 20) {
                this.l.setVisibility(0);
            } else {
                this.l.setVisibility(4);
            }
            if (iArr[11] <= 20) {
                this.m.setVisibility(0);
            } else {
                this.m.setVisibility(4);
            }
            if (iArr[12] <= 20) {
                this.n.setVisibility(0);
            } else {
                this.n.setVisibility(4);
            }
        }
        return z;
    }

    void b(View view) {
        k2.a(view);
    }

    public View c() {
        return this.f5566f;
    }

    public void d(View view) {
        this.f5567g = (ImageView) view.findViewById(R.id.pdc_e4_h);
        this.f5568h = (ImageView) view.findViewById(R.id.pdc_e1_h);
        this.f5569i = (ImageView) view.findViewById(R.id.pdc_e3_h);
        this.j = (ImageView) view.findViewById(R.id.pdc_e2_h);
        this.k = (ImageView) view.findViewById(R.id.pdc_e4);
        this.l = (ImageView) view.findViewById(R.id.pdc_e1);
        this.m = (ImageView) view.findViewById(R.id.pdc_e3);
        this.n = (ImageView) view.findViewById(R.id.pdc_e2);
        this.A = (ImageView) view.findViewById(R.id.pdc_d4);
        this.B = (ImageView) view.findViewById(R.id.pdc_d1);
        this.C = (ImageView) view.findViewById(R.id.pdc_d3);
        this.D = (ImageView) view.findViewById(R.id.pdc_d2);
        this.w = (ImageView) view.findViewById(R.id.pdc_d4_h);
        this.x = (ImageView) view.findViewById(R.id.pdc_d1_h);
        this.y = (ImageView) view.findViewById(R.id.pdc_d3_h);
        this.z = (ImageView) view.findViewById(R.id.pdc_d2_h);
        this.E = (ImageView) view.findViewById(R.id.pdc_c4);
        this.F = (ImageView) view.findViewById(R.id.pdc_c1);
        this.G = (ImageView) view.findViewById(R.id.pdc_c3);
        this.H = (ImageView) view.findViewById(R.id.pdc_c2);
        this.I = (ImageView) view.findViewById(R.id.pdc_c4_h);
        this.J = (ImageView) view.findViewById(R.id.pdc_c1_h);
        this.K = (ImageView) view.findViewById(R.id.pdc_c3_h);
        this.L = (ImageView) view.findViewById(R.id.pdc_c2_h);
        this.s = (ImageView) view.findViewById(R.id.pdc_b4);
        this.t = (ImageView) view.findViewById(R.id.pdc_b1);
        this.u = (ImageView) view.findViewById(R.id.pdc_b3);
        this.v = (ImageView) view.findViewById(R.id.pdc_b2);
        this.o = (ImageView) view.findViewById(R.id.pdc_b4_h);
        this.p = (ImageView) view.findViewById(R.id.pdc_b1_h);
        this.q = (ImageView) view.findViewById(R.id.pdc_b3_h);
        this.r = (ImageView) view.findViewById(R.id.pdc_b2_h);
        this.M = (ImageView) view.findViewById(R.id.pdc_a4);
        this.N = (ImageView) view.findViewById(R.id.pdc_a1);
        this.O = (ImageView) view.findViewById(R.id.pdc_a3);
        this.P = (ImageView) view.findViewById(R.id.pdc_a2);
        this.Q = (ImageView) view.findViewById(R.id.pdc_a4_h);
        this.R = (ImageView) view.findViewById(R.id.pdc_a1_h);
        this.S = (ImageView) view.findViewById(R.id.pdc_a3_h);
        this.T = (ImageView) view.findViewById(R.id.pdc_a2_h);
        this.V = (TextView) view.findViewById(R.id.pdc_hinten);
        this.U = (TextView) view.findViewById(R.id.pdc_vorn);
        this.f5567g.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e4_h));
        this.f5568h.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e1_h));
        this.f5569i.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e3_h));
        this.j.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e2_h));
        this.k.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e4));
        this.l.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e1));
        this.m.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e3));
        this.n.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_e2));
        this.w.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d4_h));
        this.x.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d1_h));
        this.y.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d3_h));
        this.z.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d2_h));
        this.A.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d4));
        this.B.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d1));
        this.C.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d3));
        this.D.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_d2));
        this.I.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c4_h));
        this.J.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c1_h));
        this.K.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c3_h));
        this.L.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c2_h));
        this.E.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c4));
        this.F.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c1));
        this.G.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c3));
        this.H.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_c2));
        this.o.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b4_h));
        this.p.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b1_h));
        this.q.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b3_h));
        this.r.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b2_h));
        this.s.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b4));
        this.t.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b1));
        this.u.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b3));
        this.v.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_b2));
        this.Q.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a4_h));
        this.R.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a1_h));
        this.S.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a3_h));
        this.T.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a2_h));
        this.M.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a4));
        this.N.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a1));
        this.O.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a3));
        this.P.setImageDrawable(view.getResources().getDrawable(R.drawable.pdc_a2));
    }

    public boolean e(int[] iArr) {
        boolean z = false;
        try {
            if (iArr[2] != 63 || iArr[3] != 160 || iArr.length <= 13 || !o1.f0()) {
                return false;
            }
            boolean zA = a(iArr);
            try {
                String[] strArrC2 = com.e39.ak.e39ibus.app.j2.e.c2(iArr);
                TextView textView = this.U;
                if (textView != null) {
                    textView.setText(strArrC2[1]);
                }
                TextView textView2 = this.V;
                if (textView2 != null) {
                    textView2.setText(strArrC2[0]);
                }
                return zA;
            } catch (Exception e2) {
                e = e2;
                z = zA;
            }
        } catch (Exception e3) {
            e = e3;
        }
        e.printStackTrace();
        return z;
    }
}
