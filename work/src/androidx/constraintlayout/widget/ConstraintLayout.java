package androidx.constraintlayout.widget;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class ConstraintLayout extends ViewGroup {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static j f895b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    SparseArray<View> f896c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ArrayList<androidx.constraintlayout.widget.b> f897d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected b.e.a.m.f f898e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f899f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f900g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f901h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f902i;
    protected boolean j;
    private int k;
    private d l;
    protected androidx.constraintlayout.widget.c m;
    private int n;
    private HashMap<String, Integer> o;
    private int p;
    private int q;
    int r;
    int s;
    int t;
    int u;
    private SparseArray<b.e.a.m.e> v;
    c w;
    private int x;
    private int y;

    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f903a;

        static {
            int[] iArr = new int[b.e.a.m.e.b.values().length];
            f903a = iArr;
            try {
                iArr[b.e.a.m.e.b.FIXED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f903a[b.e.a.m.e.b.WRAP_CONTENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f903a[b.e.a.m.e.b.MATCH_PARENT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f903a[b.e.a.m.e.b.MATCH_CONSTRAINT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    class c implements b.e.a.m.m.b.InterfaceC0047b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        ConstraintLayout f914a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f915b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f916c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f917d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f918e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f919f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f920g;

        public c(ConstraintLayout constraintLayout) {
            this.f914a = constraintLayout;
        }

        private boolean d(int i2, int i3, int i4) {
            if (i2 == i3) {
                return true;
            }
            int mode = View.MeasureSpec.getMode(i2);
            View.MeasureSpec.getSize(i2);
            int mode2 = View.MeasureSpec.getMode(i3);
            int size = View.MeasureSpec.getSize(i3);
            if (mode2 == 1073741824) {
                return (mode == Integer.MIN_VALUE || mode == 0) && i4 == size;
            }
            return false;
        }

        @Override // b.e.a.m.m.b.InterfaceC0047b
        public final void a() {
            int childCount = this.f914a.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = this.f914a.getChildAt(i2);
                if (childAt instanceof g) {
                    ((g) childAt).a(this.f914a);
                }
            }
            int size = this.f914a.f897d.size();
            if (size > 0) {
                for (int i3 = 0; i3 < size; i3++) {
                    ((androidx.constraintlayout.widget.b) this.f914a.f897d.get(i3)).p(this.f914a);
                }
            }
        }

        @Override // b.e.a.m.m.b.InterfaceC0047b
        @SuppressLint({"WrongCall"})
        public final void b(b.e.a.m.e eVar, b.e.a.m.m.b.a aVar) {
            int iMakeMeasureSpec;
            int iMakeMeasureSpec2;
            int baseline;
            int iMax;
            int iMax2;
            int iMakeMeasureSpec3;
            int i2;
            if (eVar == null) {
                return;
            }
            if (eVar.Q() == 8 && !eVar.e0()) {
                aVar.f2847h = 0;
                aVar.f2848i = 0;
                aVar.j = 0;
                return;
            }
            if (eVar.I() == null) {
                return;
            }
            b.e.a.m.e.b bVar = aVar.f2843d;
            b.e.a.m.e.b bVar2 = aVar.f2844e;
            int i3 = aVar.f2845f;
            int i4 = aVar.f2846g;
            int i5 = this.f915b + this.f916c;
            int i6 = this.f917d;
            View view = (View) eVar.q();
            int[] iArr = a.f903a;
            int i7 = iArr[bVar.ordinal()];
            if (i7 == 1) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i3, 1073741824);
            } else if (i7 == 2) {
                iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(this.f919f, i6, -2);
            } else if (i7 == 3) {
                iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(this.f919f, i6 + eVar.z(), -1);
            } else if (i7 != 4) {
                iMakeMeasureSpec = 0;
            } else {
                iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(this.f919f, i6, -2);
                boolean z = eVar.w == 1;
                int i8 = aVar.m;
                if (i8 == b.e.a.m.m.b.a.f2841b || i8 == b.e.a.m.m.b.a.f2842c) {
                    if (aVar.m == b.e.a.m.m.b.a.f2842c || !z || (z && (view.getMeasuredHeight() == eVar.v())) || (view instanceof g) || eVar.i0()) {
                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(eVar.R(), 1073741824);
                    }
                }
            }
            int i9 = iArr[bVar2.ordinal()];
            if (i9 == 1) {
                iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i4, 1073741824);
            } else if (i9 == 2) {
                iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(this.f920g, i5, -2);
            } else if (i9 == 3) {
                iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(this.f920g, i5 + eVar.P(), -1);
            } else if (i9 != 4) {
                iMakeMeasureSpec2 = 0;
            } else {
                iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(this.f920g, i5, -2);
                boolean z2 = eVar.x == 1;
                int i10 = aVar.m;
                if (i10 == b.e.a.m.m.b.a.f2841b || i10 == b.e.a.m.m.b.a.f2842c) {
                    if (aVar.m == b.e.a.m.m.b.a.f2842c || !z2 || (z2 && (view.getMeasuredWidth() == eVar.R())) || (view instanceof g) || eVar.j0()) {
                        iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(eVar.v(), 1073741824);
                    }
                }
            }
            b.e.a.m.f fVar = (b.e.a.m.f) eVar.I();
            if (fVar != null && b.e.a.m.j.b(ConstraintLayout.this.k, 256) && view.getMeasuredWidth() == eVar.R() && view.getMeasuredWidth() < fVar.R() && view.getMeasuredHeight() == eVar.v() && view.getMeasuredHeight() < fVar.v() && view.getBaseline() == eVar.n() && !eVar.h0()) {
                if (d(eVar.A(), iMakeMeasureSpec, eVar.R()) && d(eVar.B(), iMakeMeasureSpec2, eVar.v())) {
                    aVar.f2847h = eVar.R();
                    aVar.f2848i = eVar.v();
                    aVar.j = eVar.n();
                    return;
                }
            }
            b.e.a.m.e.b bVar3 = b.e.a.m.e.b.MATCH_CONSTRAINT;
            boolean z3 = bVar == bVar3;
            boolean z4 = bVar2 == bVar3;
            b.e.a.m.e.b bVar4 = b.e.a.m.e.b.MATCH_PARENT;
            boolean z5 = bVar2 == bVar4 || bVar2 == b.e.a.m.e.b.FIXED;
            boolean z6 = bVar == bVar4 || bVar == b.e.a.m.e.b.FIXED;
            boolean z7 = z3 && eVar.d0 > 0.0f;
            boolean z8 = z4 && eVar.d0 > 0.0f;
            if (view == null) {
                return;
            }
            b bVar5 = (b) view.getLayoutParams();
            int i11 = aVar.m;
            if (i11 != b.e.a.m.m.b.a.f2841b && i11 != b.e.a.m.m.b.a.f2842c && z3 && eVar.w == 0 && z4 && eVar.x == 0) {
                i2 = -1;
                iMax2 = 0;
                baseline = 0;
                iMax = 0;
            } else {
                if ((view instanceof k) && (eVar instanceof b.e.a.m.k)) {
                    ((k) view).t((b.e.a.m.k) eVar, iMakeMeasureSpec, iMakeMeasureSpec2);
                } else {
                    view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                }
                eVar.M0(iMakeMeasureSpec, iMakeMeasureSpec2);
                int measuredWidth = view.getMeasuredWidth();
                int measuredHeight = view.getMeasuredHeight();
                baseline = view.getBaseline();
                int i12 = eVar.z;
                iMax = i12 > 0 ? Math.max(i12, measuredWidth) : measuredWidth;
                int i13 = eVar.A;
                if (i13 > 0) {
                    iMax = Math.min(i13, iMax);
                }
                int i14 = eVar.C;
                iMax2 = i14 > 0 ? Math.max(i14, measuredHeight) : measuredHeight;
                int i15 = eVar.D;
                if (i15 > 0) {
                    iMax2 = Math.min(i15, iMax2);
                }
                if (!b.e.a.m.j.b(ConstraintLayout.this.k, 1)) {
                    if (z7 && z5) {
                        iMax = (int) ((iMax2 * eVar.d0) + 0.5f);
                    } else if (z8 && z6) {
                        iMax2 = (int) ((iMax / eVar.d0) + 0.5f);
                    }
                }
                if (measuredWidth != iMax || measuredHeight != iMax2) {
                    if (measuredWidth != iMax) {
                        iMakeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(iMax, 1073741824);
                    }
                    if (measuredHeight != iMax2) {
                        iMakeMeasureSpec3 = iMakeMeasureSpec;
                        iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(iMax2, 1073741824);
                    }
                    iMakeMeasureSpec3 = iMakeMeasureSpec;
                    view.measure(iMakeMeasureSpec3, iMakeMeasureSpec2);
                    eVar.M0(iMakeMeasureSpec3, iMakeMeasureSpec2);
                    iMax = view.getMeasuredWidth();
                    iMax2 = view.getMeasuredHeight();
                    baseline = view.getBaseline();
                }
                i2 = -1;
            }
            boolean z9 = baseline != i2;
            aVar.l = (iMax == aVar.f2845f && iMax2 == aVar.f2846g) ? false : true;
            if (bVar5.f0) {
                z9 = true;
            }
            if (z9 && baseline != -1 && eVar.n() != baseline) {
                aVar.l = true;
            }
            aVar.f2847h = iMax;
            aVar.f2848i = iMax2;
            aVar.k = z9;
            aVar.j = baseline;
        }

        public void c(int i2, int i3, int i4, int i5, int i6, int i7) {
            this.f915b = i4;
            this.f916c = i5;
            this.f917d = i6;
            this.f918e = i7;
            this.f919f = i2;
            this.f920g = i3;
        }
    }

    public ConstraintLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f896c = new SparseArray<>();
        this.f897d = new ArrayList<>(4);
        this.f898e = new b.e.a.m.f();
        this.f899f = 0;
        this.f900g = 0;
        this.f901h = Integer.MAX_VALUE;
        this.f902i = Integer.MAX_VALUE;
        this.j = true;
        this.k = 257;
        this.l = null;
        this.m = null;
        this.n = -1;
        this.o = new HashMap<>();
        this.p = -1;
        this.q = -1;
        this.r = -1;
        this.s = -1;
        this.t = 0;
        this.u = 0;
        this.v = new SparseArray<>();
        this.w = new c(this);
        this.x = 0;
        this.y = 0;
        q(attributeSet, 0, 0);
    }

    private boolean A() {
        int childCount = getChildCount();
        boolean z = false;
        for (int i2 = 0; i2 < childCount; i2++) {
            if (getChildAt(i2).isLayoutRequested()) {
                z = true;
                break;
            }
        }
        if (z) {
            w();
        }
        return z;
    }

    private int getPaddingWidth() {
        int iMax = 0;
        int iMax2 = Math.max(0, getPaddingLeft()) + Math.max(0, getPaddingRight());
        if (Build.VERSION.SDK_INT >= 17) {
            iMax = Math.max(0, getPaddingEnd()) + Math.max(0, getPaddingStart());
        }
        return iMax > 0 ? iMax : iMax2;
    }

    public static j getSharedValues() {
        if (f895b == null) {
            f895b = new j();
        }
        return f895b;
    }

    private final b.e.a.m.e k(int i2) {
        if (i2 == 0) {
            return this.f898e;
        }
        View viewFindViewById = this.f896c.get(i2);
        if (viewFindViewById == null && (viewFindViewById = findViewById(i2)) != null && viewFindViewById != this && viewFindViewById.getParent() == this) {
            onViewAdded(viewFindViewById);
        }
        if (viewFindViewById == this) {
            return this.f898e;
        }
        if (viewFindViewById == null) {
            return null;
        }
        return ((b) viewFindViewById.getLayoutParams()).u0;
    }

    private void q(AttributeSet attributeSet, int i2, int i3) {
        this.f898e.s0(this);
        this.f898e.L1(this.w);
        this.f896c.put(getId(), this);
        this.l = null;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, i.m1, i2, i3);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i4 = 0; i4 < indexCount; i4++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i4);
                if (index == i.r1) {
                    this.f899f = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f899f);
                } else if (index == i.s1) {
                    this.f900g = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f900g);
                } else if (index == i.p1) {
                    this.f901h = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f901h);
                } else if (index == i.q1) {
                    this.f902i = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f902i);
                } else if (index == i.F2) {
                    this.k = typedArrayObtainStyledAttributes.getInt(index, this.k);
                } else if (index == i.A1) {
                    int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, 0);
                    if (resourceId != 0) {
                        try {
                            t(resourceId);
                        } catch (Resources.NotFoundException unused) {
                            this.m = null;
                        }
                    }
                } else if (index == i.x1) {
                    int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, 0);
                    try {
                        d dVar = new d();
                        this.l = dVar;
                        dVar.m(getContext(), resourceId2);
                    } catch (Resources.NotFoundException unused2) {
                        this.l = null;
                    }
                    this.n = resourceId2;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
        this.f898e.M1(this.k);
    }

    private void s() {
        this.j = true;
        this.p = -1;
        this.q = -1;
        this.r = -1;
        this.s = -1;
        this.t = 0;
        this.u = 0;
    }

    private void w() {
        boolean zIsInEditMode = isInEditMode();
        int childCount = getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            b.e.a.m.e eVarP = p(getChildAt(i2));
            if (eVarP != null) {
                eVarP.o0();
            }
        }
        if (zIsInEditMode) {
            for (int i3 = 0; i3 < childCount; i3++) {
                View childAt = getChildAt(i3);
                try {
                    String resourceName = getResources().getResourceName(childAt.getId());
                    x(0, resourceName, Integer.valueOf(childAt.getId()));
                    int iIndexOf = resourceName.indexOf(47);
                    if (iIndexOf != -1) {
                        resourceName = resourceName.substring(iIndexOf + 1);
                    }
                    k(childAt.getId()).t0(resourceName);
                } catch (Resources.NotFoundException unused) {
                }
            }
        }
        if (this.n != -1) {
            for (int i4 = 0; i4 < childCount; i4++) {
                View childAt2 = getChildAt(i4);
                if (childAt2.getId() == this.n && (childAt2 instanceof e)) {
                    this.l = ((e) childAt2).getConstraintSet();
                }
            }
        }
        d dVar = this.l;
        if (dVar != null) {
            dVar.d(this, true);
        }
        this.f898e.l1();
        int size = this.f897d.size();
        if (size > 0) {
            for (int i5 = 0; i5 < size; i5++) {
                this.f897d.get(i5).r(this);
            }
        }
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt3 = getChildAt(i6);
            if (childAt3 instanceof g) {
                ((g) childAt3).b(this);
            }
        }
        this.v.clear();
        this.v.put(0, this.f898e);
        this.v.put(getId(), this.f898e);
        for (int i7 = 0; i7 < childCount; i7++) {
            View childAt4 = getChildAt(i7);
            this.v.put(childAt4.getId(), p(childAt4));
        }
        for (int i8 = 0; i8 < childCount; i8++) {
            View childAt5 = getChildAt(i8);
            b.e.a.m.e eVarP2 = p(childAt5);
            if (eVarP2 != null) {
                b bVar = (b) childAt5.getLayoutParams();
                this.f898e.c(eVarP2);
                d(zIsInEditMode, childAt5, eVarP2, bVar, this.v);
            }
        }
    }

    private void z(b.e.a.m.e eVar, b bVar, SparseArray<b.e.a.m.e> sparseArray, int i2, b.e.a.m.d.b bVar2) {
        View view = this.f896c.get(i2);
        b.e.a.m.e eVar2 = sparseArray.get(i2);
        if (eVar2 == null || view == null || !(view.getLayoutParams() instanceof b)) {
            return;
        }
        bVar.f0 = true;
        b.e.a.m.d.b bVar3 = b.e.a.m.d.b.BASELINE;
        if (bVar2 == bVar3) {
            b bVar4 = (b) view.getLayoutParams();
            bVar4.f0 = true;
            bVar4.u0.B0(true);
        }
        eVar.m(bVar3).a(eVar2.m(bVar2), bVar.C, bVar.B, true);
        eVar.B0(true);
        eVar.m(b.e.a.m.d.b.TOP).p();
        eVar.m(b.e.a.m.d.b.BOTTOM).p();
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof b;
    }

    /* JADX WARN: Code duplicated, block: B:40:0x00af  */
    protected void d(boolean z, View view, b.e.a.m.e eVar, b bVar, SparseArray<b.e.a.m.e> sparseArray) {
        int i2;
        float f2;
        int i3;
        int i4;
        b.e.a.m.e eVar2;
        b.e.a.m.e eVar3;
        b.e.a.m.e eVar4;
        b.e.a.m.e eVar5;
        int i5;
        bVar.a();
        bVar.v0 = false;
        eVar.a1(view.getVisibility());
        if (bVar.i0) {
            eVar.K0(true);
            eVar.a1(8);
        }
        eVar.s0(view);
        if (view instanceof androidx.constraintlayout.widget.b) {
            ((androidx.constraintlayout.widget.b) view).n(eVar, this.f898e.F1());
        }
        if (bVar.g0) {
            b.e.a.m.g gVar = (b.e.a.m.g) eVar;
            int i6 = bVar.r0;
            int i7 = bVar.s0;
            float f3 = bVar.t0;
            if (Build.VERSION.SDK_INT < 17) {
                i6 = bVar.f904a;
                i7 = bVar.f905b;
                f3 = bVar.f906c;
            }
            if (f3 != -1.0f) {
                gVar.q1(f3);
                return;
            } else if (i6 != -1) {
                gVar.o1(i6);
                return;
            } else {
                if (i7 != -1) {
                    gVar.p1(i7);
                    return;
                }
                return;
            }
        }
        int i8 = bVar.k0;
        int i9 = bVar.l0;
        int i10 = bVar.m0;
        int i11 = bVar.n0;
        int i12 = bVar.o0;
        int i13 = bVar.p0;
        float f4 = bVar.q0;
        if (Build.VERSION.SDK_INT < 17) {
            i8 = bVar.f907d;
            int i14 = bVar.f908e;
            int i15 = bVar.f909f;
            int i16 = bVar.f910g;
            int i17 = bVar.v;
            int i18 = bVar.x;
            float f5 = bVar.F;
            if (i8 == -1 && i14 == -1) {
                int i19 = bVar.s;
                if (i19 != -1) {
                    i8 = i19;
                } else {
                    int i20 = bVar.r;
                    if (i20 != -1) {
                        i14 = i20;
                    }
                }
            }
            if (i15 == -1 && i16 == -1) {
                i3 = bVar.t;
                if (i3 == -1) {
                    int i21 = bVar.u;
                    if (i21 != -1) {
                        i2 = i18;
                        f2 = f5;
                        i12 = i17;
                        i4 = i21;
                        i9 = i14;
                        i3 = i15;
                    } else {
                        i3 = i15;
                        i2 = i18;
                        f2 = f5;
                        i12 = i17;
                        i4 = i16;
                        i9 = i14;
                    }
                } else {
                    i2 = i18;
                    f2 = f5;
                    i12 = i17;
                    i4 = i16;
                    i9 = i14;
                }
            } else {
                i3 = i15;
                i2 = i18;
                f2 = f5;
                i12 = i17;
                i4 = i16;
                i9 = i14;
            }
        } else {
            i2 = i13;
            f2 = f4;
            i3 = i10;
            i4 = i11;
        }
        int i22 = bVar.o;
        if (i22 != -1) {
            b.e.a.m.e eVar6 = sparseArray.get(i22);
            if (eVar6 != null) {
                eVar.j(eVar6, bVar.q, bVar.p);
            }
        } else {
            if (i8 != -1) {
                b.e.a.m.e eVar7 = sparseArray.get(i8);
                if (eVar7 != null) {
                    b.e.a.m.d.b bVar2 = b.e.a.m.d.b.LEFT;
                    eVar.Z(bVar2, eVar7, bVar2, ((ViewGroup.MarginLayoutParams) bVar).leftMargin, i12);
                }
            } else if (i9 != -1 && (eVar2 = sparseArray.get(i9)) != null) {
                eVar.Z(b.e.a.m.d.b.LEFT, eVar2, b.e.a.m.d.b.RIGHT, ((ViewGroup.MarginLayoutParams) bVar).leftMargin, i12);
            }
            if (i3 != -1) {
                b.e.a.m.e eVar8 = sparseArray.get(i3);
                if (eVar8 != null) {
                    eVar.Z(b.e.a.m.d.b.RIGHT, eVar8, b.e.a.m.d.b.LEFT, ((ViewGroup.MarginLayoutParams) bVar).rightMargin, i2);
                }
            } else if (i4 != -1 && (eVar3 = sparseArray.get(i4)) != null) {
                b.e.a.m.d.b bVar3 = b.e.a.m.d.b.RIGHT;
                eVar.Z(bVar3, eVar3, bVar3, ((ViewGroup.MarginLayoutParams) bVar).rightMargin, i2);
            }
            int i23 = bVar.f911h;
            if (i23 != -1) {
                b.e.a.m.e eVar9 = sparseArray.get(i23);
                if (eVar9 != null) {
                    b.e.a.m.d.b bVar4 = b.e.a.m.d.b.TOP;
                    eVar.Z(bVar4, eVar9, bVar4, ((ViewGroup.MarginLayoutParams) bVar).topMargin, bVar.w);
                }
            } else {
                int i24 = bVar.f912i;
                if (i24 != -1 && (eVar4 = sparseArray.get(i24)) != null) {
                    eVar.Z(b.e.a.m.d.b.TOP, eVar4, b.e.a.m.d.b.BOTTOM, ((ViewGroup.MarginLayoutParams) bVar).topMargin, bVar.w);
                }
            }
            int i25 = bVar.j;
            if (i25 != -1) {
                b.e.a.m.e eVar10 = sparseArray.get(i25);
                if (eVar10 != null) {
                    eVar.Z(b.e.a.m.d.b.BOTTOM, eVar10, b.e.a.m.d.b.TOP, ((ViewGroup.MarginLayoutParams) bVar).bottomMargin, bVar.y);
                }
            } else {
                int i26 = bVar.k;
                if (i26 != -1 && (eVar5 = sparseArray.get(i26)) != null) {
                    b.e.a.m.d.b bVar5 = b.e.a.m.d.b.BOTTOM;
                    eVar.Z(bVar5, eVar5, bVar5, ((ViewGroup.MarginLayoutParams) bVar).bottomMargin, bVar.y);
                }
            }
            int i27 = bVar.l;
            if (i27 != -1) {
                z(eVar, bVar, sparseArray, i27, b.e.a.m.d.b.BASELINE);
            } else {
                int i28 = bVar.m;
                if (i28 != -1) {
                    z(eVar, bVar, sparseArray, i28, b.e.a.m.d.b.TOP);
                } else {
                    int i29 = bVar.n;
                    if (i29 != -1) {
                        z(eVar, bVar, sparseArray, i29, b.e.a.m.d.b.BOTTOM);
                    }
                }
            }
            if (f2 >= 0.0f) {
                eVar.D0(f2);
            }
            float f6 = bVar.G;
            if (f6 >= 0.0f) {
                eVar.U0(f6);
            }
        }
        if (z && ((i5 = bVar.W) != -1 || bVar.X != -1)) {
            eVar.S0(i5, bVar.X);
        }
        if (bVar.d0) {
            eVar.G0(b.e.a.m.e.b.FIXED);
            eVar.b1(((ViewGroup.MarginLayoutParams) bVar).width);
            if (((ViewGroup.MarginLayoutParams) bVar).width == -2) {
                eVar.G0(b.e.a.m.e.b.WRAP_CONTENT);
            }
        } else if (((ViewGroup.MarginLayoutParams) bVar).width == -1) {
            if (bVar.Z) {
                eVar.G0(b.e.a.m.e.b.MATCH_CONSTRAINT);
            } else {
                eVar.G0(b.e.a.m.e.b.MATCH_PARENT);
            }
            eVar.m(b.e.a.m.d.b.LEFT).f2807g = ((ViewGroup.MarginLayoutParams) bVar).leftMargin;
            eVar.m(b.e.a.m.d.b.RIGHT).f2807g = ((ViewGroup.MarginLayoutParams) bVar).rightMargin;
        } else {
            eVar.G0(b.e.a.m.e.b.MATCH_CONSTRAINT);
            eVar.b1(0);
        }
        if (bVar.e0) {
            eVar.X0(b.e.a.m.e.b.FIXED);
            eVar.C0(((ViewGroup.MarginLayoutParams) bVar).height);
            if (((ViewGroup.MarginLayoutParams) bVar).height == -2) {
                eVar.X0(b.e.a.m.e.b.WRAP_CONTENT);
            }
        } else if (((ViewGroup.MarginLayoutParams) bVar).height == -1) {
            if (bVar.a0) {
                eVar.X0(b.e.a.m.e.b.MATCH_CONSTRAINT);
            } else {
                eVar.X0(b.e.a.m.e.b.MATCH_PARENT);
            }
            eVar.m(b.e.a.m.d.b.TOP).f2807g = ((ViewGroup.MarginLayoutParams) bVar).topMargin;
            eVar.m(b.e.a.m.d.b.BOTTOM).f2807g = ((ViewGroup.MarginLayoutParams) bVar).bottomMargin;
        } else {
            eVar.X0(b.e.a.m.e.b.MATCH_CONSTRAINT);
            eVar.C0(0);
        }
        eVar.u0(bVar.H);
        eVar.I0(bVar.K);
        eVar.Z0(bVar.L);
        eVar.E0(bVar.M);
        eVar.V0(bVar.N);
        eVar.c1(bVar.c0);
        eVar.H0(bVar.O, bVar.Q, bVar.S, bVar.U);
        eVar.Y0(bVar.P, bVar.R, bVar.T, bVar.V);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        Object tag;
        int size;
        ArrayList<androidx.constraintlayout.widget.b> arrayList = this.f897d;
        if (arrayList != null && (size = arrayList.size()) > 0) {
            for (int i2 = 0; i2 < size; i2++) {
                this.f897d.get(i2).q(this);
            }
        }
        super.dispatchDraw(canvas);
        if (isInEditMode()) {
            float width = getWidth();
            float height = getHeight();
            int childCount = getChildCount();
            for (int i3 = 0; i3 < childCount; i3++) {
                View childAt = getChildAt(i3);
                if (childAt.getVisibility() != 8 && (tag = childAt.getTag()) != null && (tag instanceof String)) {
                    String[] strArrSplit = ((String) tag).split(",");
                    if (strArrSplit.length == 4) {
                        int i4 = Integer.parseInt(strArrSplit[0]);
                        int i5 = Integer.parseInt(strArrSplit[1]);
                        int i6 = Integer.parseInt(strArrSplit[2]);
                        int i7 = (int) ((i4 / 1080.0f) * width);
                        int i8 = (int) ((i5 / 1920.0f) * height);
                        int i9 = (int) ((Integer.parseInt(strArrSplit[3]) / 1920.0f) * height);
                        Paint paint = new Paint();
                        paint.setColor(-65536);
                        float f2 = i7;
                        float f3 = i8;
                        float f4 = i7 + ((int) ((i6 / 1080.0f) * width));
                        canvas.drawLine(f2, f3, f4, f3, paint);
                        float f5 = i8 + i9;
                        canvas.drawLine(f4, f3, f4, f5, paint);
                        canvas.drawLine(f4, f5, f2, f5, paint);
                        canvas.drawLine(f2, f5, f2, f3, paint);
                        paint.setColor(-16711936);
                        canvas.drawLine(f2, f3, f4, f5, paint);
                        canvas.drawLine(f2, f5, f4, f3, paint);
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public b generateDefaultLayoutParams() {
        return new b(-2, -2);
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public b generateLayoutParams(AttributeSet attributeSet) {
        return new b(getContext(), attributeSet);
    }

    @Override // android.view.View
    public void forceLayout() {
        s();
        super.forceLayout();
    }

    public Object g(int i2, Object obj) {
        if (i2 != 0 || !(obj instanceof String)) {
            return null;
        }
        String str = (String) obj;
        HashMap<String, Integer> map = this.o;
        if (map == null || !map.containsKey(str)) {
            return null;
        }
        return this.o.get(str);
    }

    public int getMaxHeight() {
        return this.f902i;
    }

    public int getMaxWidth() {
        return this.f901h;
    }

    public int getMinHeight() {
        return this.f900g;
    }

    public int getMinWidth() {
        return this.f899f;
    }

    public int getOptimizationLevel() {
        return this.f898e.A1();
    }

    public View l(int i2) {
        return this.f896c.get(i2);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        View content;
        int childCount = getChildCount();
        boolean zIsInEditMode = isInEditMode();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            b bVar = (b) childAt.getLayoutParams();
            b.e.a.m.e eVar = bVar.u0;
            if ((childAt.getVisibility() != 8 || bVar.g0 || bVar.h0 || bVar.j0 || zIsInEditMode) && !bVar.i0) {
                int iS = eVar.S();
                int iT = eVar.T();
                int iR = eVar.R() + iS;
                int iV = eVar.v() + iT;
                childAt.layout(iS, iT, iR, iV);
                if ((childAt instanceof g) && (content = ((g) childAt).getContent()) != null) {
                    content.setVisibility(0);
                    content.layout(iS, iT, iR, iV);
                }
            }
        }
        int size = this.f897d.size();
        if (size > 0) {
            for (int i7 = 0; i7 < size; i7++) {
                this.f897d.get(i7).o(this);
            }
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        if (this.x == i2) {
            int i4 = this.y;
        }
        if (!this.j) {
            int childCount = getChildCount();
            for (int i5 = 0; i5 < childCount; i5++) {
                if (getChildAt(i5).isLayoutRequested()) {
                    this.j = true;
                    break;
                }
            }
        }
        boolean z = this.j;
        this.x = i2;
        this.y = i3;
        this.f898e.O1(r());
        if (this.j) {
            this.j = false;
            if (A()) {
                this.f898e.Q1();
            }
        }
        v(this.f898e, this.k, i2, i3);
        u(i2, i3, this.f898e.R(), this.f898e.v(), this.f898e.G1(), this.f898e.E1());
    }

    @Override // android.view.ViewGroup
    public void onViewAdded(View view) {
        super.onViewAdded(view);
        b.e.a.m.e eVarP = p(view);
        if ((view instanceof Guideline) && !(eVarP instanceof b.e.a.m.g)) {
            b bVar = (b) view.getLayoutParams();
            b.e.a.m.g gVar = new b.e.a.m.g();
            bVar.u0 = gVar;
            bVar.g0 = true;
            gVar.r1(bVar.Y);
        }
        if (view instanceof androidx.constraintlayout.widget.b) {
            androidx.constraintlayout.widget.b bVar2 = (androidx.constraintlayout.widget.b) view;
            bVar2.s();
            ((b) view.getLayoutParams()).h0 = true;
            if (!this.f897d.contains(bVar2)) {
                this.f897d.add(bVar2);
            }
        }
        this.f896c.put(view.getId(), view);
        this.j = true;
    }

    @Override // android.view.ViewGroup
    public void onViewRemoved(View view) {
        super.onViewRemoved(view);
        this.f896c.remove(view.getId());
        this.f898e.k1(p(view));
        this.f897d.remove(view);
        this.j = true;
    }

    public final b.e.a.m.e p(View view) {
        if (view == this) {
            return this.f898e;
        }
        if (view == null) {
            return null;
        }
        if (view.getLayoutParams() instanceof b) {
            return ((b) view.getLayoutParams()).u0;
        }
        view.setLayoutParams(generateLayoutParams(view.getLayoutParams()));
        if (view.getLayoutParams() instanceof b) {
            return ((b) view.getLayoutParams()).u0;
        }
        return null;
    }

    protected boolean r() {
        if (Build.VERSION.SDK_INT >= 17) {
            return ((getContext().getApplicationInfo().flags & 4194304) != 0) && 1 == getLayoutDirection();
        }
        return false;
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        s();
        super.requestLayout();
    }

    public void setConstraintSet(d dVar) {
        this.l = dVar;
    }

    @Override // android.view.View
    public void setId(int i2) {
        this.f896c.remove(getId());
        super.setId(i2);
        this.f896c.put(getId(), this);
    }

    public void setMaxHeight(int i2) {
        if (i2 == this.f902i) {
            return;
        }
        this.f902i = i2;
        requestLayout();
    }

    public void setMaxWidth(int i2) {
        if (i2 == this.f901h) {
            return;
        }
        this.f901h = i2;
        requestLayout();
    }

    public void setMinHeight(int i2) {
        if (i2 == this.f900g) {
            return;
        }
        this.f900g = i2;
        requestLayout();
    }

    public void setMinWidth(int i2) {
        if (i2 == this.f899f) {
            return;
        }
        this.f899f = i2;
        requestLayout();
    }

    public void setOnConstraintsChanged(f fVar) {
        androidx.constraintlayout.widget.c cVar = this.m;
        if (cVar != null) {
            cVar.c(fVar);
        }
    }

    public void setOptimizationLevel(int i2) {
        this.k = i2;
        this.f898e.M1(i2);
    }

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    protected void t(int i2) {
        this.m = new androidx.constraintlayout.widget.c(getContext(), this, i2);
    }

    protected void u(int i2, int i3, int i4, int i5, boolean z, boolean z2) {
        c cVar = this.w;
        int i6 = cVar.f918e;
        int iResolveSizeAndState = ViewGroup.resolveSizeAndState(i4 + cVar.f917d, i2, 0);
        int iResolveSizeAndState2 = ViewGroup.resolveSizeAndState(i5 + i6, i3, 0) & 16777215;
        int iMin = Math.min(this.f901h, iResolveSizeAndState & 16777215);
        int iMin2 = Math.min(this.f902i, iResolveSizeAndState2);
        if (z) {
            iMin |= 16777216;
        }
        if (z2) {
            iMin2 |= 16777216;
        }
        setMeasuredDimension(iMin, iMin2);
        this.p = iMin;
        this.q = iMin2;
    }

    protected void v(b.e.a.m.f fVar, int i2, int i3, int i4) {
        int iMax;
        int mode = View.MeasureSpec.getMode(i3);
        int size = View.MeasureSpec.getSize(i3);
        int mode2 = View.MeasureSpec.getMode(i4);
        int size2 = View.MeasureSpec.getSize(i4);
        int iMax2 = Math.max(0, getPaddingTop());
        int iMax3 = Math.max(0, getPaddingBottom());
        int i5 = iMax2 + iMax3;
        int paddingWidth = getPaddingWidth();
        this.w.c(i3, i4, iMax2, iMax3, paddingWidth, i5);
        if (Build.VERSION.SDK_INT >= 17) {
            int iMax4 = Math.max(0, getPaddingStart());
            int iMax5 = Math.max(0, getPaddingEnd());
            if (iMax4 <= 0 && iMax5 <= 0) {
                iMax4 = Math.max(0, getPaddingLeft());
            } else if (r()) {
                iMax4 = iMax5;
            }
            iMax = iMax4;
        } else {
            iMax = Math.max(0, getPaddingLeft());
        }
        int i6 = size - paddingWidth;
        int i7 = size2 - i5;
        y(fVar, mode, i6, mode2, i7);
        fVar.H1(i2, mode, i6, mode2, i7, this.p, this.q, iMax, iMax2);
    }

    public void x(int i2, Object obj, Object obj2) {
        if (i2 == 0 && (obj instanceof String) && (obj2 instanceof Integer)) {
            if (this.o == null) {
                this.o = new HashMap<>();
            }
            String strSubstring = (String) obj;
            int iIndexOf = strSubstring.indexOf("/");
            if (iIndexOf != -1) {
                strSubstring = strSubstring.substring(iIndexOf + 1);
            }
            this.o.put(strSubstring, Integer.valueOf(((Integer) obj2).intValue()));
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x003e A[PHI: r2
  0x003e: PHI (r2v4 b.e.a.m.e$b) = (r2v3 b.e.a.m.e$b), (r2v0 b.e.a.m.e$b) binds: [B:21:0x004a, B:17:0x003c] A[DONT_GENERATE, DONT_INLINE]] */
    protected void y(b.e.a.m.f fVar, int i2, int i3, int i4, int i5) {
        b.e.a.m.e.b bVar;
        c cVar = this.w;
        int i6 = cVar.f918e;
        int i7 = cVar.f917d;
        b.e.a.m.e.b bVar2 = b.e.a.m.e.b.FIXED;
        int childCount = getChildCount();
        if (i2 == Integer.MIN_VALUE) {
            bVar = b.e.a.m.e.b.WRAP_CONTENT;
            if (childCount == 0) {
                i3 = Math.max(0, this.f899f);
            }
        } else if (i2 == 0) {
            bVar = b.e.a.m.e.b.WRAP_CONTENT;
            i3 = childCount == 0 ? Math.max(0, this.f899f) : 0;
        } else if (i2 != 1073741824) {
            bVar = bVar2;
        } else {
            i3 = Math.min(this.f901h - i7, i3);
            bVar = bVar2;
        }
        if (i4 == Integer.MIN_VALUE) {
            bVar2 = b.e.a.m.e.b.WRAP_CONTENT;
            if (childCount == 0) {
                i5 = Math.max(0, this.f900g);
            }
        } else if (i4 == 0) {
            bVar2 = b.e.a.m.e.b.WRAP_CONTENT;
            if (childCount == 0) {
                i5 = Math.max(0, this.f900g);
            } else {
                i5 = 0;
            }
        } else if (i4 != 1073741824) {
            i5 = 0;
        } else {
            i5 = Math.min(this.f902i - i6, i5);
        }
        if (i3 != fVar.R() || i5 != fVar.v()) {
            fVar.D1();
        }
        fVar.d1(0);
        fVar.e1(0);
        fVar.O0(this.f901h - i7);
        fVar.N0(this.f902i - i6);
        fVar.R0(0);
        fVar.Q0(0);
        fVar.G0(bVar);
        fVar.b1(i3);
        fVar.X0(bVar2);
        fVar.C0(i5);
        fVar.R0(this.f899f - i7);
        fVar.Q0(this.f900g - i6);
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new b(layoutParams);
    }

    public ConstraintLayout(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.f896c = new SparseArray<>();
        this.f897d = new ArrayList<>(4);
        this.f898e = new b.e.a.m.f();
        this.f899f = 0;
        this.f900g = 0;
        this.f901h = Integer.MAX_VALUE;
        this.f902i = Integer.MAX_VALUE;
        this.j = true;
        this.k = 257;
        this.l = null;
        this.m = null;
        this.n = -1;
        this.o = new HashMap<>();
        this.p = -1;
        this.q = -1;
        this.r = -1;
        this.s = -1;
        this.t = 0;
        this.u = 0;
        this.v = new SparseArray<>();
        this.w = new c(this);
        this.x = 0;
        this.y = 0;
        q(attributeSet, i2, 0);
    }

    public static class b extends ViewGroup.MarginLayoutParams {
        public int A;
        public int B;
        public int C;
        boolean D;
        boolean E;
        public float F;
        public float G;
        public String H;
        float I;
        int J;
        public float K;
        public float L;
        public int M;
        public int N;
        public int O;
        public int P;
        public int Q;
        public int R;
        public int S;
        public int T;
        public float U;
        public float V;
        public int W;
        public int X;
        public int Y;
        public boolean Z;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f904a;
        public boolean a0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f905b;
        public String b0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f906c;
        public int c0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f907d;
        boolean d0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f908e;
        boolean e0;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f909f;
        boolean f0;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f910g;
        boolean g0;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f911h;
        boolean h0;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f912i;
        boolean i0;
        public int j;
        boolean j0;
        public int k;
        int k0;
        public int l;
        int l0;
        public int m;
        int m0;
        public int n;
        int n0;
        public int o;
        int o0;
        public int p;
        int p0;
        public float q;
        float q0;
        public int r;
        int r0;
        public int s;
        int s0;
        public int t;
        float t0;
        public int u;
        b.e.a.m.e u0;
        public int v;
        public boolean v0;
        public int w;
        public int x;
        public int y;
        public int z;

        private static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final SparseIntArray f913a;

            static {
                SparseIntArray sparseIntArray = new SparseIntArray();
                f913a = sparseIntArray;
                sparseIntArray.append(i.q2, 64);
                sparseIntArray.append(i.T1, 65);
                sparseIntArray.append(i.c2, 8);
                sparseIntArray.append(i.d2, 9);
                sparseIntArray.append(i.f2, 10);
                sparseIntArray.append(i.g2, 11);
                sparseIntArray.append(i.m2, 12);
                sparseIntArray.append(i.l2, 13);
                sparseIntArray.append(i.J1, 14);
                sparseIntArray.append(i.I1, 15);
                sparseIntArray.append(i.E1, 16);
                sparseIntArray.append(i.G1, 52);
                sparseIntArray.append(i.F1, 53);
                sparseIntArray.append(i.K1, 2);
                sparseIntArray.append(i.M1, 3);
                sparseIntArray.append(i.L1, 4);
                sparseIntArray.append(i.v2, 49);
                sparseIntArray.append(i.w2, 50);
                sparseIntArray.append(i.Q1, 5);
                sparseIntArray.append(i.R1, 6);
                sparseIntArray.append(i.S1, 7);
                sparseIntArray.append(i.n1, 1);
                sparseIntArray.append(i.h2, 17);
                sparseIntArray.append(i.i2, 18);
                sparseIntArray.append(i.P1, 19);
                sparseIntArray.append(i.O1, 20);
                sparseIntArray.append(i.A2, 21);
                sparseIntArray.append(i.D2, 22);
                sparseIntArray.append(i.B2, 23);
                sparseIntArray.append(i.y2, 24);
                sparseIntArray.append(i.C2, 25);
                sparseIntArray.append(i.z2, 26);
                sparseIntArray.append(i.x2, 55);
                sparseIntArray.append(i.E2, 54);
                sparseIntArray.append(i.Y1, 29);
                sparseIntArray.append(i.n2, 30);
                sparseIntArray.append(i.N1, 44);
                sparseIntArray.append(i.a2, 45);
                sparseIntArray.append(i.p2, 46);
                sparseIntArray.append(i.Z1, 47);
                sparseIntArray.append(i.o2, 48);
                sparseIntArray.append(i.C1, 27);
                sparseIntArray.append(i.B1, 28);
                sparseIntArray.append(i.r2, 31);
                sparseIntArray.append(i.U1, 32);
                sparseIntArray.append(i.t2, 33);
                sparseIntArray.append(i.s2, 34);
                sparseIntArray.append(i.u2, 35);
                sparseIntArray.append(i.W1, 36);
                sparseIntArray.append(i.V1, 37);
                SparseIntArray sparseIntArray2 = f913a;
                sparseIntArray2.append(i.X1, 38);
                sparseIntArray2.append(i.b2, 39);
                sparseIntArray2.append(i.k2, 40);
                sparseIntArray2.append(i.e2, 41);
                sparseIntArray2.append(i.H1, 42);
                sparseIntArray2.append(i.D1, 43);
                sparseIntArray2.append(i.j2, 51);
                sparseIntArray2.append(i.G2, 66);
            }
        }

        public b(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f904a = -1;
            this.f905b = -1;
            this.f906c = -1.0f;
            this.f907d = -1;
            this.f908e = -1;
            this.f909f = -1;
            this.f910g = -1;
            this.f911h = -1;
            this.f912i = -1;
            this.j = -1;
            this.k = -1;
            this.l = -1;
            this.m = -1;
            this.n = -1;
            this.o = -1;
            this.p = 0;
            this.q = 0.0f;
            this.r = -1;
            this.s = -1;
            this.t = -1;
            this.u = -1;
            this.v = Integer.MIN_VALUE;
            this.w = Integer.MIN_VALUE;
            this.x = Integer.MIN_VALUE;
            this.y = Integer.MIN_VALUE;
            this.z = Integer.MIN_VALUE;
            this.A = Integer.MIN_VALUE;
            this.B = Integer.MIN_VALUE;
            this.C = 0;
            this.D = true;
            this.E = true;
            this.F = 0.5f;
            this.G = 0.5f;
            this.H = null;
            this.I = 0.0f;
            this.J = 1;
            this.K = -1.0f;
            this.L = -1.0f;
            this.M = 0;
            this.N = 0;
            this.O = 0;
            this.P = 0;
            this.Q = 0;
            this.R = 0;
            this.S = 0;
            this.T = 0;
            this.U = 1.0f;
            this.V = 1.0f;
            this.W = -1;
            this.X = -1;
            this.Y = -1;
            this.Z = false;
            this.a0 = false;
            this.b0 = null;
            this.c0 = 0;
            this.d0 = true;
            this.e0 = true;
            this.f0 = false;
            this.g0 = false;
            this.h0 = false;
            this.i0 = false;
            this.j0 = false;
            this.k0 = -1;
            this.l0 = -1;
            this.m0 = -1;
            this.n0 = -1;
            this.o0 = Integer.MIN_VALUE;
            this.p0 = Integer.MIN_VALUE;
            this.q0 = 0.5f;
            this.u0 = new b.e.a.m.e();
            this.v0 = false;
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.m1);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                int i3 = a.f913a.get(index);
                switch (i3) {
                    case 1:
                        this.Y = typedArrayObtainStyledAttributes.getInt(index, this.Y);
                        break;
                    case 2:
                        int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, this.o);
                        this.o = resourceId;
                        if (resourceId == -1) {
                            this.o = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 3:
                        this.p = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.p);
                        break;
                    case 4:
                        float f2 = typedArrayObtainStyledAttributes.getFloat(index, this.q) % 360.0f;
                        this.q = f2;
                        if (f2 < 0.0f) {
                            this.q = (360.0f - f2) % 360.0f;
                        }
                        break;
                    case 5:
                        this.f904a = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f904a);
                        break;
                    case 6:
                        this.f905b = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f905b);
                        break;
                    case 7:
                        this.f906c = typedArrayObtainStyledAttributes.getFloat(index, this.f906c);
                        break;
                    case 8:
                        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, this.f907d);
                        this.f907d = resourceId2;
                        if (resourceId2 == -1) {
                            this.f907d = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 9:
                        int resourceId3 = typedArrayObtainStyledAttributes.getResourceId(index, this.f908e);
                        this.f908e = resourceId3;
                        if (resourceId3 == -1) {
                            this.f908e = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 10:
                        int resourceId4 = typedArrayObtainStyledAttributes.getResourceId(index, this.f909f);
                        this.f909f = resourceId4;
                        if (resourceId4 == -1) {
                            this.f909f = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 11:
                        int resourceId5 = typedArrayObtainStyledAttributes.getResourceId(index, this.f910g);
                        this.f910g = resourceId5;
                        if (resourceId5 == -1) {
                            this.f910g = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 12:
                        int resourceId6 = typedArrayObtainStyledAttributes.getResourceId(index, this.f911h);
                        this.f911h = resourceId6;
                        if (resourceId6 == -1) {
                            this.f911h = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 13:
                        int resourceId7 = typedArrayObtainStyledAttributes.getResourceId(index, this.f912i);
                        this.f912i = resourceId7;
                        if (resourceId7 == -1) {
                            this.f912i = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 14:
                        int resourceId8 = typedArrayObtainStyledAttributes.getResourceId(index, this.j);
                        this.j = resourceId8;
                        if (resourceId8 == -1) {
                            this.j = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 15:
                        int resourceId9 = typedArrayObtainStyledAttributes.getResourceId(index, this.k);
                        this.k = resourceId9;
                        if (resourceId9 == -1) {
                            this.k = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 16:
                        int resourceId10 = typedArrayObtainStyledAttributes.getResourceId(index, this.l);
                        this.l = resourceId10;
                        if (resourceId10 == -1) {
                            this.l = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 17:
                        int resourceId11 = typedArrayObtainStyledAttributes.getResourceId(index, this.r);
                        this.r = resourceId11;
                        if (resourceId11 == -1) {
                            this.r = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 18:
                        int resourceId12 = typedArrayObtainStyledAttributes.getResourceId(index, this.s);
                        this.s = resourceId12;
                        if (resourceId12 == -1) {
                            this.s = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 19:
                        int resourceId13 = typedArrayObtainStyledAttributes.getResourceId(index, this.t);
                        this.t = resourceId13;
                        if (resourceId13 == -1) {
                            this.t = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 20:
                        int resourceId14 = typedArrayObtainStyledAttributes.getResourceId(index, this.u);
                        this.u = resourceId14;
                        if (resourceId14 == -1) {
                            this.u = typedArrayObtainStyledAttributes.getInt(index, -1);
                        }
                        break;
                    case 21:
                        this.v = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.v);
                        break;
                    case 22:
                        this.w = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.w);
                        break;
                    case 23:
                        this.x = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.x);
                        break;
                    case 24:
                        this.y = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.y);
                        break;
                    case 25:
                        this.z = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.z);
                        break;
                    case 26:
                        this.A = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.A);
                        break;
                    case 27:
                        this.Z = typedArrayObtainStyledAttributes.getBoolean(index, this.Z);
                        break;
                    case 28:
                        this.a0 = typedArrayObtainStyledAttributes.getBoolean(index, this.a0);
                        break;
                    case 29:
                        this.F = typedArrayObtainStyledAttributes.getFloat(index, this.F);
                        break;
                    case 30:
                        this.G = typedArrayObtainStyledAttributes.getFloat(index, this.G);
                        break;
                    case 31:
                        int i4 = typedArrayObtainStyledAttributes.getInt(index, 0);
                        this.O = i4;
                        if (i4 == 1) {
                            Log.e("ConstraintLayout", "layout_constraintWidth_default=\"wrap\" is deprecated.\nUse layout_width=\"WRAP_CONTENT\" and layout_constrainedWidth=\"true\" instead.");
                        }
                        break;
                    case 32:
                        int i5 = typedArrayObtainStyledAttributes.getInt(index, 0);
                        this.P = i5;
                        if (i5 == 1) {
                            Log.e("ConstraintLayout", "layout_constraintHeight_default=\"wrap\" is deprecated.\nUse layout_height=\"WRAP_CONTENT\" and layout_constrainedHeight=\"true\" instead.");
                        }
                        break;
                    case 33:
                        try {
                            this.Q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.Q);
                        } catch (Exception unused) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.Q) == -2) {
                                this.Q = -2;
                            }
                        }
                        break;
                    case 34:
                        try {
                            this.S = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.S);
                        } catch (Exception unused2) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.S) == -2) {
                                this.S = -2;
                            }
                        }
                        break;
                    case 35:
                        this.U = Math.max(0.0f, typedArrayObtainStyledAttributes.getFloat(index, this.U));
                        this.O = 2;
                        break;
                    case 36:
                        try {
                            this.R = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.R);
                        } catch (Exception unused3) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.R) == -2) {
                                this.R = -2;
                            }
                        }
                        break;
                    case 37:
                        try {
                            this.T = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.T);
                        } catch (Exception unused4) {
                            if (typedArrayObtainStyledAttributes.getInt(index, this.T) == -2) {
                                this.T = -2;
                            }
                        }
                        break;
                    case 38:
                        this.V = Math.max(0.0f, typedArrayObtainStyledAttributes.getFloat(index, this.V));
                        this.P = 2;
                        break;
                    default:
                        switch (i3) {
                            case 44:
                                d.r(this, typedArrayObtainStyledAttributes.getString(index));
                                break;
                            case 45:
                                this.K = typedArrayObtainStyledAttributes.getFloat(index, this.K);
                                break;
                            case 46:
                                this.L = typedArrayObtainStyledAttributes.getFloat(index, this.L);
                                break;
                            case 47:
                                this.M = typedArrayObtainStyledAttributes.getInt(index, 0);
                                break;
                            case 48:
                                this.N = typedArrayObtainStyledAttributes.getInt(index, 0);
                                break;
                            case 49:
                                this.W = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.W);
                                break;
                            case 50:
                                this.X = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.X);
                                break;
                            case 51:
                                this.b0 = typedArrayObtainStyledAttributes.getString(index);
                                break;
                            case 52:
                                int resourceId15 = typedArrayObtainStyledAttributes.getResourceId(index, this.m);
                                this.m = resourceId15;
                                if (resourceId15 == -1) {
                                    this.m = typedArrayObtainStyledAttributes.getInt(index, -1);
                                }
                                break;
                            case 53:
                                int resourceId16 = typedArrayObtainStyledAttributes.getResourceId(index, this.n);
                                this.n = resourceId16;
                                if (resourceId16 == -1) {
                                    this.n = typedArrayObtainStyledAttributes.getInt(index, -1);
                                }
                                break;
                            case 54:
                                this.C = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.C);
                                break;
                            case 55:
                                this.B = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.B);
                                break;
                            default:
                                switch (i3) {
                                    case 64:
                                        d.p(this, typedArrayObtainStyledAttributes, index, 0);
                                        this.D = true;
                                        break;
                                    case 65:
                                        d.p(this, typedArrayObtainStyledAttributes, index, 1);
                                        this.E = true;
                                        break;
                                    case 66:
                                        this.c0 = typedArrayObtainStyledAttributes.getInt(index, this.c0);
                                        break;
                                }
                                break;
                        }
                        break;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
            a();
        }

        public void a() {
            this.g0 = false;
            this.d0 = true;
            this.e0 = true;
            int i2 = ((ViewGroup.MarginLayoutParams) this).width;
            if (i2 == -2 && this.Z) {
                this.d0 = false;
                if (this.O == 0) {
                    this.O = 1;
                }
            }
            int i3 = ((ViewGroup.MarginLayoutParams) this).height;
            if (i3 == -2 && this.a0) {
                this.e0 = false;
                if (this.P == 0) {
                    this.P = 1;
                }
            }
            if (i2 == 0 || i2 == -1) {
                this.d0 = false;
                if (i2 == 0 && this.O == 1) {
                    ((ViewGroup.MarginLayoutParams) this).width = -2;
                    this.Z = true;
                }
            }
            if (i3 == 0 || i3 == -1) {
                this.e0 = false;
                if (i3 == 0 && this.P == 1) {
                    ((ViewGroup.MarginLayoutParams) this).height = -2;
                    this.a0 = true;
                }
            }
            if (this.f906c == -1.0f && this.f904a == -1 && this.f905b == -1) {
                return;
            }
            this.g0 = true;
            this.d0 = true;
            this.e0 = true;
            if (!(this.u0 instanceof b.e.a.m.g)) {
                this.u0 = new b.e.a.m.g();
            }
            ((b.e.a.m.g) this.u0).r1(this.Y);
        }

        /* JADX WARN: Code duplicated, block: B:19:0x0054  */
        /* JADX WARN: Code duplicated, block: B:22:0x005b  */
        /* JADX WARN: Code duplicated, block: B:25:0x0062  */
        /* JADX WARN: Code duplicated, block: B:28:0x0068  */
        /* JADX WARN: Code duplicated, block: B:31:0x006e  */
        /* JADX WARN: Code duplicated, block: B:38:0x0080  */
        /* JADX WARN: Code duplicated, block: B:39:0x0088 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:40:0x008a  */
        /* JADX WARN: Code duplicated, block: B:41:0x0091 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:42:0x0093  */
        /* JADX WARN: Code duplicated, block: B:7:0x0017  */
        @Override // android.view.ViewGroup.MarginLayoutParams, android.view.ViewGroup.LayoutParams
        @TargetApi(17)
        public void resolveLayoutDirection(int i2) {
            boolean z;
            int i3;
            int i4;
            int i5;
            int i6;
            int i7 = ((ViewGroup.MarginLayoutParams) this).leftMargin;
            int i8 = ((ViewGroup.MarginLayoutParams) this).rightMargin;
            boolean z2 = false;
            if (Build.VERSION.SDK_INT >= 17) {
                super.resolveLayoutDirection(i2);
                if (1 == getLayoutDirection()) {
                    z = true;
                } else {
                    z = false;
                }
            } else {
                z = false;
            }
            this.m0 = -1;
            this.n0 = -1;
            this.k0 = -1;
            this.l0 = -1;
            this.o0 = -1;
            this.p0 = -1;
            this.o0 = this.v;
            this.p0 = this.x;
            float f2 = this.F;
            this.q0 = f2;
            int i9 = this.f904a;
            this.r0 = i9;
            int i10 = this.f905b;
            this.s0 = i10;
            float f3 = this.f906c;
            this.t0 = f3;
            if (z) {
                int i11 = this.r;
                if (i11 != -1) {
                    this.m0 = i11;
                } else {
                    int i12 = this.s;
                    if (i12 != -1) {
                        this.n0 = i12;
                    } else {
                        i3 = this.t;
                        if (i3 != -1) {
                            this.l0 = i3;
                            z2 = true;
                        }
                        i4 = this.u;
                        if (i4 != -1) {
                            this.k0 = i4;
                            z2 = true;
                        }
                        i5 = this.z;
                        if (i5 != Integer.MIN_VALUE) {
                            this.p0 = i5;
                        }
                        i6 = this.A;
                        if (i6 != Integer.MIN_VALUE) {
                            this.o0 = i6;
                        }
                        if (z2) {
                            this.q0 = 1.0f - f2;
                        }
                        if (this.g0 && this.Y == 1) {
                            if (f3 != -1.0f) {
                                this.t0 = 1.0f - f3;
                                this.r0 = -1;
                                this.s0 = -1;
                            } else if (i9 != -1) {
                                this.s0 = i9;
                                this.r0 = -1;
                                this.t0 = -1.0f;
                            } else if (i10 != -1) {
                                this.r0 = i10;
                                this.s0 = -1;
                                this.t0 = -1.0f;
                            }
                        }
                    }
                }
                z2 = true;
                i3 = this.t;
                if (i3 != -1) {
                    this.l0 = i3;
                    z2 = true;
                }
                i4 = this.u;
                if (i4 != -1) {
                    this.k0 = i4;
                    z2 = true;
                }
                i5 = this.z;
                if (i5 != Integer.MIN_VALUE) {
                    this.p0 = i5;
                }
                i6 = this.A;
                if (i6 != Integer.MIN_VALUE) {
                    this.o0 = i6;
                }
                if (z2) {
                    this.q0 = 1.0f - f2;
                }
                if (this.g0) {
                    if (f3 != -1.0f) {
                        this.t0 = 1.0f - f3;
                        this.r0 = -1;
                        this.s0 = -1;
                    } else if (i9 != -1) {
                        this.s0 = i9;
                        this.r0 = -1;
                        this.t0 = -1.0f;
                    } else if (i10 != -1) {
                        this.r0 = i10;
                        this.s0 = -1;
                        this.t0 = -1.0f;
                    }
                }
            } else {
                int i13 = this.r;
                if (i13 != -1) {
                    this.l0 = i13;
                }
                int i14 = this.s;
                if (i14 != -1) {
                    this.k0 = i14;
                }
                int i15 = this.t;
                if (i15 != -1) {
                    this.m0 = i15;
                }
                int i16 = this.u;
                if (i16 != -1) {
                    this.n0 = i16;
                }
                int i17 = this.z;
                if (i17 != Integer.MIN_VALUE) {
                    this.o0 = i17;
                }
                int i18 = this.A;
                if (i18 != Integer.MIN_VALUE) {
                    this.p0 = i18;
                }
            }
            if (this.t == -1 && this.u == -1 && this.s == -1 && this.r == -1) {
                int i19 = this.f909f;
                if (i19 != -1) {
                    this.m0 = i19;
                    if (((ViewGroup.MarginLayoutParams) this).rightMargin <= 0 && i8 > 0) {
                        ((ViewGroup.MarginLayoutParams) this).rightMargin = i8;
                    }
                } else {
                    int i20 = this.f910g;
                    if (i20 != -1) {
                        this.n0 = i20;
                        if (((ViewGroup.MarginLayoutParams) this).rightMargin <= 0 && i8 > 0) {
                            ((ViewGroup.MarginLayoutParams) this).rightMargin = i8;
                        }
                    }
                }
                int i21 = this.f907d;
                if (i21 != -1) {
                    this.k0 = i21;
                    if (((ViewGroup.MarginLayoutParams) this).leftMargin > 0 || i7 <= 0) {
                        return;
                    }
                    ((ViewGroup.MarginLayoutParams) this).leftMargin = i7;
                    return;
                }
                int i22 = this.f908e;
                if (i22 != -1) {
                    this.l0 = i22;
                    if (((ViewGroup.MarginLayoutParams) this).leftMargin > 0 || i7 <= 0) {
                        return;
                    }
                    ((ViewGroup.MarginLayoutParams) this).leftMargin = i7;
                }
            }
        }

        public b(int i2, int i3) {
            super(i2, i3);
            this.f904a = -1;
            this.f905b = -1;
            this.f906c = -1.0f;
            this.f907d = -1;
            this.f908e = -1;
            this.f909f = -1;
            this.f910g = -1;
            this.f911h = -1;
            this.f912i = -1;
            this.j = -1;
            this.k = -1;
            this.l = -1;
            this.m = -1;
            this.n = -1;
            this.o = -1;
            this.p = 0;
            this.q = 0.0f;
            this.r = -1;
            this.s = -1;
            this.t = -1;
            this.u = -1;
            this.v = Integer.MIN_VALUE;
            this.w = Integer.MIN_VALUE;
            this.x = Integer.MIN_VALUE;
            this.y = Integer.MIN_VALUE;
            this.z = Integer.MIN_VALUE;
            this.A = Integer.MIN_VALUE;
            this.B = Integer.MIN_VALUE;
            this.C = 0;
            this.D = true;
            this.E = true;
            this.F = 0.5f;
            this.G = 0.5f;
            this.H = null;
            this.I = 0.0f;
            this.J = 1;
            this.K = -1.0f;
            this.L = -1.0f;
            this.M = 0;
            this.N = 0;
            this.O = 0;
            this.P = 0;
            this.Q = 0;
            this.R = 0;
            this.S = 0;
            this.T = 0;
            this.U = 1.0f;
            this.V = 1.0f;
            this.W = -1;
            this.X = -1;
            this.Y = -1;
            this.Z = false;
            this.a0 = false;
            this.b0 = null;
            this.c0 = 0;
            this.d0 = true;
            this.e0 = true;
            this.f0 = false;
            this.g0 = false;
            this.h0 = false;
            this.i0 = false;
            this.j0 = false;
            this.k0 = -1;
            this.l0 = -1;
            this.m0 = -1;
            this.n0 = -1;
            this.o0 = Integer.MIN_VALUE;
            this.p0 = Integer.MIN_VALUE;
            this.q0 = 0.5f;
            this.u0 = new b.e.a.m.e();
            this.v0 = false;
        }

        public b(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f904a = -1;
            this.f905b = -1;
            this.f906c = -1.0f;
            this.f907d = -1;
            this.f908e = -1;
            this.f909f = -1;
            this.f910g = -1;
            this.f911h = -1;
            this.f912i = -1;
            this.j = -1;
            this.k = -1;
            this.l = -1;
            this.m = -1;
            this.n = -1;
            this.o = -1;
            this.p = 0;
            this.q = 0.0f;
            this.r = -1;
            this.s = -1;
            this.t = -1;
            this.u = -1;
            this.v = Integer.MIN_VALUE;
            this.w = Integer.MIN_VALUE;
            this.x = Integer.MIN_VALUE;
            this.y = Integer.MIN_VALUE;
            this.z = Integer.MIN_VALUE;
            this.A = Integer.MIN_VALUE;
            this.B = Integer.MIN_VALUE;
            this.C = 0;
            this.D = true;
            this.E = true;
            this.F = 0.5f;
            this.G = 0.5f;
            this.H = null;
            this.I = 0.0f;
            this.J = 1;
            this.K = -1.0f;
            this.L = -1.0f;
            this.M = 0;
            this.N = 0;
            this.O = 0;
            this.P = 0;
            this.Q = 0;
            this.R = 0;
            this.S = 0;
            this.T = 0;
            this.U = 1.0f;
            this.V = 1.0f;
            this.W = -1;
            this.X = -1;
            this.Y = -1;
            this.Z = false;
            this.a0 = false;
            this.b0 = null;
            this.c0 = 0;
            this.d0 = true;
            this.e0 = true;
            this.f0 = false;
            this.g0 = false;
            this.h0 = false;
            this.i0 = false;
            this.j0 = false;
            this.k0 = -1;
            this.l0 = -1;
            this.m0 = -1;
            this.n0 = -1;
            this.o0 = Integer.MIN_VALUE;
            this.p0 = Integer.MIN_VALUE;
            this.q0 = 0.5f;
            this.u0 = new b.e.a.m.e();
            this.v0 = false;
        }
    }
}
