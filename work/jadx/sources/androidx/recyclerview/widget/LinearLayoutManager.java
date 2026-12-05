package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.PointF;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LinearLayoutManager extends RecyclerView.o implements RecyclerView.z.b {
    int A;
    int B;
    private boolean C;
    d D;
    final a E;
    private final b F;
    private int G;
    private int[] H;
    int s;
    private c t;
    n u;
    private boolean v;
    private boolean w;
    boolean x;
    private boolean y;
    private boolean z;

    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        n f2055a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2056b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2057c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        boolean f2058d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        boolean f2059e;

        a() {
            e();
        }

        void a() {
            this.f2057c = this.f2058d ? this.f2055a.i() : this.f2055a.m();
        }

        public void b(View view, int i2) {
            if (this.f2058d) {
                this.f2057c = this.f2055a.d(view) + this.f2055a.o();
            } else {
                this.f2057c = this.f2055a.g(view);
            }
            this.f2056b = i2;
        }

        public void c(View view, int i2) {
            int iO = this.f2055a.o();
            if (iO >= 0) {
                b(view, i2);
                return;
            }
            this.f2056b = i2;
            if (this.f2058d) {
                int i3 = (this.f2055a.i() - iO) - this.f2055a.d(view);
                this.f2057c = this.f2055a.i() - i3;
                if (i3 > 0) {
                    int iE = this.f2057c - this.f2055a.e(view);
                    int iM = this.f2055a.m();
                    int iMin = iE - (iM + Math.min(this.f2055a.g(view) - iM, 0));
                    if (iMin < 0) {
                        this.f2057c += Math.min(i3, -iMin);
                        return;
                    }
                    return;
                }
                return;
            }
            int iG = this.f2055a.g(view);
            int iM2 = iG - this.f2055a.m();
            this.f2057c = iG;
            if (iM2 > 0) {
                int i4 = (this.f2055a.i() - Math.min(0, (this.f2055a.i() - iO) - this.f2055a.d(view))) - (iG + this.f2055a.e(view));
                if (i4 < 0) {
                    this.f2057c -= Math.min(iM2, -i4);
                }
            }
        }

        boolean d(View view, RecyclerView.a0 a0Var) {
            RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
            return !pVar.c() && pVar.a() >= 0 && pVar.a() < a0Var.b();
        }

        void e() {
            this.f2056b = -1;
            this.f2057c = Integer.MIN_VALUE;
            this.f2058d = false;
            this.f2059e = false;
        }

        public String toString() {
            return "AnchorInfo{mPosition=" + this.f2056b + ", mCoordinate=" + this.f2057c + ", mLayoutFromEnd=" + this.f2058d + ", mValid=" + this.f2059e + '}';
        }
    }

    protected static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2060a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f2061b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f2062c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f2063d;

        protected b() {
        }

        void a() {
            this.f2060a = 0;
            this.f2061b = false;
            this.f2062c = false;
            this.f2063d = false;
        }
    }

    static class c {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2065b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2066c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2067d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f2068e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f2069f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f2070g;
        int k;
        boolean m;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        boolean f2064a = true;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f2071h = 0;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        int f2072i = 0;
        boolean j = false;
        List<RecyclerView.d0> l = null;

        c() {
        }

        private View e() {
            int size = this.l.size();
            for (int i2 = 0; i2 < size; i2++) {
                View view = this.l.get(i2).f2104b;
                RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
                if (!pVar.c() && this.f2067d == pVar.a()) {
                    b(view);
                    return view;
                }
            }
            return null;
        }

        public void a() {
            b(null);
        }

        public void b(View view) {
            View viewF = f(view);
            if (viewF == null) {
                this.f2067d = -1;
            } else {
                this.f2067d = ((RecyclerView.p) viewF.getLayoutParams()).a();
            }
        }

        boolean c(RecyclerView.a0 a0Var) {
            int i2 = this.f2067d;
            return i2 >= 0 && i2 < a0Var.b();
        }

        View d(RecyclerView.v vVar) {
            if (this.l != null) {
                return e();
            }
            View viewO = vVar.o(this.f2067d);
            this.f2067d += this.f2068e;
            return viewO;
        }

        public View f(View view) {
            int iA;
            int size = this.l.size();
            View view2 = null;
            int i2 = Integer.MAX_VALUE;
            for (int i3 = 0; i3 < size; i3++) {
                View view3 = this.l.get(i3).f2104b;
                RecyclerView.p pVar = (RecyclerView.p) view3.getLayoutParams();
                if (view3 != view && !pVar.c() && (iA = (pVar.a() - this.f2067d) * this.f2068e) >= 0 && iA < i2) {
                    view2 = view3;
                    if (iA == 0) {
                        break;
                    }
                    i2 = iA;
                }
            }
            return view2;
        }
    }

    @SuppressLint({"BanParcelableUsage"})
    public static class d implements Parcelable {
        public static final Parcelable.Creator<d> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2073b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2074c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        boolean f2075d;

        static class a implements Parcelable.Creator<d> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public d createFromParcel(Parcel parcel) {
                return new d(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public d[] newArray(int i2) {
                return new d[i2];
            }
        }

        public d() {
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        boolean j() {
            return this.f2073b >= 0;
        }

        void k() {
            this.f2073b = -1;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            parcel.writeInt(this.f2073b);
            parcel.writeInt(this.f2074c);
            parcel.writeInt(this.f2075d ? 1 : 0);
        }

        d(Parcel parcel) {
            this.f2073b = parcel.readInt();
            this.f2074c = parcel.readInt();
            this.f2075d = parcel.readInt() == 1;
        }

        public d(d dVar) {
            this.f2073b = dVar.f2073b;
            this.f2074c = dVar.f2074c;
            this.f2075d = dVar.f2075d;
        }
    }

    public LinearLayoutManager(Context context) {
        this(context, 1, false);
    }

    private void A2() {
        if (this.s == 1 || !q2()) {
            this.x = this.w;
        } else {
            this.x = !this.w;
        }
    }

    private boolean F2(RecyclerView.v vVar, RecyclerView.a0 a0Var, a aVar) {
        if (J() == 0) {
            return false;
        }
        View viewV = V();
        if (viewV != null && aVar.d(viewV, a0Var)) {
            aVar.c(viewV, h0(viewV));
            return true;
        }
        if (this.v != this.y) {
            return false;
        }
        View viewI2 = aVar.f2058d ? i2(vVar, a0Var) : j2(vVar, a0Var);
        if (viewI2 == null) {
            return false;
        }
        aVar.b(viewI2, h0(viewI2));
        if (!a0Var.e() && L1()) {
            if (this.u.g(viewI2) >= this.u.i() || this.u.d(viewI2) < this.u.m()) {
                aVar.f2057c = aVar.f2058d ? this.u.i() : this.u.m();
            }
        }
        return true;
    }

    private boolean G2(RecyclerView.a0 a0Var, a aVar) {
        int i2;
        if (!a0Var.e() && (i2 = this.A) != -1) {
            if (i2 >= 0 && i2 < a0Var.b()) {
                aVar.f2056b = this.A;
                d dVar = this.D;
                if (dVar != null && dVar.j()) {
                    boolean z = this.D.f2075d;
                    aVar.f2058d = z;
                    if (z) {
                        aVar.f2057c = this.u.i() - this.D.f2074c;
                    } else {
                        aVar.f2057c = this.u.m() + this.D.f2074c;
                    }
                    return true;
                }
                if (this.B != Integer.MIN_VALUE) {
                    boolean z2 = this.x;
                    aVar.f2058d = z2;
                    if (z2) {
                        aVar.f2057c = this.u.i() - this.B;
                    } else {
                        aVar.f2057c = this.u.m() + this.B;
                    }
                    return true;
                }
                View viewC = C(this.A);
                if (viewC == null) {
                    if (J() > 0) {
                        aVar.f2058d = (this.A < h0(I(0))) == this.x;
                    }
                    aVar.a();
                } else {
                    if (this.u.e(viewC) > this.u.n()) {
                        aVar.a();
                        return true;
                    }
                    if (this.u.g(viewC) - this.u.m() < 0) {
                        aVar.f2057c = this.u.m();
                        aVar.f2058d = false;
                        return true;
                    }
                    if (this.u.i() - this.u.d(viewC) < 0) {
                        aVar.f2057c = this.u.i();
                        aVar.f2058d = true;
                        return true;
                    }
                    aVar.f2057c = aVar.f2058d ? this.u.d(viewC) + this.u.o() : this.u.g(viewC);
                }
                return true;
            }
            this.A = -1;
            this.B = Integer.MIN_VALUE;
        }
        return false;
    }

    private void H2(RecyclerView.v vVar, RecyclerView.a0 a0Var, a aVar) {
        if (G2(a0Var, aVar) || F2(vVar, a0Var, aVar)) {
            return;
        }
        aVar.a();
        aVar.f2056b = this.y ? a0Var.b() - 1 : 0;
    }

    private void I2(int i2, int i3, boolean z, RecyclerView.a0 a0Var) {
        int iM;
        this.t.m = z2();
        this.t.f2069f = i2;
        int[] iArr = this.H;
        iArr[0] = 0;
        iArr[1] = 0;
        M1(a0Var, iArr);
        int iMax = Math.max(0, this.H[0]);
        int iMax2 = Math.max(0, this.H[1]);
        boolean z2 = i2 == 1;
        c cVar = this.t;
        int i4 = z2 ? iMax2 : iMax;
        cVar.f2071h = i4;
        if (!z2) {
            iMax = iMax2;
        }
        cVar.f2072i = iMax;
        if (z2) {
            cVar.f2071h = i4 + this.u.j();
            View viewM2 = m2();
            c cVar2 = this.t;
            cVar2.f2068e = this.x ? -1 : 1;
            int iH0 = h0(viewM2);
            c cVar3 = this.t;
            cVar2.f2067d = iH0 + cVar3.f2068e;
            cVar3.f2065b = this.u.d(viewM2);
            iM = this.u.d(viewM2) - this.u.i();
        } else {
            View viewN2 = n2();
            this.t.f2071h += this.u.m();
            c cVar4 = this.t;
            cVar4.f2068e = this.x ? 1 : -1;
            int iH1 = h0(viewN2);
            c cVar5 = this.t;
            cVar4.f2067d = iH1 + cVar5.f2068e;
            cVar5.f2065b = this.u.g(viewN2);
            iM = (-this.u.g(viewN2)) + this.u.m();
        }
        c cVar6 = this.t;
        cVar6.f2066c = i3;
        if (z) {
            cVar6.f2066c = i3 - iM;
        }
        cVar6.f2070g = iM;
    }

    private void J2(int i2, int i3) {
        this.t.f2066c = this.u.i() - i3;
        c cVar = this.t;
        cVar.f2068e = this.x ? -1 : 1;
        cVar.f2067d = i2;
        cVar.f2069f = 1;
        cVar.f2065b = i3;
        cVar.f2070g = Integer.MIN_VALUE;
    }

    private void K2(a aVar) {
        J2(aVar.f2056b, aVar.f2057c);
    }

    private void L2(int i2, int i3) {
        this.t.f2066c = i3 - this.u.m();
        c cVar = this.t;
        cVar.f2067d = i2;
        cVar.f2068e = this.x ? 1 : -1;
        cVar.f2069f = -1;
        cVar.f2065b = i3;
        cVar.f2070g = Integer.MIN_VALUE;
    }

    private void M2(a aVar) {
        L2(aVar.f2056b, aVar.f2057c);
    }

    private int O1(RecyclerView.a0 a0Var) {
        if (J() == 0) {
            return 0;
        }
        T1();
        return q.a(a0Var, this.u, Y1(!this.z, true), X1(!this.z, true), this, this.z);
    }

    private int P1(RecyclerView.a0 a0Var) {
        if (J() == 0) {
            return 0;
        }
        T1();
        return q.b(a0Var, this.u, Y1(!this.z, true), X1(!this.z, true), this, this.z, this.x);
    }

    private int Q1(RecyclerView.a0 a0Var) {
        if (J() == 0) {
            return 0;
        }
        T1();
        return q.c(a0Var, this.u, Y1(!this.z, true), X1(!this.z, true), this, this.z);
    }

    private View V1() {
        return d2(0, J());
    }

    private View W1(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return h2(vVar, a0Var, 0, J(), a0Var.b());
    }

    private View a2() {
        return d2(J() - 1, -1);
    }

    private View b2(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return h2(vVar, a0Var, J() - 1, -1, a0Var.b());
    }

    private View f2() {
        return this.x ? V1() : a2();
    }

    private View g2() {
        return this.x ? a2() : V1();
    }

    private View i2(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return this.x ? W1(vVar, a0Var) : b2(vVar, a0Var);
    }

    private View j2(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return this.x ? b2(vVar, a0Var) : W1(vVar, a0Var);
    }

    private int k2(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var, boolean z) {
        int i3;
        int i4 = this.u.i() - i2;
        if (i4 <= 0) {
            return 0;
        }
        int i5 = -B2(-i4, vVar, a0Var);
        int i6 = i2 + i5;
        if (!z || (i3 = this.u.i() - i6) <= 0) {
            return i5;
        }
        this.u.r(i3);
        return i3 + i5;
    }

    private int l2(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var, boolean z) {
        int iM;
        int iM2 = i2 - this.u.m();
        if (iM2 <= 0) {
            return 0;
        }
        int i3 = -B2(iM2, vVar, a0Var);
        int i4 = i2 + i3;
        if (!z || (iM = i4 - this.u.m()) <= 0) {
            return i3;
        }
        this.u.r(-iM);
        return i3 - iM;
    }

    private View m2() {
        return I(this.x ? 0 : J() - 1);
    }

    private View n2() {
        return I(this.x ? J() - 1 : 0);
    }

    private void t2(RecyclerView.v vVar, RecyclerView.a0 a0Var, int i2, int i3) {
        if (!a0Var.g() || J() == 0 || a0Var.e() || !L1()) {
            return;
        }
        List<RecyclerView.d0> listK = vVar.k();
        int size = listK.size();
        int iH0 = h0(I(0));
        int iE = 0;
        int iE2 = 0;
        for (int i4 = 0; i4 < size; i4++) {
            RecyclerView.d0 d0Var = listK.get(i4);
            if (!d0Var.v()) {
                if (((d0Var.m() < iH0) != this.x ? (byte) -1 : (byte) 1) == -1) {
                    iE += this.u.e(d0Var.f2104b);
                } else {
                    iE2 += this.u.e(d0Var.f2104b);
                }
            }
        }
        this.t.l = listK;
        if (iE > 0) {
            L2(h0(n2()), i2);
            c cVar = this.t;
            cVar.f2071h = iE;
            cVar.f2066c = 0;
            cVar.a();
            U1(vVar, this.t, a0Var, false);
        }
        if (iE2 > 0) {
            J2(h0(m2()), i3);
            c cVar2 = this.t;
            cVar2.f2071h = iE2;
            cVar2.f2066c = 0;
            cVar2.a();
            U1(vVar, this.t, a0Var, false);
        }
        this.t.l = null;
    }

    private void v2(RecyclerView.v vVar, c cVar) {
        if (!cVar.f2064a || cVar.m) {
            return;
        }
        int i2 = cVar.f2070g;
        int i3 = cVar.f2072i;
        if (cVar.f2069f == -1) {
            x2(vVar, i2, i3);
        } else {
            y2(vVar, i2, i3);
        }
    }

    private void w2(RecyclerView.v vVar, int i2, int i3) {
        if (i2 == i3) {
            return;
        }
        if (i3 <= i2) {
            while (i2 > i3) {
                n1(i2, vVar);
                i2--;
            }
        } else {
            for (int i4 = i3 - 1; i4 >= i2; i4--) {
                n1(i4, vVar);
            }
        }
    }

    private void x2(RecyclerView.v vVar, int i2, int i3) {
        int iJ = J();
        if (i2 < 0) {
            return;
        }
        int iH = (this.u.h() - i2) + i3;
        if (this.x) {
            for (int i4 = 0; i4 < iJ; i4++) {
                View viewI = I(i4);
                if (this.u.g(viewI) < iH || this.u.q(viewI) < iH) {
                    w2(vVar, 0, i4);
                    return;
                }
            }
            return;
        }
        int i5 = iJ - 1;
        for (int i6 = i5; i6 >= 0; i6--) {
            View viewI2 = I(i6);
            if (this.u.g(viewI2) < iH || this.u.q(viewI2) < iH) {
                w2(vVar, i5, i6);
                return;
            }
        }
    }

    private void y2(RecyclerView.v vVar, int i2, int i3) {
        if (i2 < 0) {
            return;
        }
        int i4 = i2 - i3;
        int iJ = J();
        if (!this.x) {
            for (int i5 = 0; i5 < iJ; i5++) {
                View viewI = I(i5);
                if (this.u.d(viewI) > i4 || this.u.p(viewI) > i4) {
                    w2(vVar, 0, i5);
                    return;
                }
            }
            return;
        }
        int i6 = iJ - 1;
        for (int i7 = i6; i7 >= 0; i7--) {
            View viewI2 = I(i7);
            if (this.u.d(viewI2) > i4 || this.u.p(viewI2) > i4) {
                w2(vVar, i6, i7);
                return;
            }
        }
    }

    int B2(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        if (J() == 0 || i2 == 0) {
            return 0;
        }
        T1();
        this.t.f2064a = true;
        int i3 = i2 > 0 ? 1 : -1;
        int iAbs = Math.abs(i2);
        I2(i3, iAbs, true, a0Var);
        c cVar = this.t;
        int iU1 = cVar.f2070g + U1(vVar, cVar, a0Var, false);
        if (iU1 < 0) {
            return 0;
        }
        if (iAbs > iU1) {
            i2 = i3 * iU1;
        }
        this.u.r(-i2);
        this.t.k = i2;
        return i2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public View C(int i2) {
        int iJ = J();
        if (iJ == 0) {
            return null;
        }
        int iH0 = i2 - h0(I(0));
        if (iH0 >= 0 && iH0 < iJ) {
            View viewI = I(iH0);
            if (h0(viewI) == i2) {
                return viewI;
            }
        }
        return super.C(i2);
    }

    public void C2(int i2) {
        if (i2 != 0 && i2 != 1) {
            throw new IllegalArgumentException("invalid orientation:" + i2);
        }
        g(null);
        if (i2 != this.s || this.u == null) {
            n nVarB = n.b(this, i2);
            this.u = nVarB;
            this.E.f2055a = nVarB;
            this.s = i2;
            t1();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public RecyclerView.p D() {
        return new RecyclerView.p(-2, -2);
    }

    public void D2(boolean z) {
        g(null);
        if (z == this.w) {
            return;
        }
        this.w = z;
        t1();
    }

    public void E2(boolean z) {
        g(null);
        if (this.y == z) {
            return;
        }
        this.y = z;
        t1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    boolean G1() {
        return (X() == 1073741824 || p0() == 1073741824 || !q0()) ? false : true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void I0(RecyclerView recyclerView, RecyclerView.v vVar) {
        super.I0(recyclerView, vVar);
        if (this.C) {
            k1(vVar);
            vVar.c();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void I1(RecyclerView recyclerView, RecyclerView.a0 a0Var, int i2) {
        k kVar = new k(recyclerView.getContext());
        kVar.p(i2);
        J1(kVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public View J0(View view, int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        int iR1;
        A2();
        if (J() == 0 || (iR1 = R1(i2)) == Integer.MIN_VALUE) {
            return null;
        }
        T1();
        I2(iR1, (int) (this.u.n() * 0.33333334f), false, a0Var);
        c cVar = this.t;
        cVar.f2070g = Integer.MIN_VALUE;
        cVar.f2064a = false;
        U1(vVar, cVar, a0Var, true);
        View viewG2 = iR1 == -1 ? g2() : f2();
        View viewN2 = iR1 == -1 ? n2() : m2();
        if (!viewN2.hasFocusable()) {
            return viewG2;
        }
        if (viewG2 == null) {
            return null;
        }
        return viewN2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void K0(AccessibilityEvent accessibilityEvent) {
        super.K0(accessibilityEvent);
        if (J() > 0) {
            accessibilityEvent.setFromIndex(Z1());
            accessibilityEvent.setToIndex(c2());
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean L1() {
        return this.D == null && this.v == this.y;
    }

    protected void M1(RecyclerView.a0 a0Var, int[] iArr) {
        int i2;
        int iO2 = o2(a0Var);
        if (this.t.f2069f == -1) {
            i2 = 0;
        } else {
            i2 = iO2;
            iO2 = 0;
        }
        iArr[0] = iO2;
        iArr[1] = i2;
    }

    void N1(RecyclerView.a0 a0Var, c cVar, RecyclerView.o.c cVar2) {
        int i2 = cVar.f2067d;
        if (i2 < 0 || i2 >= a0Var.b()) {
            return;
        }
        cVar2.a(i2, Math.max(0, cVar.f2070g));
    }

    int R1(int i2) {
        if (i2 == 1) {
            return (this.s != 1 && q2()) ? 1 : -1;
        }
        if (i2 == 2) {
            return (this.s != 1 && q2()) ? -1 : 1;
        }
        if (i2 == 17) {
            return this.s == 0 ? -1 : Integer.MIN_VALUE;
        }
        if (i2 == 33) {
            return this.s == 1 ? -1 : Integer.MIN_VALUE;
        }
        if (i2 != 66) {
            return (i2 == 130 && this.s == 1) ? 1 : Integer.MIN_VALUE;
        }
        return this.s == 0 ? 1 : Integer.MIN_VALUE;
    }

    c S1() {
        return new c();
    }

    void T1() {
        if (this.t == null) {
            this.t = S1();
        }
    }

    int U1(RecyclerView.v vVar, c cVar, RecyclerView.a0 a0Var, boolean z) {
        int i2 = cVar.f2066c;
        int i3 = cVar.f2070g;
        if (i3 != Integer.MIN_VALUE) {
            if (i2 < 0) {
                cVar.f2070g = i3 + i2;
            }
            v2(vVar, cVar);
        }
        int i4 = cVar.f2066c + cVar.f2071h;
        b bVar = this.F;
        while (true) {
            if ((!cVar.m && i4 <= 0) || !cVar.c(a0Var)) {
                break;
            }
            bVar.a();
            s2(vVar, a0Var, cVar, bVar);
            if (!bVar.f2061b) {
                cVar.f2065b += bVar.f2060a * cVar.f2069f;
                if (!bVar.f2062c || cVar.l != null || !a0Var.e()) {
                    int i5 = cVar.f2066c;
                    int i6 = bVar.f2060a;
                    cVar.f2066c = i5 - i6;
                    i4 -= i6;
                }
                int i7 = cVar.f2070g;
                if (i7 != Integer.MIN_VALUE) {
                    int i8 = i7 + bVar.f2060a;
                    cVar.f2070g = i8;
                    int i9 = cVar.f2066c;
                    if (i9 < 0) {
                        cVar.f2070g = i8 + i9;
                    }
                    v2(vVar, cVar);
                }
                if (z && bVar.f2063d) {
                    break;
                }
            } else {
                break;
            }
        }
        return i2 - cVar.f2066c;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void X0(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        int i2;
        int i3;
        int i4;
        int i5;
        int iK2;
        int i6;
        View viewC;
        int iG;
        int i7;
        int i8 = -1;
        if (!(this.D == null && this.A == -1) && a0Var.b() == 0) {
            k1(vVar);
            return;
        }
        d dVar = this.D;
        if (dVar != null && dVar.j()) {
            this.A = this.D.f2073b;
        }
        T1();
        this.t.f2064a = false;
        A2();
        View viewV = V();
        a aVar = this.E;
        if (!aVar.f2059e || this.A != -1 || this.D != null) {
            aVar.e();
            a aVar2 = this.E;
            aVar2.f2058d = this.x ^ this.y;
            H2(vVar, a0Var, aVar2);
            this.E.f2059e = true;
        } else if (viewV != null && (this.u.g(viewV) >= this.u.i() || this.u.d(viewV) <= this.u.m())) {
            this.E.c(viewV, h0(viewV));
        }
        c cVar = this.t;
        cVar.f2069f = cVar.k >= 0 ? 1 : -1;
        int[] iArr = this.H;
        iArr[0] = 0;
        iArr[1] = 0;
        M1(a0Var, iArr);
        int iMax = Math.max(0, this.H[0]) + this.u.m();
        int iMax2 = Math.max(0, this.H[1]) + this.u.j();
        if (a0Var.e() && (i6 = this.A) != -1 && this.B != Integer.MIN_VALUE && (viewC = C(i6)) != null) {
            if (this.x) {
                i7 = this.u.i() - this.u.d(viewC);
                iG = this.B;
            } else {
                iG = this.u.g(viewC) - this.u.m();
                i7 = this.B;
            }
            int i9 = i7 - iG;
            if (i9 > 0) {
                iMax += i9;
            } else {
                iMax2 -= i9;
            }
        }
        a aVar3 = this.E;
        if (!aVar3.f2058d ? !this.x : this.x) {
            i8 = 1;
        }
        u2(vVar, a0Var, aVar3, i8);
        w(vVar);
        this.t.m = z2();
        this.t.j = a0Var.e();
        this.t.f2072i = 0;
        a aVar4 = this.E;
        if (aVar4.f2058d) {
            M2(aVar4);
            c cVar2 = this.t;
            cVar2.f2071h = iMax;
            U1(vVar, cVar2, a0Var, false);
            c cVar3 = this.t;
            i3 = cVar3.f2065b;
            int i10 = cVar3.f2067d;
            int i11 = cVar3.f2066c;
            if (i11 > 0) {
                iMax2 += i11;
            }
            K2(this.E);
            c cVar4 = this.t;
            cVar4.f2071h = iMax2;
            cVar4.f2067d += cVar4.f2068e;
            U1(vVar, cVar4, a0Var, false);
            c cVar5 = this.t;
            i2 = cVar5.f2065b;
            int i12 = cVar5.f2066c;
            if (i12 > 0) {
                L2(i10, i3);
                c cVar6 = this.t;
                cVar6.f2071h = i12;
                U1(vVar, cVar6, a0Var, false);
                i3 = this.t.f2065b;
            }
        } else {
            K2(aVar4);
            c cVar7 = this.t;
            cVar7.f2071h = iMax2;
            U1(vVar, cVar7, a0Var, false);
            c cVar8 = this.t;
            i2 = cVar8.f2065b;
            int i13 = cVar8.f2067d;
            int i14 = cVar8.f2066c;
            if (i14 > 0) {
                iMax += i14;
            }
            M2(this.E);
            c cVar9 = this.t;
            cVar9.f2071h = iMax;
            cVar9.f2067d += cVar9.f2068e;
            U1(vVar, cVar9, a0Var, false);
            c cVar10 = this.t;
            i3 = cVar10.f2065b;
            int i15 = cVar10.f2066c;
            if (i15 > 0) {
                J2(i13, i2);
                c cVar11 = this.t;
                cVar11.f2071h = i15;
                U1(vVar, cVar11, a0Var, false);
                i2 = this.t.f2065b;
            }
        }
        if (J() > 0) {
            if (this.x ^ this.y) {
                int iK3 = k2(i2, vVar, a0Var, true);
                i4 = i3 + iK3;
                i5 = i2 + iK3;
                iK2 = l2(i4, vVar, a0Var, false);
            } else {
                int iL2 = l2(i3, vVar, a0Var, true);
                i4 = i3 + iL2;
                i5 = i2 + iL2;
                iK2 = k2(i5, vVar, a0Var, false);
            }
            i3 = i4 + iK2;
            i2 = i5 + iK2;
        }
        t2(vVar, a0Var, i3, i2);
        if (a0Var.e()) {
            this.E.e();
        } else {
            this.u.s();
        }
        this.v = this.y;
    }

    View X1(boolean z, boolean z2) {
        return this.x ? e2(0, J(), z, z2) : e2(J() - 1, -1, z, z2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void Y0(RecyclerView.a0 a0Var) {
        super.Y0(a0Var);
        this.D = null;
        this.A = -1;
        this.B = Integer.MIN_VALUE;
        this.E.e();
    }

    View Y1(boolean z, boolean z2) {
        return this.x ? e2(J() - 1, -1, z, z2) : e2(0, J(), z, z2);
    }

    public int Z1() {
        View viewE2 = e2(0, J(), false, true);
        if (viewE2 == null) {
            return -1;
        }
        return h0(viewE2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.z.b
    public PointF a(int i2) {
        if (J() == 0) {
            return null;
        }
        int i3 = (i2 < h0(I(0))) != this.x ? -1 : 1;
        return this.s == 0 ? new PointF(i3, 0.0f) : new PointF(0.0f, i3);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void c1(Parcelable parcelable) {
        if (parcelable instanceof d) {
            this.D = (d) parcelable;
            t1();
        }
    }

    public int c2() {
        View viewE2 = e2(J() - 1, -1, false, true);
        if (viewE2 == null) {
            return -1;
        }
        return h0(viewE2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public Parcelable d1() {
        if (this.D != null) {
            return new d(this.D);
        }
        d dVar = new d();
        if (J() > 0) {
            T1();
            boolean z = this.v ^ this.x;
            dVar.f2075d = z;
            if (z) {
                View viewM2 = m2();
                dVar.f2074c = this.u.i() - this.u.d(viewM2);
                dVar.f2073b = h0(viewM2);
            } else {
                View viewN2 = n2();
                dVar.f2073b = h0(viewN2);
                dVar.f2074c = this.u.g(viewN2) - this.u.m();
            }
        } else {
            dVar.k();
        }
        return dVar;
    }

    View d2(int i2, int i3) {
        byte b2;
        int i4;
        int i5;
        T1();
        if (i3 > i2) {
            b2 = 1;
        } else {
            b2 = i3 < i2 ? (byte) -1 : (byte) 0;
        }
        if (b2 == 0) {
            return I(i2);
        }
        if (this.u.g(I(i2)) < this.u.m()) {
            i4 = 16644;
            i5 = 16388;
        } else {
            i4 = 4161;
            i5 = 4097;
        }
        return this.s == 0 ? this.f2131e.a(i2, i3, i4, i5) : this.f2132f.a(i2, i3, i4, i5);
    }

    View e2(int i2, int i3, boolean z, boolean z2) {
        T1();
        int i4 = z ? 24579 : 320;
        int i5 = z2 ? 320 : 0;
        return this.s == 0 ? this.f2131e.a(i2, i3, i4, i5) : this.f2132f.a(i2, i3, i4, i5);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void g(String str) {
        if (this.D == null) {
            super.g(str);
        }
    }

    View h2(RecyclerView.v vVar, RecyclerView.a0 a0Var, int i2, int i3, int i4) {
        T1();
        int iM = this.u.m();
        int i5 = this.u.i();
        int i6 = i3 > i2 ? 1 : -1;
        View view = null;
        View view2 = null;
        while (i2 != i3) {
            View viewI = I(i2);
            int iH0 = h0(viewI);
            if (iH0 >= 0 && iH0 < i4) {
                if (((RecyclerView.p) viewI.getLayoutParams()).c()) {
                    if (view2 == null) {
                        view2 = viewI;
                    }
                } else {
                    if (this.u.g(viewI) < i5 && this.u.d(viewI) >= iM) {
                        return viewI;
                    }
                    if (view == null) {
                        view = viewI;
                    }
                }
            }
            i2 += i6;
        }
        return view != null ? view : view2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean k() {
        return this.s == 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean l() {
        return this.s == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void o(int i2, int i3, RecyclerView.a0 a0Var, RecyclerView.o.c cVar) {
        if (this.s != 0) {
            i2 = i3;
        }
        if (J() == 0 || i2 == 0) {
            return;
        }
        T1();
        I2(i2 > 0 ? 1 : -1, Math.abs(i2), true, a0Var);
        N1(a0Var, this.t, cVar);
    }

    @Deprecated
    protected int o2(RecyclerView.a0 a0Var) {
        if (a0Var.d()) {
            return this.u.n();
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void p(int i2, RecyclerView.o.c cVar) {
        boolean z;
        int i3;
        d dVar = this.D;
        if (dVar == null || !dVar.j()) {
            A2();
            z = this.x;
            i3 = this.A;
            if (i3 == -1) {
                i3 = z ? i2 - 1 : 0;
            }
        } else {
            d dVar2 = this.D;
            z = dVar2.f2075d;
            i3 = dVar2.f2073b;
        }
        int i4 = z ? -1 : 1;
        for (int i5 = 0; i5 < this.G && i3 >= 0 && i3 < i2; i5++) {
            cVar.a(i3, 0);
            i3 += i4;
        }
    }

    public int p2() {
        return this.s;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int q(RecyclerView.a0 a0Var) {
        return O1(a0Var);
    }

    protected boolean q2() {
        return Z() == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int r(RecyclerView.a0 a0Var) {
        return P1(a0Var);
    }

    public boolean r2() {
        return this.z;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int s(RecyclerView.a0 a0Var) {
        return Q1(a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean s0() {
        return true;
    }

    void s2(RecyclerView.v vVar, RecyclerView.a0 a0Var, c cVar, b bVar) {
        int i2;
        int i3;
        int i4;
        int iE0;
        int iF;
        View viewD = cVar.d(vVar);
        if (viewD == null) {
            bVar.f2061b = true;
            return;
        }
        RecyclerView.p pVar = (RecyclerView.p) viewD.getLayoutParams();
        if (cVar.l == null) {
            if (this.x == (cVar.f2069f == -1)) {
                d(viewD);
            } else {
                e(viewD, 0);
            }
        } else {
            if (this.x == (cVar.f2069f == -1)) {
                b(viewD);
            } else {
                c(viewD, 0);
            }
        }
        A0(viewD, 0, 0);
        bVar.f2060a = this.u.e(viewD);
        if (this.s == 1) {
            if (q2()) {
                iF = o0() - f0();
                iE0 = iF - this.u.f(viewD);
            } else {
                iE0 = e0();
                iF = this.u.f(viewD) + iE0;
            }
            if (cVar.f2069f == -1) {
                int i5 = cVar.f2065b;
                i4 = i5;
                i3 = iF;
                i2 = i5 - bVar.f2060a;
            } else {
                int i6 = cVar.f2065b;
                i2 = i6;
                i3 = iF;
                i4 = bVar.f2060a + i6;
            }
        } else {
            int iG0 = g0();
            int iF2 = this.u.f(viewD) + iG0;
            if (cVar.f2069f == -1) {
                int i7 = cVar.f2065b;
                i3 = i7;
                i2 = iG0;
                i4 = iF2;
                iE0 = i7 - bVar.f2060a;
            } else {
                int i8 = cVar.f2065b;
                i2 = iG0;
                i3 = bVar.f2060a + i8;
                i4 = iF2;
                iE0 = i8;
            }
        }
        z0(viewD, iE0, i2, i3, i4);
        if (pVar.c() || pVar.b()) {
            bVar.f2062c = true;
        }
        bVar.f2063d = viewD.hasFocusable();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int t(RecyclerView.a0 a0Var) {
        return O1(a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int u(RecyclerView.a0 a0Var) {
        return P1(a0Var);
    }

    void u2(RecyclerView.v vVar, RecyclerView.a0 a0Var, a aVar, int i2) {
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int v(RecyclerView.a0 a0Var) {
        return Q1(a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int w1(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        if (this.s == 1) {
            return 0;
        }
        return B2(i2, vVar, a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void x1(int i2) {
        this.A = i2;
        this.B = Integer.MIN_VALUE;
        d dVar = this.D;
        if (dVar != null) {
            dVar.k();
        }
        t1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int y1(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        if (this.s == 0) {
            return 0;
        }
        return B2(i2, vVar, a0Var);
    }

    boolean z2() {
        return this.u.k() == 0 && this.u.h() == 0;
    }

    public LinearLayoutManager(Context context, int i2, boolean z) {
        this.s = 1;
        this.w = false;
        this.x = false;
        this.y = false;
        this.z = true;
        this.A = -1;
        this.B = Integer.MIN_VALUE;
        this.D = null;
        this.E = new a();
        this.F = new b();
        this.G = 2;
        this.H = new int[2];
        C2(i2);
        D2(z);
    }

    public LinearLayoutManager(Context context, AttributeSet attributeSet, int i2, int i3) {
        this.s = 1;
        this.w = false;
        this.x = false;
        this.y = false;
        this.z = true;
        this.A = -1;
        this.B = Integer.MIN_VALUE;
        this.D = null;
        this.E = new a();
        this.F = new b();
        this.G = 2;
        this.H = new int[2];
        RecyclerView.o.d dVarI0 = RecyclerView.o.i0(context, attributeSet, i2, i3);
        C2(dVarI0.f2138a);
        D2(dVarI0.f2140c);
        E2(dVarI0.f2141d);
    }
}
