package b.e.b.b;

import android.view.View;
import android.view.animation.Interpolator;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: compiled from: MotionController.java */
/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    boolean f2928a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private k f2929b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private k f2930c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private f f2931d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private f f2932e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private b.e.a.k.a.a[] f2933f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private b.e.a.k.a.a f2934g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    float f2935h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    float f2936i;
    private int[] j;
    private double[] k;
    private double[] l;
    private String[] m;
    private float[] n;
    private ArrayList<k> o;
    private HashMap<String, b.e.b.a.d> p;
    private HashMap<String, b.e.b.a.c> q;
    private HashMap<String, b.e.b.a.b> r;
    private e[] s;
    private int t;
    private View u;
    private int v;
    private float w;
    private Interpolator x;
    private boolean y;

    private float a(float f2, float[] fArr) {
        float f3 = 0.0f;
        if (fArr != null) {
            fArr[0] = 1.0f;
        } else {
            float f4 = this.f2936i;
            if (f4 != 1.0d) {
                float f5 = this.f2935h;
                if (f2 < f5) {
                    f2 = 0.0f;
                }
                if (f2 > f5 && f2 < 1.0d) {
                    f2 = Math.min((f2 - f5) * f4, 1.0f);
                }
            }
        }
        b.e.a.k.a.b bVar = this.f2929b.f2963c;
        float f6 = Float.NaN;
        for (k kVar : this.o) {
            b.e.a.k.a.b bVar2 = kVar.f2963c;
            if (bVar2 != null) {
                float f7 = kVar.f2965e;
                if (f7 < f2) {
                    bVar = bVar2;
                    f3 = f7;
                } else if (Float.isNaN(f6)) {
                    f6 = kVar.f2965e;
                }
            }
        }
        if (bVar != null) {
            float f8 = (Float.isNaN(f6) ? 1.0f : f6) - f3;
            double d2 = (f2 - f3) / f8;
            f2 = (((float) bVar.a(d2)) * f8) + f3;
            if (fArr != null) {
                fArr[0] = (float) bVar.b(d2);
            }
        }
        return f2;
    }

    public void b(double d2, float[] fArr, float[] fArr2) {
        double[] dArr = new double[4];
        double[] dArr2 = new double[4];
        this.f2933f[0].b(d2, dArr);
        this.f2933f[0].d(d2, dArr2);
        Arrays.fill(fArr2, 0.0f);
        this.f2929b.b(d2, this.j, dArr, fArr, dArr2, fArr2);
    }

    boolean c(View view, float f2, long j, b.e.a.k.a.c cVar) {
        b.e.b.a.d.a aVar;
        boolean zC;
        char c2;
        float fA = a(f2, null);
        int i2 = this.v;
        if (i2 != d.f2925a) {
            float f3 = 1.0f / i2;
            float fFloor = ((float) Math.floor(fA / f3)) * f3;
            float f4 = (fA % f3) / f3;
            if (!Float.isNaN(this.w)) {
                f4 = (f4 + this.w) % 1.0f;
            }
            Interpolator interpolator = this.x;
            fA = ((interpolator != null ? interpolator.getInterpolation(f4) : ((double) f4) > 0.5d ? 1.0f : 0.0f) * f3) + fFloor;
        }
        float f5 = fA;
        HashMap<String, b.e.b.a.c> map = this.q;
        if (map != null) {
            Iterator<b.e.b.a.c> it = map.values().iterator();
            while (it.hasNext()) {
                it.next().b(view, f5);
            }
        }
        HashMap<String, b.e.b.a.d> map2 = this.p;
        if (map2 != null) {
            b.e.b.a.d.a aVar2 = null;
            boolean zB = false;
            for (b.e.b.a.d dVar : map2.values()) {
                if (dVar instanceof b.e.b.a.d.a) {
                    aVar2 = (b.e.b.a.d.a) dVar;
                } else {
                    zB |= dVar.b(view, f5, j, cVar);
                }
            }
            zC = zB;
            aVar = aVar2;
        } else {
            aVar = null;
            zC = false;
        }
        b.e.a.k.a.a[] aVarArr = this.f2933f;
        if (aVarArr != null) {
            double d2 = f5;
            aVarArr[0].b(d2, this.k);
            this.f2933f[0].d(d2, this.l);
            b.e.a.k.a.a aVar3 = this.f2934g;
            if (aVar3 != null) {
                double[] dArr = this.k;
                if (dArr.length > 0) {
                    aVar3.b(d2, dArr);
                    this.f2934g.d(d2, this.l);
                }
            }
            if (!this.y) {
                this.f2929b.c(f5, view, this.j, this.k, this.l, null, this.f2928a);
                this.f2928a = false;
            }
            if (this.t != d.f2925a) {
                if (this.u == null) {
                    this.u = ((View) view.getParent()).findViewById(this.t);
                }
                View view2 = this.u;
                if (view2 != null) {
                    float top = (view2.getTop() + this.u.getBottom()) / 2.0f;
                    float left = (this.u.getLeft() + this.u.getRight()) / 2.0f;
                    if (view.getRight() - view.getLeft() > 0 && view.getBottom() - view.getTop() > 0) {
                        float left2 = left - view.getLeft();
                        float top2 = top - view.getTop();
                        view.setPivotX(left2);
                        view.setPivotY(top2);
                    }
                }
            }
            HashMap<String, b.e.b.a.c> map3 = this.q;
            if (map3 != null) {
                for (b.e.b.a.c cVar2 : map3.values()) {
                    if (cVar2 instanceof b.e.b.a.c.a) {
                        double[] dArr2 = this.l;
                        if (dArr2.length > 1) {
                            ((b.e.b.a.c.a) cVar2).c(view, f5, dArr2[0], dArr2[1]);
                        }
                    }
                }
            }
            if (aVar != null) {
                double[] dArr3 = this.l;
                c2 = 1;
                zC |= aVar.c(view, cVar, f5, j, dArr3[0], dArr3[1]);
            } else {
                c2 = 1;
            }
            int i3 = 1;
            while (true) {
                b.e.a.k.a.a[] aVarArr2 = this.f2933f;
                if (i3 >= aVarArr2.length) {
                    break;
                }
                aVarArr2[i3].c(d2, this.n);
                this.f2929b.q.get(this.m[i3 - 1]).e(view, this.n);
                i3++;
            }
            f fVar = this.f2931d;
            if (fVar.f2926b == 0) {
                if (f5 <= 0.0f) {
                    view.setVisibility(fVar.f2927c);
                } else if (f5 >= 1.0f) {
                    view.setVisibility(this.f2932e.f2927c);
                } else if (this.f2932e.f2927c != fVar.f2927c) {
                    view.setVisibility(0);
                }
            }
            if (this.s != null) {
                int i4 = 0;
                while (true) {
                    e[] eVarArr = this.s;
                    if (i4 >= eVarArr.length) {
                        break;
                    }
                    eVarArr[i4].a(f5, view);
                    i4++;
                }
            }
        } else {
            c2 = 1;
            k kVar = this.f2929b;
            float f6 = kVar.f2967g;
            k kVar2 = this.f2930c;
            float f7 = f6 + ((kVar2.f2967g - f6) * f5);
            float f8 = kVar.f2968h;
            float f9 = f8 + ((kVar2.f2968h - f8) * f5);
            float f10 = kVar.f2969i;
            float f11 = kVar2.f2969i;
            float f12 = kVar.j;
            float f13 = kVar2.j;
            float f14 = f7 + 0.5f;
            int i5 = (int) f14;
            float f15 = f9 + 0.5f;
            int i6 = (int) f15;
            int i7 = (int) (f14 + ((f11 - f10) * f5) + f10);
            int i8 = (int) (f15 + ((f13 - f12) * f5) + f12);
            int i9 = i7 - i5;
            int i10 = i8 - i6;
            if (f11 != f10 || f13 != f12 || this.f2928a) {
                view.measure(View.MeasureSpec.makeMeasureSpec(i9, 1073741824), View.MeasureSpec.makeMeasureSpec(i10, 1073741824));
                this.f2928a = false;
            }
            view.layout(i5, i6, i7, i8);
        }
        HashMap<String, b.e.b.a.b> map4 = this.r;
        if (map4 != null) {
            for (b.e.b.a.b bVar : map4.values()) {
                if (bVar instanceof b.e.b.a.b.a) {
                    double[] dArr4 = this.l;
                    ((b.e.b.a.b.a) bVar).c(view, f5, dArr4[0], dArr4[c2]);
                } else {
                    bVar.b(view, f5);
                }
            }
        }
        return zC;
    }

    public String toString() {
        k kVar = this.f2929b;
        float f2 = kVar.f2967g;
        float f3 = kVar.f2968h;
        k kVar2 = this.f2930c;
        float f4 = kVar2.f2967g;
        float f5 = kVar2.f2968h;
        StringBuilder sb = new StringBuilder(88);
        sb.append(" start: x: ");
        sb.append(f2);
        sb.append(" y: ");
        sb.append(f3);
        sb.append(" end: x: ");
        sb.append(f4);
        sb.append(" y: ");
        sb.append(f5);
        return sb.toString();
    }
}
