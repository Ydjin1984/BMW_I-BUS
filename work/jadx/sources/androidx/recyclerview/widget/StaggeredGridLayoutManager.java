package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class StaggeredGridLayoutManager extends RecyclerView.o implements RecyclerView.z.b {
    private BitSet B;
    private boolean G;
    private boolean H;
    private e I;
    private int J;
    private int[] O;
    f[] t;
    n u;
    n v;
    private int w;
    private int x;
    private final j y;
    private int s = -1;
    boolean z = false;
    boolean A = false;
    int C = -1;
    int D = Integer.MIN_VALUE;
    d E = new d();
    private int F = 2;
    private final Rect K = new Rect();
    private final b L = new b();
    private boolean M = false;
    private boolean N = true;
    private final Runnable P = new a();

    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            StaggeredGridLayoutManager.this.S1();
        }
    }

    class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2179a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2180b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f2181c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        boolean f2182d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        boolean f2183e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int[] f2184f;

        b() {
            c();
        }

        void a() {
            this.f2180b = this.f2181c ? StaggeredGridLayoutManager.this.u.i() : StaggeredGridLayoutManager.this.u.m();
        }

        void b(int i2) {
            if (this.f2181c) {
                this.f2180b = StaggeredGridLayoutManager.this.u.i() - i2;
            } else {
                this.f2180b = StaggeredGridLayoutManager.this.u.m() + i2;
            }
        }

        void c() {
            this.f2179a = -1;
            this.f2180b = Integer.MIN_VALUE;
            this.f2181c = false;
            this.f2182d = false;
            this.f2183e = false;
            int[] iArr = this.f2184f;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
        }

        void d(f[] fVarArr) {
            int length = fVarArr.length;
            int[] iArr = this.f2184f;
            if (iArr == null || iArr.length < length) {
                this.f2184f = new int[StaggeredGridLayoutManager.this.t.length];
            }
            for (int i2 = 0; i2 < length; i2++) {
                this.f2184f[i2] = fVarArr[i2].p(Integer.MIN_VALUE);
            }
        }
    }

    public static class c extends RecyclerView.p {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        f f2186e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        boolean f2187f;

        public c(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public final int e() {
            f fVar = this.f2186e;
            if (fVar == null) {
                return -1;
            }
            return fVar.f2206e;
        }

        public boolean f() {
            return this.f2187f;
        }

        public c(int i2, int i3) {
            super(i2, i3);
        }

        public c(ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
        }

        public c(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }

    @SuppressLint({"BanParcelableUsage"})
    public static class e implements Parcelable {
        public static final Parcelable.Creator<e> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2194b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2195c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2196d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int[] f2197e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f2198f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int[] f2199g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        List<d.a> f2200h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        boolean f2201i;
        boolean j;
        boolean k;

        static class a implements Parcelable.Creator<e> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public e createFromParcel(Parcel parcel) {
                return new e(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public e[] newArray(int i2) {
                return new e[i2];
            }
        }

        public e() {
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        void j() {
            this.f2197e = null;
            this.f2196d = 0;
            this.f2194b = -1;
            this.f2195c = -1;
        }

        void k() {
            this.f2197e = null;
            this.f2196d = 0;
            this.f2198f = 0;
            this.f2199g = null;
            this.f2200h = null;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            parcel.writeInt(this.f2194b);
            parcel.writeInt(this.f2195c);
            parcel.writeInt(this.f2196d);
            if (this.f2196d > 0) {
                parcel.writeIntArray(this.f2197e);
            }
            parcel.writeInt(this.f2198f);
            if (this.f2198f > 0) {
                parcel.writeIntArray(this.f2199g);
            }
            parcel.writeInt(this.f2201i ? 1 : 0);
            parcel.writeInt(this.j ? 1 : 0);
            parcel.writeInt(this.k ? 1 : 0);
            parcel.writeList(this.f2200h);
        }

        e(Parcel parcel) {
            this.f2194b = parcel.readInt();
            this.f2195c = parcel.readInt();
            int i2 = parcel.readInt();
            this.f2196d = i2;
            if (i2 > 0) {
                int[] iArr = new int[i2];
                this.f2197e = iArr;
                parcel.readIntArray(iArr);
            }
            int i3 = parcel.readInt();
            this.f2198f = i3;
            if (i3 > 0) {
                int[] iArr2 = new int[i3];
                this.f2199g = iArr2;
                parcel.readIntArray(iArr2);
            }
            this.f2201i = parcel.readInt() == 1;
            this.j = parcel.readInt() == 1;
            this.k = parcel.readInt() == 1;
            this.f2200h = parcel.readArrayList(d.a.class.getClassLoader());
        }

        public e(e eVar) {
            this.f2196d = eVar.f2196d;
            this.f2194b = eVar.f2194b;
            this.f2195c = eVar.f2195c;
            this.f2197e = eVar.f2197e;
            this.f2198f = eVar.f2198f;
            this.f2199g = eVar.f2199g;
            this.f2201i = eVar.f2201i;
            this.j = eVar.j;
            this.k = eVar.k;
            this.f2200h = eVar.f2200h;
        }
    }

    class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        ArrayList<View> f2202a = new ArrayList<>();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2203b = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2204c = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2205d = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final int f2206e;

        f(int i2) {
            this.f2206e = i2;
        }

        void a(View view) {
            c cVarN = n(view);
            cVarN.f2186e = this;
            this.f2202a.add(view);
            this.f2204c = Integer.MIN_VALUE;
            if (this.f2202a.size() == 1) {
                this.f2203b = Integer.MIN_VALUE;
            }
            if (cVarN.c() || cVarN.b()) {
                this.f2205d += StaggeredGridLayoutManager.this.u.e(view);
            }
        }

        void b(boolean z, int i2) {
            int iL = z ? l(Integer.MIN_VALUE) : p(Integer.MIN_VALUE);
            e();
            if (iL == Integer.MIN_VALUE) {
                return;
            }
            if (!z || iL >= StaggeredGridLayoutManager.this.u.i()) {
                if (z || iL <= StaggeredGridLayoutManager.this.u.m()) {
                    if (i2 != Integer.MIN_VALUE) {
                        iL += i2;
                    }
                    this.f2204c = iL;
                    this.f2203b = iL;
                }
            }
        }

        void c() {
            d.a aVarF;
            ArrayList<View> arrayList = this.f2202a;
            View view = arrayList.get(arrayList.size() - 1);
            c cVarN = n(view);
            this.f2204c = StaggeredGridLayoutManager.this.u.d(view);
            if (cVarN.f2187f && (aVarF = StaggeredGridLayoutManager.this.E.f(cVarN.a())) != null && aVarF.f2191c == 1) {
                this.f2204c += aVarF.j(this.f2206e);
            }
        }

        void d() {
            d.a aVarF;
            View view = this.f2202a.get(0);
            c cVarN = n(view);
            this.f2203b = StaggeredGridLayoutManager.this.u.g(view);
            if (cVarN.f2187f && (aVarF = StaggeredGridLayoutManager.this.E.f(cVarN.a())) != null && aVarF.f2191c == -1) {
                this.f2203b -= aVarF.j(this.f2206e);
            }
        }

        void e() {
            this.f2202a.clear();
            q();
            this.f2205d = 0;
        }

        public int f() {
            return StaggeredGridLayoutManager.this.z ? i(this.f2202a.size() - 1, -1, true) : i(0, this.f2202a.size(), true);
        }

        public int g() {
            return StaggeredGridLayoutManager.this.z ? i(0, this.f2202a.size(), true) : i(this.f2202a.size() - 1, -1, true);
        }

        int h(int i2, int i3, boolean z, boolean z2, boolean z3) {
            int iM = StaggeredGridLayoutManager.this.u.m();
            int i4 = StaggeredGridLayoutManager.this.u.i();
            int i5 = i3 > i2 ? 1 : -1;
            while (i2 != i3) {
                View view = this.f2202a.get(i2);
                int iG = StaggeredGridLayoutManager.this.u.g(view);
                int iD = StaggeredGridLayoutManager.this.u.d(view);
                boolean z4 = false;
                boolean z5 = !z3 ? iG >= i4 : iG > i4;
                if (!z3 ? iD > iM : iD >= iM) {
                    z4 = true;
                }
                if (z5 && z4) {
                    if (z && z2) {
                        if (iG >= iM && iD <= i4) {
                            return StaggeredGridLayoutManager.this.h0(view);
                        }
                    } else {
                        if (z2) {
                            return StaggeredGridLayoutManager.this.h0(view);
                        }
                        if (iG < iM || iD > i4) {
                            return StaggeredGridLayoutManager.this.h0(view);
                        }
                    }
                }
                i2 += i5;
            }
            return -1;
        }

        int i(int i2, int i3, boolean z) {
            return h(i2, i3, false, false, z);
        }

        public int j() {
            return this.f2205d;
        }

        int k() {
            int i2 = this.f2204c;
            if (i2 != Integer.MIN_VALUE) {
                return i2;
            }
            c();
            return this.f2204c;
        }

        int l(int i2) {
            int i3 = this.f2204c;
            if (i3 != Integer.MIN_VALUE) {
                return i3;
            }
            if (this.f2202a.size() == 0) {
                return i2;
            }
            c();
            return this.f2204c;
        }

        public View m(int i2, int i3) {
            View view = null;
            if (i3 != -1) {
                int size = this.f2202a.size() - 1;
                while (size >= 0) {
                    View view2 = this.f2202a.get(size);
                    StaggeredGridLayoutManager staggeredGridLayoutManager = StaggeredGridLayoutManager.this;
                    if (staggeredGridLayoutManager.z && staggeredGridLayoutManager.h0(view2) >= i2) {
                        break;
                    }
                    StaggeredGridLayoutManager staggeredGridLayoutManager2 = StaggeredGridLayoutManager.this;
                    if ((!staggeredGridLayoutManager2.z && staggeredGridLayoutManager2.h0(view2) <= i2) || !view2.hasFocusable()) {
                        break;
                    }
                    size--;
                    view = view2;
                }
            } else {
                int size2 = this.f2202a.size();
                int i4 = 0;
                while (i4 < size2) {
                    View view3 = this.f2202a.get(i4);
                    StaggeredGridLayoutManager staggeredGridLayoutManager3 = StaggeredGridLayoutManager.this;
                    if (staggeredGridLayoutManager3.z && staggeredGridLayoutManager3.h0(view3) <= i2) {
                        break;
                    }
                    StaggeredGridLayoutManager staggeredGridLayoutManager4 = StaggeredGridLayoutManager.this;
                    if ((!staggeredGridLayoutManager4.z && staggeredGridLayoutManager4.h0(view3) >= i2) || !view3.hasFocusable()) {
                        break;
                    }
                    i4++;
                    view = view3;
                }
            }
            return view;
        }

        c n(View view) {
            return (c) view.getLayoutParams();
        }

        int o() {
            int i2 = this.f2203b;
            if (i2 != Integer.MIN_VALUE) {
                return i2;
            }
            d();
            return this.f2203b;
        }

        int p(int i2) {
            int i3 = this.f2203b;
            if (i3 != Integer.MIN_VALUE) {
                return i3;
            }
            if (this.f2202a.size() == 0) {
                return i2;
            }
            d();
            return this.f2203b;
        }

        void q() {
            this.f2203b = Integer.MIN_VALUE;
            this.f2204c = Integer.MIN_VALUE;
        }

        void r(int i2) {
            int i3 = this.f2203b;
            if (i3 != Integer.MIN_VALUE) {
                this.f2203b = i3 + i2;
            }
            int i4 = this.f2204c;
            if (i4 != Integer.MIN_VALUE) {
                this.f2204c = i4 + i2;
            }
        }

        void s() {
            int size = this.f2202a.size();
            View viewRemove = this.f2202a.remove(size - 1);
            c cVarN = n(viewRemove);
            cVarN.f2186e = null;
            if (cVarN.c() || cVarN.b()) {
                this.f2205d -= StaggeredGridLayoutManager.this.u.e(viewRemove);
            }
            if (size == 1) {
                this.f2203b = Integer.MIN_VALUE;
            }
            this.f2204c = Integer.MIN_VALUE;
        }

        void t() {
            View viewRemove = this.f2202a.remove(0);
            c cVarN = n(viewRemove);
            cVarN.f2186e = null;
            if (this.f2202a.size() == 0) {
                this.f2204c = Integer.MIN_VALUE;
            }
            if (cVarN.c() || cVarN.b()) {
                this.f2205d -= StaggeredGridLayoutManager.this.u.e(viewRemove);
            }
            this.f2203b = Integer.MIN_VALUE;
        }

        void u(View view) {
            c cVarN = n(view);
            cVarN.f2186e = this;
            this.f2202a.add(0, view);
            this.f2203b = Integer.MIN_VALUE;
            if (this.f2202a.size() == 1) {
                this.f2204c = Integer.MIN_VALUE;
            }
            if (cVarN.c() || cVarN.b()) {
                this.f2205d += StaggeredGridLayoutManager.this.u.e(view);
            }
        }

        void v(int i2) {
            this.f2203b = i2;
            this.f2204c = i2;
        }
    }

    public StaggeredGridLayoutManager(Context context, AttributeSet attributeSet, int i2, int i3) {
        RecyclerView.o.d dVarI0 = RecyclerView.o.i0(context, attributeSet, i2, i3);
        H2(dVarI0.f2138a);
        J2(dVarI0.f2139b);
        I2(dVarI0.f2140c);
        this.y = new j();
        a2();
    }

    private void A2(RecyclerView.v vVar, j jVar) {
        int iMin;
        if (!jVar.f2325a || jVar.f2333i) {
            return;
        }
        if (jVar.f2326b == 0) {
            if (jVar.f2329e == -1) {
                B2(vVar, jVar.f2331g);
                return;
            } else {
                C2(vVar, jVar.f2330f);
                return;
            }
        }
        if (jVar.f2329e == -1) {
            int i2 = jVar.f2330f;
            int iM2 = i2 - m2(i2);
            B2(vVar, iM2 < 0 ? jVar.f2331g : jVar.f2331g - Math.min(iM2, jVar.f2326b));
        } else {
            int iN2 = n2(jVar.f2331g) - jVar.f2331g;
            if (iN2 < 0) {
                iMin = jVar.f2330f;
            } else {
                iMin = Math.min(iN2, jVar.f2326b) + jVar.f2330f;
            }
            C2(vVar, iMin);
        }
    }

    private void B2(RecyclerView.v vVar, int i2) {
        for (int iJ = J() - 1; iJ >= 0; iJ--) {
            View viewI = I(iJ);
            if (this.u.g(viewI) < i2 || this.u.q(viewI) < i2) {
                return;
            }
            c cVar = (c) viewI.getLayoutParams();
            if (cVar.f2187f) {
                for (int i3 = 0; i3 < this.s; i3++) {
                    if (this.t[i3].f2202a.size() == 1) {
                        return;
                    }
                }
                for (int i4 = 0; i4 < this.s; i4++) {
                    this.t[i4].s();
                }
            } else if (cVar.f2186e.f2202a.size() == 1) {
                return;
            } else {
                cVar.f2186e.s();
            }
            m1(viewI, vVar);
        }
    }

    private void C2(RecyclerView.v vVar, int i2) {
        while (J() > 0) {
            View viewI = I(0);
            if (this.u.d(viewI) > i2 || this.u.p(viewI) > i2) {
                return;
            }
            c cVar = (c) viewI.getLayoutParams();
            if (cVar.f2187f) {
                for (int i3 = 0; i3 < this.s; i3++) {
                    if (this.t[i3].f2202a.size() == 1) {
                        return;
                    }
                }
                for (int i4 = 0; i4 < this.s; i4++) {
                    this.t[i4].t();
                }
            } else if (cVar.f2186e.f2202a.size() == 1) {
                return;
            } else {
                cVar.f2186e.t();
            }
            m1(viewI, vVar);
        }
    }

    private void D2() {
        if (this.v.k() == 1073741824) {
            return;
        }
        float fMax = 0.0f;
        int iJ = J();
        for (int i2 = 0; i2 < iJ; i2++) {
            View viewI = I(i2);
            float fE = this.v.e(viewI);
            if (fE >= fMax) {
                if (((c) viewI.getLayoutParams()).f()) {
                    fE = (fE * 1.0f) / this.s;
                }
                fMax = Math.max(fMax, fE);
            }
        }
        int i3 = this.x;
        int iRound = Math.round(fMax * this.s);
        if (this.v.k() == Integer.MIN_VALUE) {
            iRound = Math.min(iRound, this.v.n());
        }
        P2(iRound);
        if (this.x == i3) {
            return;
        }
        for (int i4 = 0; i4 < iJ; i4++) {
            View viewI2 = I(i4);
            c cVar = (c) viewI2.getLayoutParams();
            if (!cVar.f2187f) {
                if (t2() && this.w == 1) {
                    int i5 = this.s;
                    int i6 = cVar.f2186e.f2206e;
                    viewI2.offsetLeftAndRight(((-((i5 - 1) - i6)) * this.x) - ((-((i5 - 1) - i6)) * i3));
                } else {
                    int i7 = cVar.f2186e.f2206e;
                    int i8 = this.x * i7;
                    int i9 = i7 * i3;
                    if (this.w == 1) {
                        viewI2.offsetLeftAndRight(i8 - i9);
                    } else {
                        viewI2.offsetTopAndBottom(i8 - i9);
                    }
                }
            }
        }
    }

    private void E2() {
        if (this.w == 1 || !t2()) {
            this.A = this.z;
        } else {
            this.A = !this.z;
        }
    }

    private void G2(int i2) {
        j jVar = this.y;
        jVar.f2329e = i2;
        jVar.f2328d = this.A != (i2 == -1) ? -1 : 1;
    }

    private void K2(int i2, int i3) {
        for (int i4 = 0; i4 < this.s; i4++) {
            if (!this.t[i4].f2202a.isEmpty()) {
                Q2(this.t[i4], i2, i3);
            }
        }
    }

    private boolean L2(RecyclerView.a0 a0Var, b bVar) {
        bVar.f2179a = this.G ? g2(a0Var.b()) : c2(a0Var.b());
        bVar.f2180b = Integer.MIN_VALUE;
        return true;
    }

    private void M1(View view) {
        for (int i2 = this.s - 1; i2 >= 0; i2--) {
            this.t[i2].a(view);
        }
    }

    private void N1(b bVar) {
        e eVar = this.I;
        int i2 = eVar.f2196d;
        if (i2 > 0) {
            if (i2 == this.s) {
                for (int i3 = 0; i3 < this.s; i3++) {
                    this.t[i3].e();
                    e eVar2 = this.I;
                    int i4 = eVar2.f2197e[i3];
                    if (i4 != Integer.MIN_VALUE) {
                        i4 += eVar2.j ? this.u.i() : this.u.m();
                    }
                    this.t[i3].v(i4);
                }
            } else {
                eVar.k();
                e eVar3 = this.I;
                eVar3.f2194b = eVar3.f2195c;
            }
        }
        e eVar4 = this.I;
        this.H = eVar4.k;
        I2(eVar4.f2201i);
        E2();
        e eVar5 = this.I;
        int i5 = eVar5.f2194b;
        if (i5 != -1) {
            this.C = i5;
            bVar.f2181c = eVar5.j;
        } else {
            bVar.f2181c = this.A;
        }
        if (eVar5.f2198f > 1) {
            d dVar = this.E;
            dVar.f2188a = eVar5.f2199g;
            dVar.f2189b = eVar5.f2200h;
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0036  */
    /* JADX WARN: Code duplicated, block: B:18:0x004d  */
    private void O2(int i2, RecyclerView.a0 a0Var) {
        int iN;
        int iN2;
        int iC;
        j jVar = this.y;
        boolean z = false;
        jVar.f2326b = 0;
        jVar.f2327c = i2;
        if (x0() && (iC = a0Var.c()) != -1) {
            if (this.A == (iC < i2)) {
                iN = this.u.n();
            } else {
                iN2 = this.u.n();
                iN = 0;
            }
            if (M()) {
                this.y.f2330f = this.u.m() - iN2;
                this.y.f2331g = this.u.i() + iN;
            } else {
                this.y.f2331g = this.u.h() + iN;
                this.y.f2330f = -iN2;
            }
            j jVar2 = this.y;
            jVar2.f2332h = false;
            jVar2.f2325a = true;
            if (this.u.k() == 0 && this.u.h() == 0) {
                z = true;
            }
            jVar2.f2333i = z;
        }
        iN = 0;
        iN2 = 0;
        if (M()) {
            this.y.f2330f = this.u.m() - iN2;
            this.y.f2331g = this.u.i() + iN;
        } else {
            this.y.f2331g = this.u.h() + iN;
            this.y.f2330f = -iN2;
        }
        j jVar3 = this.y;
        jVar3.f2332h = false;
        jVar3.f2325a = true;
        if (this.u.k() == 0) {
            z = true;
        }
        jVar3.f2333i = z;
    }

    private void Q1(View view, c cVar, j jVar) {
        if (jVar.f2329e == 1) {
            if (cVar.f2187f) {
                M1(view);
                return;
            } else {
                cVar.f2186e.a(view);
                return;
            }
        }
        if (cVar.f2187f) {
            z2(view);
        } else {
            cVar.f2186e.u(view);
        }
    }

    private void Q2(f fVar, int i2, int i3) {
        int iJ = fVar.j();
        if (i2 == -1) {
            if (fVar.o() + iJ <= i3) {
                this.B.set(fVar.f2206e, false);
            }
        } else if (fVar.k() - iJ >= i3) {
            this.B.set(fVar.f2206e, false);
        }
    }

    private int R1(int i2) {
        if (J() == 0) {
            return this.A ? 1 : -1;
        }
        return (i2 < j2()) != this.A ? -1 : 1;
    }

    private int R2(int i2, int i3, int i4) {
        if (i3 == 0 && i4 == 0) {
            return i2;
        }
        int mode = View.MeasureSpec.getMode(i2);
        return (mode == Integer.MIN_VALUE || mode == 1073741824) ? View.MeasureSpec.makeMeasureSpec(Math.max(0, (View.MeasureSpec.getSize(i2) - i3) - i4), mode) : i2;
    }

    private boolean T1(f fVar) {
        if (this.A) {
            if (fVar.k() < this.u.i()) {
                ArrayList<View> arrayList = fVar.f2202a;
                return !fVar.n(arrayList.get(arrayList.size() - 1)).f2187f;
            }
        } else if (fVar.o() > this.u.m()) {
            return !fVar.n(fVar.f2202a.get(0)).f2187f;
        }
        return false;
    }

    private int U1(RecyclerView.a0 a0Var) {
        if (J() == 0) {
            return 0;
        }
        return q.a(a0Var, this.u, e2(!this.N), d2(!this.N), this, this.N);
    }

    private int V1(RecyclerView.a0 a0Var) {
        if (J() == 0) {
            return 0;
        }
        return q.b(a0Var, this.u, e2(!this.N), d2(!this.N), this, this.N, this.A);
    }

    private int W1(RecyclerView.a0 a0Var) {
        if (J() == 0) {
            return 0;
        }
        return q.c(a0Var, this.u, e2(!this.N), d2(!this.N), this, this.N);
    }

    private int X1(int i2) {
        if (i2 == 1) {
            return (this.w != 1 && t2()) ? 1 : -1;
        }
        if (i2 == 2) {
            return (this.w != 1 && t2()) ? -1 : 1;
        }
        if (i2 == 17) {
            return this.w == 0 ? -1 : Integer.MIN_VALUE;
        }
        if (i2 == 33) {
            return this.w == 1 ? -1 : Integer.MIN_VALUE;
        }
        if (i2 != 66) {
            return (i2 == 130 && this.w == 1) ? 1 : Integer.MIN_VALUE;
        }
        return this.w == 0 ? 1 : Integer.MIN_VALUE;
    }

    private d.a Y1(int i2) {
        d.a aVar = new d.a();
        aVar.f2192d = new int[this.s];
        for (int i3 = 0; i3 < this.s; i3++) {
            aVar.f2192d[i3] = i2 - this.t[i3].l(i2);
        }
        return aVar;
    }

    private d.a Z1(int i2) {
        d.a aVar = new d.a();
        aVar.f2192d = new int[this.s];
        for (int i3 = 0; i3 < this.s; i3++) {
            aVar.f2192d[i3] = this.t[i3].p(i2) - i2;
        }
        return aVar;
    }

    private void a2() {
        this.u = n.b(this, this.w);
        this.v = n.b(this, 1 - this.w);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v0 */
    /* JADX WARN: Type inference failed for: r9v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r9v7 */
    private int b2(RecyclerView.v vVar, j jVar, RecyclerView.a0 a0Var) {
        int i2;
        int iL2;
        f fVarP2;
        int iE;
        int i3;
        int iE2;
        int iE3;
        ?? r9 = 0;
        this.B.set(0, this.s, true);
        if (this.y.f2333i) {
            i2 = jVar.f2329e == 1 ? Integer.MAX_VALUE : Integer.MIN_VALUE;
        } else {
            i2 = jVar.f2329e == 1 ? jVar.f2331g + jVar.f2326b : jVar.f2330f - jVar.f2326b;
        }
        K2(jVar.f2329e, i2);
        int i4 = this.A ? this.u.i() : this.u.m();
        boolean z = false;
        while (jVar.a(a0Var) && (this.y.f2333i || !this.B.isEmpty())) {
            View viewB = jVar.b(vVar);
            c cVar = (c) viewB.getLayoutParams();
            int iA = cVar.a();
            int iG = this.E.g(iA);
            boolean z2 = iG == -1;
            if (z2) {
                fVarP2 = cVar.f2187f ? this.t[r9] : p2(jVar);
                this.E.n(iA, fVarP2);
            } else {
                fVarP2 = this.t[iG];
            }
            f fVar = fVarP2;
            cVar.f2186e = fVar;
            if (jVar.f2329e == 1) {
                d(viewB);
            } else {
                e(viewB, r9);
            }
            v2(viewB, cVar, r9);
            if (jVar.f2329e == 1) {
                int iL3 = cVar.f2187f ? l2(i4) : fVar.l(i4);
                int iE4 = this.u.e(viewB) + iL3;
                if (z2 && cVar.f2187f) {
                    d.a aVarY1 = Y1(iL3);
                    aVarY1.f2191c = -1;
                    aVarY1.f2190b = iA;
                    this.E.a(aVarY1);
                }
                i3 = iE4;
                iE = iL3;
            } else {
                int iO2 = cVar.f2187f ? o2(i4) : fVar.p(i4);
                iE = iO2 - this.u.e(viewB);
                if (z2 && cVar.f2187f) {
                    d.a aVarZ1 = Z1(iO2);
                    aVarZ1.f2191c = 1;
                    aVarZ1.f2190b = iA;
                    this.E.a(aVarZ1);
                }
                i3 = iO2;
            }
            if (cVar.f2187f && jVar.f2328d == -1) {
                if (z2) {
                    this.M = true;
                } else {
                    if (!(jVar.f2329e == 1 ? O1() : P1())) {
                        d.a aVarF = this.E.f(iA);
                        if (aVarF != null) {
                            aVarF.f2193e = true;
                        }
                        this.M = true;
                    }
                }
            }
            Q1(viewB, cVar, jVar);
            if (t2() && this.w == 1) {
                int i5 = cVar.f2187f ? this.v.i() : this.v.i() - (((this.s - 1) - fVar.f2206e) * this.x);
                iE3 = i5;
                iE2 = i5 - this.v.e(viewB);
            } else {
                int iM = cVar.f2187f ? this.v.m() : (fVar.f2206e * this.x) + this.v.m();
                iE2 = iM;
                iE3 = this.v.e(viewB) + iM;
            }
            if (this.w == 1) {
                z0(viewB, iE2, iE, iE3, i3);
            } else {
                z0(viewB, iE, iE2, i3, iE3);
            }
            if (cVar.f2187f) {
                K2(this.y.f2329e, i2);
            } else {
                Q2(fVar, this.y.f2329e, i2);
            }
            A2(vVar, this.y);
            if (this.y.f2332h && viewB.hasFocusable()) {
                if (cVar.f2187f) {
                    this.B.clear();
                } else {
                    this.B.set(fVar.f2206e, false);
                }
            }
            z = true;
            r9 = 0;
        }
        if (!z) {
            A2(vVar, this.y);
        }
        if (this.y.f2329e == -1) {
            iL2 = this.u.m() - o2(this.u.m());
        } else {
            iL2 = l2(this.u.i()) - this.u.i();
        }
        if (iL2 > 0) {
            return Math.min(jVar.f2326b, iL2);
        }
        return 0;
    }

    private int c2(int i2) {
        int iJ = J();
        for (int i3 = 0; i3 < iJ; i3++) {
            int iH0 = h0(I(i3));
            if (iH0 >= 0 && iH0 < i2) {
                return iH0;
            }
        }
        return 0;
    }

    private int g2(int i2) {
        for (int iJ = J() - 1; iJ >= 0; iJ--) {
            int iH0 = h0(I(iJ));
            if (iH0 >= 0 && iH0 < i2) {
                return iH0;
            }
        }
        return 0;
    }

    private void h2(RecyclerView.v vVar, RecyclerView.a0 a0Var, boolean z) {
        int i2;
        int iL2 = l2(Integer.MIN_VALUE);
        if (iL2 != Integer.MIN_VALUE && (i2 = this.u.i() - iL2) > 0) {
            int i3 = i2 - (-F2(-i2, vVar, a0Var));
            if (!z || i3 <= 0) {
                return;
            }
            this.u.r(i3);
        }
    }

    private void i2(RecyclerView.v vVar, RecyclerView.a0 a0Var, boolean z) {
        int iM;
        int iO2 = o2(Integer.MAX_VALUE);
        if (iO2 != Integer.MAX_VALUE && (iM = iO2 - this.u.m()) > 0) {
            int iF2 = iM - F2(iM, vVar, a0Var);
            if (!z || iF2 <= 0) {
                return;
            }
            this.u.r(-iF2);
        }
    }

    private int l2(int i2) {
        int iL = this.t[0].l(i2);
        for (int i3 = 1; i3 < this.s; i3++) {
            int iL2 = this.t[i3].l(i2);
            if (iL2 > iL) {
                iL = iL2;
            }
        }
        return iL;
    }

    private int m2(int i2) {
        int iP = this.t[0].p(i2);
        for (int i3 = 1; i3 < this.s; i3++) {
            int iP2 = this.t[i3].p(i2);
            if (iP2 > iP) {
                iP = iP2;
            }
        }
        return iP;
    }

    private int n2(int i2) {
        int iL = this.t[0].l(i2);
        for (int i3 = 1; i3 < this.s; i3++) {
            int iL2 = this.t[i3].l(i2);
            if (iL2 < iL) {
                iL = iL2;
            }
        }
        return iL;
    }

    private int o2(int i2) {
        int iP = this.t[0].p(i2);
        for (int i3 = 1; i3 < this.s; i3++) {
            int iP2 = this.t[i3].p(i2);
            if (iP2 < iP) {
                iP = iP2;
            }
        }
        return iP;
    }

    private f p2(j jVar) {
        int i2;
        int i3;
        int i4 = -1;
        if (x2(jVar.f2329e)) {
            i2 = this.s - 1;
            i3 = -1;
        } else {
            i2 = 0;
            i4 = this.s;
            i3 = 1;
        }
        f fVar = null;
        if (jVar.f2329e == 1) {
            int i5 = Integer.MAX_VALUE;
            int iM = this.u.m();
            while (i2 != i4) {
                f fVar2 = this.t[i2];
                int iL = fVar2.l(iM);
                if (iL < i5) {
                    fVar = fVar2;
                    i5 = iL;
                }
                i2 += i3;
            }
            return fVar;
        }
        int i6 = Integer.MIN_VALUE;
        int i7 = this.u.i();
        while (i2 != i4) {
            f fVar3 = this.t[i2];
            int iP = fVar3.p(i7);
            if (iP > i6) {
                fVar = fVar3;
                i6 = iP;
            }
            i2 += i3;
        }
        return fVar;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0025  */
    /* JADX WARN: Code duplicated, block: B:17:0x0028 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x002b  */
    /* JADX WARN: Code duplicated, block: B:20:0x0036  */
    /* JADX WARN: Code duplicated, block: B:21:0x003c  */
    /* JADX WARN: Code duplicated, block: B:23:0x0043 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x0044  */
    /* JADX WARN: Code duplicated, block: B:26:0x0048  */
    /* JADX WARN: Code duplicated, block: B:27:0x004d  */
    /* JADX WARN: Code duplicated, block: B:29:0x0053  */
    /* JADX WARN: Code duplicated, block: B:31:? A[RETURN, SYNTHETIC] */
    private void q2(int i2, int i3, int i4) {
        int i5;
        int i6;
        int iK2;
        int iK3 = this.A ? k2() : j2();
        if (i4 == 8) {
            if (i2 < i3) {
                i5 = i3 + 1;
            } else {
                i5 = i2 + 1;
                i6 = i3;
            }
            this.E.h(i6);
            if (i4 != 1) {
                this.E.j(i2, i3);
            } else if (i4 != 2) {
                this.E.k(i2, i3);
            } else if (i4 == 8) {
                this.E.k(i2, 1);
                this.E.j(i3, 1);
            }
            if (i5 <= iK3) {
                return;
            }
            if (this.A) {
                iK2 = j2();
            } else {
                iK2 = k2();
            }
            if (i6 <= iK2) {
                t1();
            }
        }
        i5 = i2 + i3;
        i6 = i2;
        this.E.h(i6);
        if (i4 != 1) {
            this.E.j(i2, i3);
        } else if (i4 != 2) {
            this.E.k(i2, i3);
        } else if (i4 == 8) {
            this.E.k(i2, 1);
            this.E.j(i3, 1);
        }
        if (i5 <= iK3) {
            return;
        }
        if (this.A) {
            iK2 = j2();
        } else {
            iK2 = k2();
        }
        if (i6 <= iK2) {
            t1();
        }
    }

    private void u2(View view, int i2, int i3, boolean z) {
        j(view, this.K);
        c cVar = (c) view.getLayoutParams();
        int i4 = ((ViewGroup.MarginLayoutParams) cVar).leftMargin;
        Rect rect = this.K;
        int iR2 = R2(i2, i4 + rect.left, ((ViewGroup.MarginLayoutParams) cVar).rightMargin + rect.right);
        int i5 = ((ViewGroup.MarginLayoutParams) cVar).topMargin;
        Rect rect2 = this.K;
        int iR3 = R2(i3, i5 + rect2.top, ((ViewGroup.MarginLayoutParams) cVar).bottomMargin + rect2.bottom);
        if (z ? H1(view, iR2, iR3, cVar) : F1(view, iR2, iR3, cVar)) {
            view.measure(iR2, iR3);
        }
    }

    private void v2(View view, c cVar, boolean z) {
        if (cVar.f2187f) {
            if (this.w == 1) {
                u2(view, this.J, RecyclerView.o.K(W(), X(), g0() + d0(), ((ViewGroup.MarginLayoutParams) cVar).height, true), z);
                return;
            } else {
                u2(view, RecyclerView.o.K(o0(), p0(), e0() + f0(), ((ViewGroup.MarginLayoutParams) cVar).width, true), this.J, z);
                return;
            }
        }
        if (this.w == 1) {
            u2(view, RecyclerView.o.K(this.x, p0(), 0, ((ViewGroup.MarginLayoutParams) cVar).width, false), RecyclerView.o.K(W(), X(), g0() + d0(), ((ViewGroup.MarginLayoutParams) cVar).height, true), z);
        } else {
            u2(view, RecyclerView.o.K(o0(), p0(), e0() + f0(), ((ViewGroup.MarginLayoutParams) cVar).width, true), RecyclerView.o.K(this.x, X(), 0, ((ViewGroup.MarginLayoutParams) cVar).height, false), z);
        }
    }

    /* JADX WARN: Code duplicated, block: B:89:0x015a  */
    private void w2(RecyclerView.v vVar, RecyclerView.a0 a0Var, boolean z) {
        boolean z2;
        e eVar;
        b bVar = this.L;
        if (!(this.I == null && this.C == -1) && a0Var.b() == 0) {
            k1(vVar);
            bVar.c();
            return;
        }
        boolean z3 = (bVar.f2183e && this.C == -1 && this.I == null) ? false : true;
        if (z3) {
            bVar.c();
            if (this.I != null) {
                N1(bVar);
            } else {
                E2();
                bVar.f2181c = this.A;
            }
            N2(a0Var, bVar);
            bVar.f2183e = true;
        }
        if (this.I == null && this.C == -1 && (bVar.f2181c != this.G || t2() != this.H)) {
            this.E.b();
            bVar.f2182d = true;
        }
        if (J() > 0 && ((eVar = this.I) == null || eVar.f2196d < 1)) {
            if (bVar.f2182d) {
                for (int i2 = 0; i2 < this.s; i2++) {
                    this.t[i2].e();
                    int i3 = bVar.f2180b;
                    if (i3 != Integer.MIN_VALUE) {
                        this.t[i2].v(i3);
                    }
                }
            } else if (z3 || this.L.f2184f == null) {
                for (int i4 = 0; i4 < this.s; i4++) {
                    this.t[i4].b(this.A, bVar.f2180b);
                }
                this.L.d(this.t);
            } else {
                for (int i5 = 0; i5 < this.s; i5++) {
                    f fVar = this.t[i5];
                    fVar.e();
                    fVar.v(this.L.f2184f[i5]);
                }
            }
        }
        w(vVar);
        this.y.f2325a = false;
        this.M = false;
        P2(this.v.n());
        O2(bVar.f2179a, a0Var);
        if (bVar.f2181c) {
            G2(-1);
            b2(vVar, this.y, a0Var);
            G2(1);
            j jVar = this.y;
            jVar.f2327c = bVar.f2179a + jVar.f2328d;
            b2(vVar, jVar, a0Var);
        } else {
            G2(1);
            b2(vVar, this.y, a0Var);
            G2(-1);
            j jVar2 = this.y;
            jVar2.f2327c = bVar.f2179a + jVar2.f2328d;
            b2(vVar, jVar2, a0Var);
        }
        D2();
        if (J() > 0) {
            if (this.A) {
                h2(vVar, a0Var, true);
                i2(vVar, a0Var, false);
            } else {
                i2(vVar, a0Var, true);
                h2(vVar, a0Var, false);
            }
        }
        if (z && !a0Var.e()) {
            if (this.F != 0 && J() > 0 && (this.M || r2() != null)) {
                o1(this.P);
                z2 = S1();
            }
        }
        if (a0Var.e()) {
            this.L.c();
        }
        this.G = bVar.f2181c;
        this.H = t2();
        if (z2) {
            this.L.c();
            w2(vVar, a0Var, false);
        }
    }

    private boolean x2(int i2) {
        if (this.w == 0) {
            return (i2 == -1) != this.A;
        }
        return ((i2 == -1) == this.A) == t2();
    }

    private void z2(View view) {
        for (int i2 = this.s - 1; i2 >= 0; i2--) {
            this.t[i2].u(view);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void C0(int i2) {
        super.C0(i2);
        for (int i3 = 0; i3 < this.s; i3++) {
            this.t[i3].r(i2);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void C1(Rect rect, int i2, int i3) {
        int iN;
        int iN2;
        int iE0 = e0() + f0();
        int iG0 = g0() + d0();
        if (this.w == 1) {
            iN2 = RecyclerView.o.n(i3, rect.height() + iG0, b0());
            iN = RecyclerView.o.n(i2, (this.x * this.s) + iE0, c0());
        } else {
            iN = RecyclerView.o.n(i2, rect.width() + iE0, c0());
            iN2 = RecyclerView.o.n(i3, (this.x * this.s) + iG0, b0());
        }
        B1(iN, iN2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public RecyclerView.p D() {
        return this.w == 0 ? new c(-2, -1) : new c(-1, -2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void D0(int i2) {
        super.D0(i2);
        for (int i3 = 0; i3 < this.s; i3++) {
            this.t[i3].r(i2);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public RecyclerView.p E(Context context, AttributeSet attributeSet) {
        return new c(context, attributeSet);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public RecyclerView.p F(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new c((ViewGroup.MarginLayoutParams) layoutParams) : new c(layoutParams);
    }

    int F2(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        if (J() == 0 || i2 == 0) {
            return 0;
        }
        y2(i2, a0Var);
        int iB2 = b2(vVar, this.y, a0Var);
        if (this.y.f2326b >= iB2) {
            i2 = i2 < 0 ? -iB2 : iB2;
        }
        this.u.r(-i2);
        this.G = this.A;
        j jVar = this.y;
        jVar.f2326b = 0;
        A2(vVar, jVar);
        return i2;
    }

    public void H2(int i2) {
        if (i2 != 0 && i2 != 1) {
            throw new IllegalArgumentException("invalid orientation.");
        }
        g(null);
        if (i2 == this.w) {
            return;
        }
        this.w = i2;
        n nVar = this.u;
        this.u = this.v;
        this.v = nVar;
        t1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void I0(RecyclerView recyclerView, RecyclerView.v vVar) {
        super.I0(recyclerView, vVar);
        o1(this.P);
        for (int i2 = 0; i2 < this.s; i2++) {
            this.t[i2].e();
        }
        recyclerView.requestLayout();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void I1(RecyclerView recyclerView, RecyclerView.a0 a0Var, int i2) {
        k kVar = new k(recyclerView.getContext());
        kVar.p(i2);
        J1(kVar);
    }

    public void I2(boolean z) {
        g(null);
        e eVar = this.I;
        if (eVar != null && eVar.f2201i != z) {
            eVar.f2201i = z;
        }
        this.z = z;
        t1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public View J0(View view, int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        View viewB;
        View viewM;
        if (J() == 0 || (viewB = B(view)) == null) {
            return null;
        }
        E2();
        int iX1 = X1(i2);
        if (iX1 == Integer.MIN_VALUE) {
            return null;
        }
        c cVar = (c) viewB.getLayoutParams();
        boolean z = cVar.f2187f;
        f fVar = cVar.f2186e;
        int iK2 = iX1 == 1 ? k2() : j2();
        O2(iK2, a0Var);
        G2(iX1);
        j jVar = this.y;
        jVar.f2327c = jVar.f2328d + iK2;
        jVar.f2326b = (int) (this.u.n() * 0.33333334f);
        j jVar2 = this.y;
        jVar2.f2332h = true;
        jVar2.f2325a = false;
        b2(vVar, jVar2, a0Var);
        this.G = this.A;
        if (!z && (viewM = fVar.m(iK2, iX1)) != null && viewM != viewB) {
            return viewM;
        }
        if (x2(iX1)) {
            for (int i3 = this.s - 1; i3 >= 0; i3--) {
                View viewM2 = this.t[i3].m(iK2, iX1);
                if (viewM2 != null && viewM2 != viewB) {
                    return viewM2;
                }
            }
        } else {
            for (int i4 = 0; i4 < this.s; i4++) {
                View viewM3 = this.t[i4].m(iK2, iX1);
                if (viewM3 != null && viewM3 != viewB) {
                    return viewM3;
                }
            }
        }
        boolean z2 = (this.z ^ true) == (iX1 == -1);
        if (!z) {
            View viewC = C(z2 ? fVar.f() : fVar.g());
            if (viewC != null && viewC != viewB) {
                return viewC;
            }
        }
        if (x2(iX1)) {
            for (int i5 = this.s - 1; i5 >= 0; i5--) {
                if (i5 != fVar.f2206e) {
                    View viewC2 = C(z2 ? this.t[i5].f() : this.t[i5].g());
                    if (viewC2 != null && viewC2 != viewB) {
                        return viewC2;
                    }
                }
            }
        } else {
            for (int i6 = 0; i6 < this.s; i6++) {
                View viewC3 = C(z2 ? this.t[i6].f() : this.t[i6].g());
                if (viewC3 != null && viewC3 != viewB) {
                    return viewC3;
                }
            }
        }
        return null;
    }

    public void J2(int i2) {
        g(null);
        if (i2 != this.s) {
            s2();
            this.s = i2;
            this.B = new BitSet(this.s);
            this.t = new f[this.s];
            for (int i3 = 0; i3 < this.s; i3++) {
                this.t[i3] = new f(i3);
            }
            t1();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void K0(AccessibilityEvent accessibilityEvent) {
        super.K0(accessibilityEvent);
        if (J() > 0) {
            View viewE2 = e2(false);
            View viewD2 = d2(false);
            if (viewE2 == null || viewD2 == null) {
                return;
            }
            int iH0 = h0(viewE2);
            int iH1 = h0(viewD2);
            if (iH0 < iH1) {
                accessibilityEvent.setFromIndex(iH0);
                accessibilityEvent.setToIndex(iH1);
            } else {
                accessibilityEvent.setFromIndex(iH1);
                accessibilityEvent.setToIndex(iH0);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean L1() {
        return this.I == null;
    }

    boolean M2(RecyclerView.a0 a0Var, b bVar) {
        int i2;
        if (!a0Var.e() && (i2 = this.C) != -1) {
            if (i2 >= 0 && i2 < a0Var.b()) {
                e eVar = this.I;
                if (eVar == null || eVar.f2194b == -1 || eVar.f2196d < 1) {
                    View viewC = C(this.C);
                    if (viewC != null) {
                        bVar.f2179a = this.A ? k2() : j2();
                        if (this.D != Integer.MIN_VALUE) {
                            if (bVar.f2181c) {
                                bVar.f2180b = (this.u.i() - this.D) - this.u.d(viewC);
                            } else {
                                bVar.f2180b = (this.u.m() + this.D) - this.u.g(viewC);
                            }
                            return true;
                        }
                        if (this.u.e(viewC) > this.u.n()) {
                            bVar.f2180b = bVar.f2181c ? this.u.i() : this.u.m();
                            return true;
                        }
                        int iG = this.u.g(viewC) - this.u.m();
                        if (iG < 0) {
                            bVar.f2180b = -iG;
                            return true;
                        }
                        int i3 = this.u.i() - this.u.d(viewC);
                        if (i3 < 0) {
                            bVar.f2180b = i3;
                            return true;
                        }
                        bVar.f2180b = Integer.MIN_VALUE;
                    } else {
                        int i4 = this.C;
                        bVar.f2179a = i4;
                        int i5 = this.D;
                        if (i5 == Integer.MIN_VALUE) {
                            bVar.f2181c = R1(i4) == 1;
                            bVar.a();
                        } else {
                            bVar.b(i5);
                        }
                        bVar.f2182d = true;
                    }
                } else {
                    bVar.f2180b = Integer.MIN_VALUE;
                    bVar.f2179a = this.C;
                }
                return true;
            }
            this.C = -1;
            this.D = Integer.MIN_VALUE;
        }
        return false;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int N(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return this.w == 1 ? this.s : super.N(vVar, a0Var);
    }

    void N2(RecyclerView.a0 a0Var, b bVar) {
        if (M2(a0Var, bVar) || L2(a0Var, bVar)) {
            return;
        }
        bVar.a();
        bVar.f2179a = 0;
    }

    boolean O1() {
        int iL = this.t[0].l(Integer.MIN_VALUE);
        for (int i2 = 1; i2 < this.s; i2++) {
            if (this.t[i2].l(Integer.MIN_VALUE) != iL) {
                return false;
            }
        }
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void P0(RecyclerView.v vVar, RecyclerView.a0 a0Var, View view, b.g.l.k0.c cVar) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (!(layoutParams instanceof c)) {
            super.O0(view, cVar);
            return;
        }
        c cVar2 = (c) layoutParams;
        if (this.w == 0) {
            cVar.e0(b.g.l.k0.c.C0056c.f(cVar2.e(), cVar2.f2187f ? this.s : 1, -1, -1, false, false));
        } else {
            cVar.e0(b.g.l.k0.c.C0056c.f(-1, -1, cVar2.e(), cVar2.f2187f ? this.s : 1, false, false));
        }
    }

    boolean P1() {
        int iP = this.t[0].p(Integer.MIN_VALUE);
        for (int i2 = 1; i2 < this.s; i2++) {
            if (this.t[i2].p(Integer.MIN_VALUE) != iP) {
                return false;
            }
        }
        return true;
    }

    void P2(int i2) {
        this.x = i2 / this.s;
        this.J = View.MeasureSpec.makeMeasureSpec(i2, this.v.k());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void R0(RecyclerView recyclerView, int i2, int i3) {
        q2(i2, i3, 1);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void S0(RecyclerView recyclerView) {
        this.E.b();
        t1();
    }

    boolean S1() {
        int iJ2;
        int iK2;
        if (J() == 0 || this.F == 0 || !r0()) {
            return false;
        }
        if (this.A) {
            iJ2 = k2();
            iK2 = j2();
        } else {
            iJ2 = j2();
            iK2 = k2();
        }
        if (iJ2 == 0 && r2() != null) {
            this.E.b();
            u1();
            t1();
            return true;
        }
        if (!this.M) {
            return false;
        }
        int i2 = this.A ? -1 : 1;
        int i3 = iK2 + 1;
        d.a aVarE = this.E.e(iJ2, i3, i2, true);
        if (aVarE == null) {
            this.M = false;
            this.E.d(i3);
            return false;
        }
        d.a aVarE2 = this.E.e(iJ2, aVarE.f2190b, i2 * (-1), true);
        if (aVarE2 == null) {
            this.E.d(aVarE.f2190b);
        } else {
            this.E.d(aVarE2.f2190b + 1);
        }
        u1();
        t1();
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void T0(RecyclerView recyclerView, int i2, int i3, int i4) {
        q2(i2, i3, 8);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void U0(RecyclerView recyclerView, int i2, int i3) {
        q2(i2, i3, 2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void W0(RecyclerView recyclerView, int i2, int i3, Object obj) {
        q2(i2, i3, 4);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void X0(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        w2(vVar, a0Var, true);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void Y0(RecyclerView.a0 a0Var) {
        super.Y0(a0Var);
        this.C = -1;
        this.D = Integer.MIN_VALUE;
        this.I = null;
        this.L.c();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.z.b
    public PointF a(int i2) {
        int iR1 = R1(i2);
        PointF pointF = new PointF();
        if (iR1 == 0) {
            return null;
        }
        if (this.w == 0) {
            pointF.x = iR1;
            pointF.y = 0.0f;
        } else {
            pointF.x = 0.0f;
            pointF.y = iR1;
        }
        return pointF;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void c1(Parcelable parcelable) {
        if (parcelable instanceof e) {
            this.I = (e) parcelable;
            t1();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public Parcelable d1() {
        int iP;
        int iM;
        int[] iArr;
        if (this.I != null) {
            return new e(this.I);
        }
        e eVar = new e();
        eVar.f2201i = this.z;
        eVar.j = this.G;
        eVar.k = this.H;
        d dVar = this.E;
        if (dVar == null || (iArr = dVar.f2188a) == null) {
            eVar.f2198f = 0;
        } else {
            eVar.f2199g = iArr;
            eVar.f2198f = iArr.length;
            eVar.f2200h = dVar.f2189b;
        }
        if (J() > 0) {
            eVar.f2194b = this.G ? k2() : j2();
            eVar.f2195c = f2();
            int i2 = this.s;
            eVar.f2196d = i2;
            eVar.f2197e = new int[i2];
            for (int i3 = 0; i3 < this.s; i3++) {
                if (this.G) {
                    iP = this.t[i3].l(Integer.MIN_VALUE);
                    if (iP != Integer.MIN_VALUE) {
                        iM = this.u.i();
                        iP -= iM;
                    }
                } else {
                    iP = this.t[i3].p(Integer.MIN_VALUE);
                    if (iP != Integer.MIN_VALUE) {
                        iM = this.u.m();
                        iP -= iM;
                    }
                }
                eVar.f2197e[i3] = iP;
            }
        } else {
            eVar.f2194b = -1;
            eVar.f2195c = -1;
            eVar.f2196d = 0;
        }
        return eVar;
    }

    View d2(boolean z) {
        int iM = this.u.m();
        int i2 = this.u.i();
        View view = null;
        for (int iJ = J() - 1; iJ >= 0; iJ--) {
            View viewI = I(iJ);
            int iG = this.u.g(viewI);
            int iD = this.u.d(viewI);
            if (iD > iM && iG < i2) {
                if (iD <= i2 || !z) {
                    return viewI;
                }
                if (view == null) {
                    view = viewI;
                }
            }
        }
        return view;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void e1(int i2) {
        if (i2 == 0) {
            S1();
        }
    }

    View e2(boolean z) {
        int iM = this.u.m();
        int i2 = this.u.i();
        int iJ = J();
        View view = null;
        for (int i3 = 0; i3 < iJ; i3++) {
            View viewI = I(i3);
            int iG = this.u.g(viewI);
            if (this.u.d(viewI) > iM && iG < i2) {
                if (iG >= iM || !z) {
                    return viewI;
                }
                if (view == null) {
                    view = viewI;
                }
            }
        }
        return view;
    }

    int f2() {
        View viewD2 = this.A ? d2(true) : e2(true);
        if (viewD2 == null) {
            return -1;
        }
        return h0(viewD2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void g(String str) {
        if (this.I == null) {
            super.g(str);
        }
    }

    int j2() {
        if (J() == 0) {
            return 0;
        }
        return h0(I(0));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean k() {
        return this.w == 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int k0(RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return this.w == 0 ? this.s : super.k0(vVar, a0Var);
    }

    int k2() {
        int iJ = J();
        if (iJ == 0) {
            return 0;
        }
        return h0(I(iJ - 1));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean l() {
        return this.w == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean m(RecyclerView.p pVar) {
        return pVar instanceof c;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void o(int i2, int i3, RecyclerView.a0 a0Var, RecyclerView.o.c cVar) {
        int iL;
        int iP;
        if (this.w != 0) {
            i2 = i3;
        }
        if (J() == 0 || i2 == 0) {
            return;
        }
        y2(i2, a0Var);
        int[] iArr = this.O;
        if (iArr == null || iArr.length < this.s) {
            this.O = new int[this.s];
        }
        int i4 = 0;
        for (int i5 = 0; i5 < this.s; i5++) {
            j jVar = this.y;
            if (jVar.f2328d == -1) {
                iL = jVar.f2330f;
                iP = this.t[i5].p(iL);
            } else {
                iL = this.t[i5].l(jVar.f2331g);
                iP = this.y.f2331g;
            }
            int i6 = iL - iP;
            if (i6 >= 0) {
                this.O[i4] = i6;
                i4++;
            }
        }
        Arrays.sort(this.O, 0, i4);
        for (int i7 = 0; i7 < i4 && this.y.a(a0Var); i7++) {
            cVar.a(this.y.f2327c, this.O[i7]);
            j jVar2 = this.y;
            jVar2.f2327c += jVar2.f2328d;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int q(RecyclerView.a0 a0Var) {
        return U1(a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int r(RecyclerView.a0 a0Var) {
        return V1(a0Var);
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0088  */
    /* JADX WARN: Code duplicated, block: B:38:0x008a  */
    View r2() {
        int i2;
        int i3;
        boolean z;
        int iJ = J() - 1;
        BitSet bitSet = new BitSet(this.s);
        bitSet.set(0, this.s, true);
        byte b2 = (this.w == 1 && t2()) ? (byte) 1 : (byte) -1;
        if (this.A) {
            i2 = -1;
        } else {
            i2 = iJ + 1;
            iJ = 0;
        }
        int i4 = iJ < i2 ? 1 : -1;
        while (iJ != i2) {
            View viewI = I(iJ);
            c cVar = (c) viewI.getLayoutParams();
            if (bitSet.get(cVar.f2186e.f2206e)) {
                if (T1(cVar.f2186e)) {
                    return viewI;
                }
                bitSet.clear(cVar.f2186e.f2206e);
            }
            if (!cVar.f2187f && (i3 = iJ + i4) != i2) {
                View viewI2 = I(i3);
                if (this.A) {
                    int iD = this.u.d(viewI);
                    int iD2 = this.u.d(viewI2);
                    if (iD < iD2) {
                        return viewI;
                    }
                    if (iD == iD2) {
                        z = true;
                    } else {
                        z = false;
                    }
                } else {
                    int iG = this.u.g(viewI);
                    int iG2 = this.u.g(viewI2);
                    if (iG > iG2) {
                        return viewI;
                    }
                    if (iG == iG2) {
                        z = true;
                    } else {
                        z = false;
                    }
                }
                if (z) {
                    if ((cVar.f2186e.f2206e - ((c) viewI2.getLayoutParams()).f2186e.f2206e < 0) != (b2 < 0)) {
                        return viewI;
                    }
                } else {
                    continue;
                }
            }
            iJ += i4;
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int s(RecyclerView.a0 a0Var) {
        return W1(a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean s0() {
        return this.F != 0;
    }

    public void s2() {
        this.E.b();
        t1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int t(RecyclerView.a0 a0Var) {
        return U1(a0Var);
    }

    boolean t2() {
        return Z() == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int u(RecyclerView.a0 a0Var) {
        return V1(a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int v(RecyclerView.a0 a0Var) {
        return W1(a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int w1(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return F2(i2, vVar, a0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void x1(int i2) {
        e eVar = this.I;
        if (eVar != null && eVar.f2194b != i2) {
            eVar.j();
        }
        this.C = i2;
        this.D = Integer.MIN_VALUE;
        t1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public int y1(int i2, RecyclerView.v vVar, RecyclerView.a0 a0Var) {
        return F2(i2, vVar, a0Var);
    }

    void y2(int i2, RecyclerView.a0 a0Var) {
        int iJ2;
        int i3;
        if (i2 > 0) {
            iJ2 = k2();
            i3 = 1;
        } else {
            iJ2 = j2();
            i3 = -1;
        }
        this.y.f2325a = true;
        O2(iJ2, a0Var);
        G2(i3);
        j jVar = this.y;
        jVar.f2327c = iJ2 + jVar.f2328d;
        jVar.f2326b = Math.abs(i2);
    }

    static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int[] f2188a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        List<a> f2189b;

        d() {
        }

        private int i(int i2) {
            if (this.f2189b == null) {
                return -1;
            }
            a aVarF = f(i2);
            if (aVarF != null) {
                this.f2189b.remove(aVarF);
            }
            int size = this.f2189b.size();
            int i3 = 0;
            while (true) {
                if (i3 >= size) {
                    i3 = -1;
                    break;
                }
                if (this.f2189b.get(i3).f2190b >= i2) {
                    break;
                }
                i3++;
            }
            if (i3 == -1) {
                return -1;
            }
            a aVar = this.f2189b.get(i3);
            this.f2189b.remove(i3);
            return aVar.f2190b;
        }

        private void l(int i2, int i3) {
            List<a> list = this.f2189b;
            if (list == null) {
                return;
            }
            for (int size = list.size() - 1; size >= 0; size--) {
                a aVar = this.f2189b.get(size);
                int i4 = aVar.f2190b;
                if (i4 >= i2) {
                    aVar.f2190b = i4 + i3;
                }
            }
        }

        private void m(int i2, int i3) {
            List<a> list = this.f2189b;
            if (list == null) {
                return;
            }
            int i4 = i2 + i3;
            for (int size = list.size() - 1; size >= 0; size--) {
                a aVar = this.f2189b.get(size);
                int i5 = aVar.f2190b;
                if (i5 >= i2) {
                    if (i5 < i4) {
                        this.f2189b.remove(size);
                    } else {
                        aVar.f2190b = i5 - i3;
                    }
                }
            }
        }

        public void a(a aVar) {
            if (this.f2189b == null) {
                this.f2189b = new ArrayList();
            }
            int size = this.f2189b.size();
            for (int i2 = 0; i2 < size; i2++) {
                a aVar2 = this.f2189b.get(i2);
                if (aVar2.f2190b == aVar.f2190b) {
                    this.f2189b.remove(i2);
                }
                if (aVar2.f2190b >= aVar.f2190b) {
                    this.f2189b.add(i2, aVar);
                    return;
                }
            }
            this.f2189b.add(aVar);
        }

        void b() {
            int[] iArr = this.f2188a;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
            this.f2189b = null;
        }

        void c(int i2) {
            int[] iArr = this.f2188a;
            if (iArr == null) {
                int[] iArr2 = new int[Math.max(i2, 10) + 1];
                this.f2188a = iArr2;
                Arrays.fill(iArr2, -1);
            } else if (i2 >= iArr.length) {
                int[] iArr3 = new int[o(i2)];
                this.f2188a = iArr3;
                System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
                int[] iArr4 = this.f2188a;
                Arrays.fill(iArr4, iArr.length, iArr4.length, -1);
            }
        }

        int d(int i2) {
            List<a> list = this.f2189b;
            if (list != null) {
                for (int size = list.size() - 1; size >= 0; size--) {
                    if (this.f2189b.get(size).f2190b >= i2) {
                        this.f2189b.remove(size);
                    }
                }
            }
            return h(i2);
        }

        public a e(int i2, int i3, int i4, boolean z) {
            List<a> list = this.f2189b;
            if (list == null) {
                return null;
            }
            int size = list.size();
            for (int i5 = 0; i5 < size; i5++) {
                a aVar = this.f2189b.get(i5);
                int i6 = aVar.f2190b;
                if (i6 >= i3) {
                    return null;
                }
                if (i6 >= i2 && (i4 == 0 || aVar.f2191c == i4 || (z && aVar.f2193e))) {
                    return aVar;
                }
            }
            return null;
        }

        public a f(int i2) {
            List<a> list = this.f2189b;
            if (list == null) {
                return null;
            }
            for (int size = list.size() - 1; size >= 0; size--) {
                a aVar = this.f2189b.get(size);
                if (aVar.f2190b == i2) {
                    return aVar;
                }
            }
            return null;
        }

        int g(int i2) {
            int[] iArr = this.f2188a;
            if (iArr == null || i2 >= iArr.length) {
                return -1;
            }
            return iArr[i2];
        }

        int h(int i2) {
            int[] iArr = this.f2188a;
            if (iArr == null || i2 >= iArr.length) {
                return -1;
            }
            int i3 = i(i2);
            if (i3 == -1) {
                int[] iArr2 = this.f2188a;
                Arrays.fill(iArr2, i2, iArr2.length, -1);
                return this.f2188a.length;
            }
            int i4 = i3 + 1;
            Arrays.fill(this.f2188a, i2, i4, -1);
            return i4;
        }

        void j(int i2, int i3) {
            int[] iArr = this.f2188a;
            if (iArr == null || i2 >= iArr.length) {
                return;
            }
            int i4 = i2 + i3;
            c(i4);
            int[] iArr2 = this.f2188a;
            System.arraycopy(iArr2, i2, iArr2, i4, (iArr2.length - i2) - i3);
            Arrays.fill(this.f2188a, i2, i4, -1);
            l(i2, i3);
        }

        void k(int i2, int i3) {
            int[] iArr = this.f2188a;
            if (iArr == null || i2 >= iArr.length) {
                return;
            }
            int i4 = i2 + i3;
            c(i4);
            int[] iArr2 = this.f2188a;
            System.arraycopy(iArr2, i4, iArr2, i2, (iArr2.length - i2) - i3);
            int[] iArr3 = this.f2188a;
            Arrays.fill(iArr3, iArr3.length - i3, iArr3.length, -1);
            m(i2, i3);
        }

        void n(int i2, f fVar) {
            c(i2);
            this.f2188a[i2] = fVar.f2206e;
        }

        int o(int i2) {
            int length = this.f2188a.length;
            while (length <= i2) {
                length *= 2;
            }
            return length;
        }

        @SuppressLint({"BanParcelableUsage"})
        static class a implements Parcelable {
            public static final Parcelable.Creator<a> CREATOR = new C0038a();

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            int f2190b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            int f2191c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            int[] f2192d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            boolean f2193e;

            /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$d$a$a, reason: collision with other inner class name */
            static class C0038a implements Parcelable.Creator<a> {
                C0038a() {
                }

                @Override // android.os.Parcelable.Creator
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public a createFromParcel(Parcel parcel) {
                    return new a(parcel);
                }

                @Override // android.os.Parcelable.Creator
                /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
                public a[] newArray(int i2) {
                    return new a[i2];
                }
            }

            a(Parcel parcel) {
                this.f2190b = parcel.readInt();
                this.f2191c = parcel.readInt();
                this.f2193e = parcel.readInt() == 1;
                int i2 = parcel.readInt();
                if (i2 > 0) {
                    int[] iArr = new int[i2];
                    this.f2192d = iArr;
                    parcel.readIntArray(iArr);
                }
            }

            @Override // android.os.Parcelable
            public int describeContents() {
                return 0;
            }

            int j(int i2) {
                int[] iArr = this.f2192d;
                if (iArr == null) {
                    return 0;
                }
                return iArr[i2];
            }

            public String toString() {
                return "FullSpanItem{mPosition=" + this.f2190b + ", mGapDir=" + this.f2191c + ", mHasUnwantedGapAfter=" + this.f2193e + ", mGapPerSpan=" + Arrays.toString(this.f2192d) + '}';
            }

            @Override // android.os.Parcelable
            public void writeToParcel(Parcel parcel, int i2) {
                parcel.writeInt(this.f2190b);
                parcel.writeInt(this.f2191c);
                parcel.writeInt(this.f2193e ? 1 : 0);
                int[] iArr = this.f2192d;
                if (iArr == null || iArr.length <= 0) {
                    parcel.writeInt(0);
                } else {
                    parcel.writeInt(iArr.length);
                    parcel.writeIntArray(this.f2192d);
                }
            }

            a() {
            }
        }
    }
}
