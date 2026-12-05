package androidx.appcompat.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.SparseBooleanArray;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.view.menu.ActionMenuItemView;
import java.util.ArrayList;

/* JADX INFO: compiled from: ActionMenuPresenter.java */
/* JADX INFO: loaded from: classes.dex */
class d extends androidx.appcompat.view.menu.b implements b.g.l.e.a {
    a A;
    c B;
    private b C;
    final f D;
    int E;
    C0013d l;
    private Drawable m;
    private boolean n;
    private boolean o;
    private boolean p;
    private int q;
    private int r;
    private int s;
    private boolean t;
    private boolean u;
    private boolean v;
    private boolean w;
    private int x;
    private final SparseBooleanArray y;
    e z;

    /* JADX INFO: compiled from: ActionMenuPresenter.java */
    private class a extends androidx.appcompat.view.menu.l {
        public a(Context context, androidx.appcompat.view.menu.r rVar, View view) {
            super(context, rVar, view, false, b.a.a.l);
            if (!((androidx.appcompat.view.menu.i) rVar.getItem()).l()) {
                View view2 = d.this.l;
                f(view2 == null ? (View) ((androidx.appcompat.view.menu.b) d.this).j : view2);
            }
            j(d.this.D);
        }

        @Override // androidx.appcompat.view.menu.l
        protected void e() {
            d dVar = d.this;
            dVar.A = null;
            dVar.E = 0;
            super.e();
        }
    }

    /* JADX INFO: compiled from: ActionMenuPresenter.java */
    private class b extends ActionMenuItemView.b {
        b() {
        }

        @Override // androidx.appcompat.view.menu.ActionMenuItemView.b
        public androidx.appcompat.view.menu.p a() {
            a aVar = d.this.A;
            if (aVar != null) {
                return aVar.c();
            }
            return null;
        }
    }

    /* JADX INFO: compiled from: ActionMenuPresenter.java */
    private class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private e f624b;

        public c(e eVar) {
            this.f624b = eVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (((androidx.appcompat.view.menu.b) d.this).f352d != null) {
                ((androidx.appcompat.view.menu.b) d.this).f352d.d();
            }
            View view = (View) ((androidx.appcompat.view.menu.b) d.this).j;
            if (view != null && view.getWindowToken() != null && this.f624b.m()) {
                d.this.z = this.f624b;
            }
            d.this.B = null;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.d$d, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ActionMenuPresenter.java */
    private class C0013d extends r implements ActionMenuView.a {

        /* JADX INFO: renamed from: androidx.appcompat.widget.d$d$a */
        /* JADX INFO: compiled from: ActionMenuPresenter.java */
        class a extends l0 {
            final /* synthetic */ d k;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            a(View view, d dVar) {
                super(view);
                this.k = dVar;
            }

            @Override // androidx.appcompat.widget.l0
            public androidx.appcompat.view.menu.p b() {
                e eVar = d.this.z;
                if (eVar == null) {
                    return null;
                }
                return eVar.c();
            }

            @Override // androidx.appcompat.widget.l0
            public boolean c() {
                d.this.N();
                return true;
            }

            @Override // androidx.appcompat.widget.l0
            public boolean d() {
                d dVar = d.this;
                if (dVar.B != null) {
                    return false;
                }
                dVar.E();
                return true;
            }
        }

        public C0013d(Context context) {
            super(context, null, b.a.a.k);
            setClickable(true);
            setFocusable(true);
            setVisibility(0);
            setEnabled(true);
            d1.a(this, getContentDescription());
            setOnTouchListener(new a(this, d.this));
        }

        @Override // androidx.appcompat.widget.ActionMenuView.a
        public boolean a() {
            return false;
        }

        @Override // androidx.appcompat.widget.ActionMenuView.a
        public boolean b() {
            return false;
        }

        @Override // android.view.View
        public boolean performClick() {
            if (super.performClick()) {
                return true;
            }
            playSoundEffect(0);
            d.this.N();
            return true;
        }

        @Override // android.widget.ImageView
        protected boolean setFrame(int i2, int i3, int i4, int i5) {
            boolean frame = super.setFrame(i2, i3, i4, i5);
            Drawable drawable = getDrawable();
            Drawable background = getBackground();
            if (drawable != null && background != null) {
                int width = getWidth();
                int height = getHeight();
                int iMax = Math.max(width, height) / 2;
                int paddingLeft = (width + (getPaddingLeft() - getPaddingRight())) / 2;
                int paddingTop = (height + (getPaddingTop() - getPaddingBottom())) / 2;
                androidx.core.graphics.drawable.a.l(background, paddingLeft - iMax, paddingTop - iMax, paddingLeft + iMax, paddingTop + iMax);
            }
            return frame;
        }
    }

    /* JADX INFO: compiled from: ActionMenuPresenter.java */
    private class e extends androidx.appcompat.view.menu.l {
        public e(Context context, androidx.appcompat.view.menu.g gVar, View view, boolean z) {
            super(context, gVar, view, z, b.a.a.l);
            h(8388613);
            j(d.this.D);
        }

        @Override // androidx.appcompat.view.menu.l
        protected void e() {
            if (((androidx.appcompat.view.menu.b) d.this).f352d != null) {
                ((androidx.appcompat.view.menu.b) d.this).f352d.close();
            }
            d.this.z = null;
            super.e();
        }
    }

    /* JADX INFO: compiled from: ActionMenuPresenter.java */
    private class f implements androidx.appcompat.view.menu.m.a {
        f() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public void a(androidx.appcompat.view.menu.g gVar, boolean z) {
            if (gVar instanceof androidx.appcompat.view.menu.r) {
                gVar.F().e(false);
            }
            androidx.appcompat.view.menu.m.a aVarP = d.this.p();
            if (aVarP != null) {
                aVarP.a(gVar, z);
            }
        }

        @Override // androidx.appcompat.view.menu.m.a
        public boolean b(androidx.appcompat.view.menu.g gVar) {
            if (gVar == ((androidx.appcompat.view.menu.b) d.this).f352d) {
                return false;
            }
            d.this.E = ((androidx.appcompat.view.menu.r) gVar).getItem().getItemId();
            androidx.appcompat.view.menu.m.a aVarP = d.this.p();
            if (aVarP != null) {
                return aVarP.b(gVar);
            }
            return false;
        }
    }

    /* JADX INFO: compiled from: ActionMenuPresenter.java */
    @SuppressLint({"BanParcelableUsage"})
    private static class g implements Parcelable {
        public static final Parcelable.Creator<g> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f628b;

        /* JADX INFO: compiled from: ActionMenuPresenter.java */
        class a implements Parcelable.Creator<g> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public g createFromParcel(Parcel parcel) {
                return new g(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public g[] newArray(int i2) {
                return new g[i2];
            }
        }

        g() {
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            parcel.writeInt(this.f628b);
        }

        g(Parcel parcel) {
            this.f628b = parcel.readInt();
        }
    }

    public d(Context context) {
        super(context, b.a.g.f2478c, b.a.g.f2477b);
        this.y = new SparseBooleanArray();
        this.D = new f();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private View C(MenuItem menuItem) {
        ViewGroup viewGroup = (ViewGroup) this.j;
        if (viewGroup == null) {
            return null;
        }
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if ((childAt instanceof androidx.appcompat.view.menu.n.a) && ((androidx.appcompat.view.menu.n.a) childAt).getItemData() == menuItem) {
                return childAt;
            }
        }
        return null;
    }

    public boolean B() {
        return E() | F();
    }

    public Drawable D() {
        C0013d c0013d = this.l;
        if (c0013d != null) {
            return c0013d.getDrawable();
        }
        if (this.n) {
            return this.m;
        }
        return null;
    }

    public boolean E() {
        Object obj;
        c cVar = this.B;
        if (cVar != null && (obj = this.j) != null) {
            ((View) obj).removeCallbacks(cVar);
            this.B = null;
            return true;
        }
        e eVar = this.z;
        if (eVar == null) {
            return false;
        }
        eVar.b();
        return true;
    }

    public boolean F() {
        a aVar = this.A;
        if (aVar == null) {
            return false;
        }
        aVar.b();
        return true;
    }

    public boolean G() {
        return this.B != null || H();
    }

    public boolean H() {
        e eVar = this.z;
        return eVar != null && eVar.d();
    }

    public void I(Configuration configuration) {
        if (!this.t) {
            this.s = b.a.o.a.b(this.f351c).d();
        }
        androidx.appcompat.view.menu.g gVar = this.f352d;
        if (gVar != null) {
            gVar.M(true);
        }
    }

    public void J(boolean z) {
        this.w = z;
    }

    public void K(ActionMenuView actionMenuView) {
        this.j = actionMenuView;
        actionMenuView.b(this.f352d);
    }

    public void L(Drawable drawable) {
        C0013d c0013d = this.l;
        if (c0013d != null) {
            c0013d.setImageDrawable(drawable);
        } else {
            this.n = true;
            this.m = drawable;
        }
    }

    public void M(boolean z) {
        this.o = z;
        this.p = true;
    }

    public boolean N() {
        androidx.appcompat.view.menu.g gVar;
        if (!this.o || H() || (gVar = this.f352d) == null || this.j == null || this.B != null || gVar.B().isEmpty()) {
            return false;
        }
        c cVar = new c(new e(this.f351c, this.f352d, this.l, true));
        this.B = cVar;
        ((View) this.j).post(cVar);
        return true;
    }

    @Override // androidx.appcompat.view.menu.b, androidx.appcompat.view.menu.m
    public void a(androidx.appcompat.view.menu.g gVar, boolean z) {
        B();
        super.a(gVar, z);
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean d() {
        ArrayList<androidx.appcompat.view.menu.i> arrayListG;
        int size;
        int i2;
        int iL;
        d dVar = this;
        androidx.appcompat.view.menu.g gVar = dVar.f352d;
        View view = null;
        int i3 = 0;
        if (gVar != null) {
            arrayListG = gVar.G();
            size = arrayListG.size();
        } else {
            arrayListG = null;
            size = 0;
        }
        int i4 = dVar.s;
        int i5 = dVar.r;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
        ViewGroup viewGroup = (ViewGroup) dVar.j;
        boolean z = false;
        int i6 = 0;
        int i7 = 0;
        for (int i8 = 0; i8 < size; i8++) {
            androidx.appcompat.view.menu.i iVar = arrayListG.get(i8);
            if (iVar.o()) {
                i6++;
            } else if (iVar.n()) {
                i7++;
            } else {
                z = true;
            }
            if (dVar.w && iVar.isActionViewExpanded()) {
                i4 = 0;
            }
        }
        if (dVar.o && (z || i7 + i6 > i4)) {
            i4--;
        }
        int i9 = i4 - i6;
        SparseBooleanArray sparseBooleanArray = dVar.y;
        sparseBooleanArray.clear();
        if (dVar.u) {
            int i10 = dVar.x;
            iL = i5 / i10;
            i2 = i10 + ((i5 % i10) / iL);
        } else {
            i2 = 0;
            iL = 0;
        }
        int i11 = 0;
        int i12 = 0;
        while (i11 < size) {
            androidx.appcompat.view.menu.i iVar2 = arrayListG.get(i11);
            if (iVar2.o()) {
                View viewQ = dVar.q(iVar2, view, viewGroup);
                if (dVar.u) {
                    iL -= ActionMenuView.L(viewQ, i2, iL, iMakeMeasureSpec, i3);
                } else {
                    viewQ.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                }
                int measuredWidth = viewQ.getMeasuredWidth();
                i5 -= measuredWidth;
                if (i12 == 0) {
                    i12 = measuredWidth;
                }
                int groupId = iVar2.getGroupId();
                if (groupId != 0) {
                    sparseBooleanArray.put(groupId, true);
                }
                iVar2.u(true);
            } else {
                if (iVar2.n()) {
                    int groupId2 = iVar2.getGroupId();
                    boolean z2 = sparseBooleanArray.get(groupId2);
                    boolean z3 = (i9 > 0 || z2) && i5 > 0 && (!dVar.u || iL > 0);
                    boolean z4 = z3;
                    if (z3) {
                        View viewQ2 = dVar.q(iVar2, null, viewGroup);
                        if (dVar.u) {
                            int iL2 = ActionMenuView.L(viewQ2, i2, iL, iMakeMeasureSpec, 0);
                            iL -= iL2;
                            if (iL2 == 0) {
                                z4 = false;
                            }
                        } else {
                            viewQ2.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                        }
                        boolean z5 = z4;
                        int measuredWidth2 = viewQ2.getMeasuredWidth();
                        i5 -= measuredWidth2;
                        if (i12 == 0) {
                            i12 = measuredWidth2;
                        }
                        z3 = z5 & (!dVar.u ? i5 + i12 <= 0 : i5 < 0);
                    }
                    if (z3 && groupId2 != 0) {
                        sparseBooleanArray.put(groupId2, true);
                    } else if (z2) {
                        sparseBooleanArray.put(groupId2, false);
                        for (int i13 = 0; i13 < i11; i13++) {
                            androidx.appcompat.view.menu.i iVar3 = arrayListG.get(i13);
                            if (iVar3.getGroupId() == groupId2) {
                                if (iVar3.l()) {
                                    i9++;
                                }
                                iVar3.u(false);
                            }
                        }
                    }
                    if (z3) {
                        i9--;
                    }
                    iVar2.u(z3);
                } else {
                    size = size;
                    iVar2.u(false);
                }
                i11++;
                view = null;
                dVar = this;
                size = size;
                i3 = 0;
            }
            i11++;
            view = null;
            dVar = this;
            size = size;
            i3 = 0;
        }
        return true;
    }

    @Override // androidx.appcompat.view.menu.m
    public Parcelable e() {
        g gVar = new g();
        gVar.f628b = this.E;
        return gVar;
    }

    @Override // androidx.appcompat.view.menu.b, androidx.appcompat.view.menu.m
    public void f(Context context, androidx.appcompat.view.menu.g gVar) {
        super.f(context, gVar);
        Resources resources = context.getResources();
        b.a.o.a aVarB = b.a.o.a.b(context);
        if (!this.p) {
            this.o = aVarB.h();
        }
        if (!this.v) {
            this.q = aVarB.c();
        }
        if (!this.t) {
            this.s = aVarB.d();
        }
        int measuredWidth = this.q;
        if (this.o) {
            if (this.l == null) {
                C0013d c0013d = new C0013d(this.f350b);
                this.l = c0013d;
                if (this.n) {
                    c0013d.setImageDrawable(this.m);
                    this.m = null;
                    this.n = false;
                }
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
                this.l.measure(iMakeMeasureSpec, iMakeMeasureSpec);
            }
            measuredWidth -= this.l.getMeasuredWidth();
        } else {
            this.l = null;
        }
        this.r = measuredWidth;
        this.x = (int) (resources.getDisplayMetrics().density * 56.0f);
    }

    @Override // androidx.appcompat.view.menu.b
    public void g(androidx.appcompat.view.menu.i iVar, androidx.appcompat.view.menu.n.a aVar) {
        aVar.e(iVar, 0);
        ActionMenuItemView actionMenuItemView = (ActionMenuItemView) aVar;
        actionMenuItemView.setItemInvoker((ActionMenuView) this.j);
        if (this.C == null) {
            this.C = new b();
        }
        actionMenuItemView.setPopupCallback(this.C);
    }

    @Override // androidx.appcompat.view.menu.m
    public void h(Parcelable parcelable) {
        int i2;
        MenuItem menuItemFindItem;
        if ((parcelable instanceof g) && (i2 = ((g) parcelable).f628b) > 0 && (menuItemFindItem = this.f352d.findItem(i2)) != null) {
            m((androidx.appcompat.view.menu.r) menuItemFindItem.getSubMenu());
        }
    }

    @Override // androidx.appcompat.view.menu.b, androidx.appcompat.view.menu.m
    public boolean m(androidx.appcompat.view.menu.r rVar) {
        boolean z = false;
        if (!rVar.hasVisibleItems()) {
            return false;
        }
        androidx.appcompat.view.menu.r rVar2 = rVar;
        while (rVar2.i0() != this.f352d) {
            rVar2 = (androidx.appcompat.view.menu.r) rVar2.i0();
        }
        View viewC = C(rVar2.getItem());
        if (viewC == null) {
            return false;
        }
        this.E = rVar.getItem().getItemId();
        int size = rVar.size();
        for (int i2 = 0; i2 < size; i2++) {
            MenuItem item = rVar.getItem(i2);
            if (item.isVisible() && item.getIcon() != null) {
                z = true;
                break;
            }
        }
        a aVar = new a(this.f351c, rVar, viewC);
        this.A = aVar;
        aVar.g(z);
        this.A.k();
        super.m(rVar);
        return true;
    }

    @Override // androidx.appcompat.view.menu.b, androidx.appcompat.view.menu.m
    public void n(boolean z) {
        super.n(z);
        ((View) this.j).requestLayout();
        androidx.appcompat.view.menu.g gVar = this.f352d;
        boolean z2 = false;
        if (gVar != null) {
            ArrayList<androidx.appcompat.view.menu.i> arrayListU = gVar.u();
            int size = arrayListU.size();
            for (int i2 = 0; i2 < size; i2++) {
                b.g.l.e eVarB = arrayListU.get(i2).b();
                if (eVarB != null) {
                    eVarB.i(this);
                }
            }
        }
        androidx.appcompat.view.menu.g gVar2 = this.f352d;
        ArrayList<androidx.appcompat.view.menu.i> arrayListB = gVar2 != null ? gVar2.B() : null;
        if (this.o && arrayListB != null) {
            int size2 = arrayListB.size();
            if (size2 == 1) {
                z2 = !arrayListB.get(0).isActionViewExpanded();
            } else if (size2 > 0) {
                z2 = true;
            }
        }
        if (z2) {
            if (this.l == null) {
                this.l = new C0013d(this.f350b);
            }
            ViewGroup viewGroup = (ViewGroup) this.l.getParent();
            if (viewGroup != this.j) {
                if (viewGroup != null) {
                    viewGroup.removeView(this.l);
                }
                ActionMenuView actionMenuView = (ActionMenuView) this.j;
                actionMenuView.addView(this.l, actionMenuView.F());
            }
        } else {
            C0013d c0013d = this.l;
            if (c0013d != null) {
                Object parent = c0013d.getParent();
                Object obj = this.j;
                if (parent == obj) {
                    ((ViewGroup) obj).removeView(this.l);
                }
            }
        }
        ((ActionMenuView) this.j).setOverflowReserved(this.o);
    }

    @Override // androidx.appcompat.view.menu.b
    public boolean o(ViewGroup viewGroup, int i2) {
        if (viewGroup.getChildAt(i2) == this.l) {
            return false;
        }
        return super.o(viewGroup, i2);
    }

    @Override // androidx.appcompat.view.menu.b
    public View q(androidx.appcompat.view.menu.i iVar, View view, ViewGroup viewGroup) {
        View actionView = iVar.getActionView();
        if (actionView == null || iVar.j()) {
            actionView = super.q(iVar, view, viewGroup);
        }
        actionView.setVisibility(iVar.isActionViewExpanded() ? 8 : 0);
        ActionMenuView actionMenuView = (ActionMenuView) viewGroup;
        ViewGroup.LayoutParams layoutParams = actionView.getLayoutParams();
        if (!actionMenuView.checkLayoutParams(layoutParams)) {
            actionView.setLayoutParams(actionMenuView.generateLayoutParams(layoutParams));
        }
        return actionView;
    }

    @Override // androidx.appcompat.view.menu.b
    public androidx.appcompat.view.menu.n r(ViewGroup viewGroup) {
        androidx.appcompat.view.menu.n nVar = this.j;
        androidx.appcompat.view.menu.n nVarR = super.r(viewGroup);
        if (nVar != nVarR) {
            ((ActionMenuView) nVarR).setPresenter(this);
        }
        return nVarR;
    }

    @Override // androidx.appcompat.view.menu.b
    public boolean t(int i2, androidx.appcompat.view.menu.i iVar) {
        return iVar.l();
    }
}
