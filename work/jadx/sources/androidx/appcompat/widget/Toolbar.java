package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class Toolbar extends ViewGroup {
    private ColorStateList A;
    private ColorStateList B;
    private boolean C;
    private boolean D;
    private final ArrayList<View> E;
    private final ArrayList<View> F;
    private final int[] G;
    final b.g.l.l H;
    private ArrayList<MenuItem> I;
    f J;
    private final ActionMenuView.e K;
    private c1 L;
    private androidx.appcompat.widget.d M;
    private d N;
    private androidx.appcompat.view.menu.m.a O;
    private androidx.appcompat.view.menu.g.a P;
    private boolean Q;
    private final Runnable R;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ActionMenuView f530b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private TextView f531c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private TextView f532d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ImageButton f533e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ImageView f534f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Drawable f535g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private CharSequence f536h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    ImageButton f537i;
    View j;
    private Context k;
    private int l;
    private int m;
    private int n;
    int o;
    private int p;
    private int q;
    private int r;
    private int s;
    private int t;
    private t0 u;
    private int v;
    private int w;
    private int x;
    private CharSequence y;
    private CharSequence z;

    class a implements ActionMenuView.e {
        a() {
        }

        @Override // androidx.appcompat.widget.ActionMenuView.e
        public boolean onMenuItemClick(MenuItem menuItem) {
            if (Toolbar.this.H.b(menuItem)) {
                return true;
            }
            f fVar = Toolbar.this.J;
            if (fVar != null) {
                return fVar.onMenuItemClick(menuItem);
            }
            return false;
        }
    }

    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            Toolbar.this.Q();
        }
    }

    class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Toolbar.this.e();
        }
    }

    private class d implements androidx.appcompat.view.menu.m {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        androidx.appcompat.view.menu.g f541b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        androidx.appcompat.view.menu.i f542c;

        d() {
        }

        @Override // androidx.appcompat.view.menu.m
        public void a(androidx.appcompat.view.menu.g gVar, boolean z) {
        }

        @Override // androidx.appcompat.view.menu.m
        public int c() {
            return 0;
        }

        @Override // androidx.appcompat.view.menu.m
        public boolean d() {
            return false;
        }

        @Override // androidx.appcompat.view.menu.m
        public Parcelable e() {
            return null;
        }

        @Override // androidx.appcompat.view.menu.m
        public void f(Context context, androidx.appcompat.view.menu.g gVar) {
            androidx.appcompat.view.menu.i iVar;
            androidx.appcompat.view.menu.g gVar2 = this.f541b;
            if (gVar2 != null && (iVar = this.f542c) != null) {
                gVar2.f(iVar);
            }
            this.f541b = gVar;
        }

        @Override // androidx.appcompat.view.menu.m
        public void h(Parcelable parcelable) {
        }

        @Override // androidx.appcompat.view.menu.m
        public boolean i(androidx.appcompat.view.menu.g gVar, androidx.appcompat.view.menu.i iVar) {
            KeyEvent.Callback callback = Toolbar.this.j;
            if (callback instanceof b.a.o.c) {
                ((b.a.o.c) callback).f();
            }
            Toolbar toolbar = Toolbar.this;
            toolbar.removeView(toolbar.j);
            Toolbar toolbar2 = Toolbar.this;
            toolbar2.removeView(toolbar2.f537i);
            Toolbar toolbar3 = Toolbar.this;
            toolbar3.j = null;
            toolbar3.a();
            this.f542c = null;
            Toolbar.this.requestLayout();
            iVar.r(false);
            return true;
        }

        @Override // androidx.appcompat.view.menu.m
        public boolean j(androidx.appcompat.view.menu.g gVar, androidx.appcompat.view.menu.i iVar) {
            Toolbar.this.g();
            ViewParent parent = Toolbar.this.f537i.getParent();
            Toolbar toolbar = Toolbar.this;
            if (parent != toolbar) {
                if (parent instanceof ViewGroup) {
                    ((ViewGroup) parent).removeView(toolbar.f537i);
                }
                Toolbar toolbar2 = Toolbar.this;
                toolbar2.addView(toolbar2.f537i);
            }
            Toolbar.this.j = iVar.getActionView();
            this.f542c = iVar;
            ViewParent parent2 = Toolbar.this.j.getParent();
            Toolbar toolbar3 = Toolbar.this;
            if (parent2 != toolbar3) {
                if (parent2 instanceof ViewGroup) {
                    ((ViewGroup) parent2).removeView(toolbar3.j);
                }
                e eVarGenerateDefaultLayoutParams = Toolbar.this.generateDefaultLayoutParams();
                Toolbar toolbar4 = Toolbar.this;
                eVarGenerateDefaultLayoutParams.f193a = 8388611 | (toolbar4.o & 112);
                eVarGenerateDefaultLayoutParams.f544b = 2;
                toolbar4.j.setLayoutParams(eVarGenerateDefaultLayoutParams);
                Toolbar toolbar5 = Toolbar.this;
                toolbar5.addView(toolbar5.j);
            }
            Toolbar.this.I();
            Toolbar.this.requestLayout();
            iVar.r(true);
            KeyEvent.Callback callback = Toolbar.this.j;
            if (callback instanceof b.a.o.c) {
                ((b.a.o.c) callback).c();
            }
            return true;
        }

        @Override // androidx.appcompat.view.menu.m
        public boolean m(androidx.appcompat.view.menu.r rVar) {
            return false;
        }

        @Override // androidx.appcompat.view.menu.m
        public void n(boolean z) {
            if (this.f542c != null) {
                androidx.appcompat.view.menu.g gVar = this.f541b;
                boolean z2 = false;
                if (gVar != null) {
                    int size = gVar.size();
                    for (int i2 = 0; i2 < size; i2++) {
                        if (this.f541b.getItem(i2) == this.f542c) {
                            z2 = true;
                            break;
                        }
                    }
                }
                if (z2) {
                    return;
                }
                i(this.f541b, this.f542c);
            }
        }
    }

    public interface f {
        boolean onMenuItemClick(MenuItem menuItem);
    }

    public Toolbar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.a.a.S);
    }

    private int C(View view, int i2, int[] iArr, int i3) {
        e eVar = (e) view.getLayoutParams();
        int i4 = ((ViewGroup.MarginLayoutParams) eVar).leftMargin - iArr[0];
        int iMax = i2 + Math.max(0, i4);
        iArr[0] = Math.max(0, -i4);
        int iQ = q(view, i3);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax, iQ, iMax + measuredWidth, view.getMeasuredHeight() + iQ);
        return iMax + measuredWidth + ((ViewGroup.MarginLayoutParams) eVar).rightMargin;
    }

    private int D(View view, int i2, int[] iArr, int i3) {
        e eVar = (e) view.getLayoutParams();
        int i4 = ((ViewGroup.MarginLayoutParams) eVar).rightMargin - iArr[1];
        int iMax = i2 - Math.max(0, i4);
        iArr[1] = Math.max(0, -i4);
        int iQ = q(view, i3);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax - measuredWidth, iQ, iMax, view.getMeasuredHeight() + iQ);
        return iMax - (measuredWidth + ((ViewGroup.MarginLayoutParams) eVar).leftMargin);
    }

    private int E(View view, int i2, int i3, int i4, int i5, int[] iArr) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int i6 = marginLayoutParams.leftMargin - iArr[0];
        int i7 = marginLayoutParams.rightMargin - iArr[1];
        int iMax = Math.max(0, i6) + Math.max(0, i7);
        iArr[0] = Math.max(0, -i6);
        iArr[1] = Math.max(0, -i7);
        view.measure(ViewGroup.getChildMeasureSpec(i2, getPaddingLeft() + getPaddingRight() + iMax + i3, marginLayoutParams.width), ViewGroup.getChildMeasureSpec(i4, getPaddingTop() + getPaddingBottom() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + i5, marginLayoutParams.height));
        return view.getMeasuredWidth() + iMax;
    }

    private void F(View view, int i2, int i3, int i4, int i5, int i6) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i2, getPaddingLeft() + getPaddingRight() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i3, marginLayoutParams.width);
        int childMeasureSpec2 = ViewGroup.getChildMeasureSpec(i4, getPaddingTop() + getPaddingBottom() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + i5, marginLayoutParams.height);
        int mode = View.MeasureSpec.getMode(childMeasureSpec2);
        if (mode != 1073741824 && i6 >= 0) {
            if (mode != 0) {
                i6 = Math.min(View.MeasureSpec.getSize(childMeasureSpec2), i6);
            }
            childMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i6, 1073741824);
        }
        view.measure(childMeasureSpec, childMeasureSpec2);
    }

    private void G() {
        ArrayList<MenuItem> currentMenuItems = getCurrentMenuItems();
        this.H.a(getMenu(), getMenuInflater());
        ArrayList<MenuItem> currentMenuItems2 = getCurrentMenuItems();
        currentMenuItems2.removeAll(currentMenuItems);
        this.I = currentMenuItems2;
    }

    private void H() {
        removeCallbacks(this.R);
        post(this.R);
    }

    private boolean O() {
        if (!this.Q) {
            return false;
        }
        int childCount = getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = getChildAt(i2);
            if (P(childAt) && childAt.getMeasuredWidth() > 0 && childAt.getMeasuredHeight() > 0) {
                return false;
            }
        }
        return true;
    }

    private boolean P(View view) {
        return (view == null || view.getParent() != this || view.getVisibility() == 8) ? false : true;
    }

    private void b(List<View> list, int i2) {
        boolean z = b.g.l.b0.D(this) == 1;
        int childCount = getChildCount();
        int iB = b.g.l.h.b(i2, b.g.l.b0.D(this));
        list.clear();
        if (!z) {
            for (int i3 = 0; i3 < childCount; i3++) {
                View childAt = getChildAt(i3);
                e eVar = (e) childAt.getLayoutParams();
                if (eVar.f544b == 0 && P(childAt) && p(eVar.f193a) == iB) {
                    list.add(childAt);
                }
            }
            return;
        }
        for (int i4 = childCount - 1; i4 >= 0; i4--) {
            View childAt2 = getChildAt(i4);
            e eVar2 = (e) childAt2.getLayoutParams();
            if (eVar2.f544b == 0 && P(childAt2) && p(eVar2.f193a) == iB) {
                list.add(childAt2);
            }
        }
    }

    private void c(View view, boolean z) {
        e eVarGenerateLayoutParams;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            eVarGenerateLayoutParams = generateDefaultLayoutParams();
        } else {
            eVarGenerateLayoutParams = !checkLayoutParams(layoutParams) ? generateLayoutParams(layoutParams) : (e) layoutParams;
        }
        eVarGenerateLayoutParams.f544b = 1;
        if (!z || this.j == null) {
            addView(view, eVarGenerateLayoutParams);
        } else {
            view.setLayoutParams(eVarGenerateLayoutParams);
            this.F.add(view);
        }
    }

    private ArrayList<MenuItem> getCurrentMenuItems() {
        ArrayList<MenuItem> arrayList = new ArrayList<>();
        Menu menu = getMenu();
        for (int i2 = 0; i2 < menu.size(); i2++) {
            arrayList.add(menu.getItem(i2));
        }
        return arrayList;
    }

    private MenuInflater getMenuInflater() {
        return new b.a.o.g(getContext());
    }

    private void h() {
        if (this.u == null) {
            this.u = new t0();
        }
    }

    private void i() {
        if (this.f534f == null) {
            this.f534f = new r(getContext());
        }
    }

    private void j() {
        k();
        if (this.f530b.N() == null) {
            androidx.appcompat.view.menu.g gVar = (androidx.appcompat.view.menu.g) this.f530b.getMenu();
            if (this.N == null) {
                this.N = new d();
            }
            this.f530b.setExpandedActionViewsExclusive(true);
            gVar.c(this.N, this.k);
        }
    }

    private void k() {
        if (this.f530b == null) {
            ActionMenuView actionMenuView = new ActionMenuView(getContext());
            this.f530b = actionMenuView;
            actionMenuView.setPopupTheme(this.l);
            this.f530b.setOnMenuItemClickListener(this.K);
            this.f530b.O(this.O, this.P);
            e eVarGenerateDefaultLayoutParams = generateDefaultLayoutParams();
            eVarGenerateDefaultLayoutParams.f193a = 8388613 | (this.o & 112);
            this.f530b.setLayoutParams(eVarGenerateDefaultLayoutParams);
            c(this.f530b, false);
        }
    }

    private void l() {
        if (this.f533e == null) {
            this.f533e = new p(getContext(), null, b.a.a.R);
            e eVarGenerateDefaultLayoutParams = generateDefaultLayoutParams();
            eVarGenerateDefaultLayoutParams.f193a = 8388611 | (this.o & 112);
            this.f533e.setLayoutParams(eVarGenerateDefaultLayoutParams);
        }
    }

    private int p(int i2) {
        int iD = b.g.l.b0.D(this);
        int iB = b.g.l.h.b(i2, iD) & 7;
        if (iB == 1 || iB == 3 || iB == 5) {
            return iB;
        }
        return iD == 1 ? 5 : 3;
    }

    private int q(View view, int i2) {
        e eVar = (e) view.getLayoutParams();
        int measuredHeight = view.getMeasuredHeight();
        int i3 = i2 > 0 ? (measuredHeight - i2) / 2 : 0;
        int iR = r(eVar.f193a);
        if (iR == 48) {
            return getPaddingTop() - i3;
        }
        if (iR == 80) {
            return (((getHeight() - getPaddingBottom()) - measuredHeight) - ((ViewGroup.MarginLayoutParams) eVar).bottomMargin) - i3;
        }
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int height = getHeight();
        int iMax = (((height - paddingTop) - paddingBottom) - measuredHeight) / 2;
        int i4 = ((ViewGroup.MarginLayoutParams) eVar).topMargin;
        if (iMax < i4) {
            iMax = i4;
        } else {
            int i5 = (((height - paddingBottom) - measuredHeight) - iMax) - paddingTop;
            int i6 = ((ViewGroup.MarginLayoutParams) eVar).bottomMargin;
            if (i5 < i6) {
                iMax = Math.max(0, iMax - (i6 - i5));
            }
        }
        return paddingTop + iMax;
    }

    private int r(int i2) {
        int i3 = i2 & 112;
        return (i3 == 16 || i3 == 48 || i3 == 80) ? i3 : this.x & 112;
    }

    private int s(View view) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return b.g.l.k.b(marginLayoutParams) + b.g.l.k.a(marginLayoutParams);
    }

    private int t(View view) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return marginLayoutParams.topMargin + marginLayoutParams.bottomMargin;
    }

    private int u(List<View> list, int[] iArr) {
        int i2 = iArr[0];
        int i3 = iArr[1];
        int size = list.size();
        int i4 = 0;
        int measuredWidth = 0;
        while (i4 < size) {
            View view = list.get(i4);
            e eVar = (e) view.getLayoutParams();
            int i5 = ((ViewGroup.MarginLayoutParams) eVar).leftMargin - i2;
            int i6 = ((ViewGroup.MarginLayoutParams) eVar).rightMargin - i3;
            int iMax = Math.max(0, i5);
            int iMax2 = Math.max(0, i6);
            int iMax3 = Math.max(0, -i5);
            int iMax4 = Math.max(0, -i6);
            measuredWidth += iMax + view.getMeasuredWidth() + iMax2;
            i4++;
            i3 = iMax4;
            i2 = iMax3;
        }
        return measuredWidth;
    }

    private boolean z(View view) {
        return view.getParent() == this || this.F.contains(view);
    }

    public boolean A() {
        ActionMenuView actionMenuView = this.f530b;
        return actionMenuView != null && actionMenuView.I();
    }

    public boolean B() {
        ActionMenuView actionMenuView = this.f530b;
        return actionMenuView != null && actionMenuView.J();
    }

    void I() {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = getChildAt(childCount);
            if (((e) childAt.getLayoutParams()).f544b != 2 && childAt != this.f530b) {
                removeViewAt(childCount);
                this.F.add(childAt);
            }
        }
    }

    public void J(int i2, int i3) {
        h();
        this.u.g(i2, i3);
    }

    public void K(androidx.appcompat.view.menu.g gVar, androidx.appcompat.widget.d dVar) {
        if (gVar == null && this.f530b == null) {
            return;
        }
        k();
        androidx.appcompat.view.menu.g gVarN = this.f530b.N();
        if (gVarN == gVar) {
            return;
        }
        if (gVarN != null) {
            gVarN.Q(this.M);
            gVarN.Q(this.N);
        }
        if (this.N == null) {
            this.N = new d();
        }
        dVar.J(true);
        if (gVar != null) {
            gVar.c(dVar, this.k);
            gVar.c(this.N, this.k);
        } else {
            dVar.f(this.k, null);
            this.N.f(this.k, null);
            dVar.n(true);
            this.N.n(true);
        }
        this.f530b.setPopupTheme(this.l);
        this.f530b.setPresenter(dVar);
        this.M = dVar;
    }

    public void L(androidx.appcompat.view.menu.m.a aVar, androidx.appcompat.view.menu.g.a aVar2) {
        this.O = aVar;
        this.P = aVar2;
        ActionMenuView actionMenuView = this.f530b;
        if (actionMenuView != null) {
            actionMenuView.O(aVar, aVar2);
        }
    }

    public void M(Context context, int i2) {
        this.n = i2;
        TextView textView = this.f532d;
        if (textView != null) {
            textView.setTextAppearance(context, i2);
        }
    }

    public void N(Context context, int i2) {
        this.m = i2;
        TextView textView = this.f531c;
        if (textView != null) {
            textView.setTextAppearance(context, i2);
        }
    }

    public boolean Q() {
        ActionMenuView actionMenuView = this.f530b;
        return actionMenuView != null && actionMenuView.P();
    }

    void a() {
        for (int size = this.F.size() - 1; size >= 0; size--) {
            addView(this.F.get(size));
        }
        this.F.clear();
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return super.checkLayoutParams(layoutParams) && (layoutParams instanceof e);
    }

    public boolean d() {
        ActionMenuView actionMenuView;
        return getVisibility() == 0 && (actionMenuView = this.f530b) != null && actionMenuView.K();
    }

    public void e() {
        d dVar = this.N;
        androidx.appcompat.view.menu.i iVar = dVar == null ? null : dVar.f542c;
        if (iVar != null) {
            iVar.collapseActionView();
        }
    }

    public void f() {
        ActionMenuView actionMenuView = this.f530b;
        if (actionMenuView != null) {
            actionMenuView.B();
        }
    }

    void g() {
        if (this.f537i == null) {
            p pVar = new p(getContext(), null, b.a.a.R);
            this.f537i = pVar;
            pVar.setImageDrawable(this.f535g);
            this.f537i.setContentDescription(this.f536h);
            e eVarGenerateDefaultLayoutParams = generateDefaultLayoutParams();
            eVarGenerateDefaultLayoutParams.f193a = 8388611 | (this.o & 112);
            eVarGenerateDefaultLayoutParams.f544b = 2;
            this.f537i.setLayoutParams(eVarGenerateDefaultLayoutParams);
            this.f537i.setOnClickListener(new c());
        }
    }

    public CharSequence getCollapseContentDescription() {
        ImageButton imageButton = this.f537i;
        if (imageButton != null) {
            return imageButton.getContentDescription();
        }
        return null;
    }

    public Drawable getCollapseIcon() {
        ImageButton imageButton = this.f537i;
        if (imageButton != null) {
            return imageButton.getDrawable();
        }
        return null;
    }

    public int getContentInsetEnd() {
        t0 t0Var = this.u;
        if (t0Var != null) {
            return t0Var.a();
        }
        return 0;
    }

    public int getContentInsetEndWithActions() {
        int i2 = this.w;
        return i2 != Integer.MIN_VALUE ? i2 : getContentInsetEnd();
    }

    public int getContentInsetLeft() {
        t0 t0Var = this.u;
        if (t0Var != null) {
            return t0Var.b();
        }
        return 0;
    }

    public int getContentInsetRight() {
        t0 t0Var = this.u;
        if (t0Var != null) {
            return t0Var.c();
        }
        return 0;
    }

    public int getContentInsetStart() {
        t0 t0Var = this.u;
        if (t0Var != null) {
            return t0Var.d();
        }
        return 0;
    }

    public int getContentInsetStartWithNavigation() {
        int i2 = this.v;
        return i2 != Integer.MIN_VALUE ? i2 : getContentInsetStart();
    }

    public int getCurrentContentInsetEnd() {
        androidx.appcompat.view.menu.g gVarN;
        ActionMenuView actionMenuView = this.f530b;
        return actionMenuView != null && (gVarN = actionMenuView.N()) != null && gVarN.hasVisibleItems() ? Math.max(getContentInsetEnd(), Math.max(this.w, 0)) : getContentInsetEnd();
    }

    public int getCurrentContentInsetLeft() {
        return b.g.l.b0.D(this) == 1 ? getCurrentContentInsetEnd() : getCurrentContentInsetStart();
    }

    public int getCurrentContentInsetRight() {
        return b.g.l.b0.D(this) == 1 ? getCurrentContentInsetStart() : getCurrentContentInsetEnd();
    }

    public int getCurrentContentInsetStart() {
        return getNavigationIcon() != null ? Math.max(getContentInsetStart(), Math.max(this.v, 0)) : getContentInsetStart();
    }

    public Drawable getLogo() {
        ImageView imageView = this.f534f;
        if (imageView != null) {
            return imageView.getDrawable();
        }
        return null;
    }

    public CharSequence getLogoDescription() {
        ImageView imageView = this.f534f;
        if (imageView != null) {
            return imageView.getContentDescription();
        }
        return null;
    }

    public Menu getMenu() {
        j();
        return this.f530b.getMenu();
    }

    View getNavButtonView() {
        return this.f533e;
    }

    public CharSequence getNavigationContentDescription() {
        ImageButton imageButton = this.f533e;
        if (imageButton != null) {
            return imageButton.getContentDescription();
        }
        return null;
    }

    public Drawable getNavigationIcon() {
        ImageButton imageButton = this.f533e;
        if (imageButton != null) {
            return imageButton.getDrawable();
        }
        return null;
    }

    androidx.appcompat.widget.d getOuterActionMenuPresenter() {
        return this.M;
    }

    public Drawable getOverflowIcon() {
        j();
        return this.f530b.getOverflowIcon();
    }

    Context getPopupContext() {
        return this.k;
    }

    public int getPopupTheme() {
        return this.l;
    }

    public CharSequence getSubtitle() {
        return this.z;
    }

    final TextView getSubtitleTextView() {
        return this.f532d;
    }

    public CharSequence getTitle() {
        return this.y;
    }

    public int getTitleMarginBottom() {
        return this.t;
    }

    public int getTitleMarginEnd() {
        return this.r;
    }

    public int getTitleMarginStart() {
        return this.q;
    }

    public int getTitleMarginTop() {
        return this.s;
    }

    final TextView getTitleTextView() {
        return this.f531c;
    }

    public h0 getWrapper() {
        if (this.L == null) {
            this.L = new c1(this, true);
        }
        return this.L;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public e generateDefaultLayoutParams() {
        return new e(-2, -2);
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: n, reason: merged with bridge method [inline-methods] */
    public e generateLayoutParams(AttributeSet attributeSet) {
        return new e(getContext(), attributeSet);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: o, reason: merged with bridge method [inline-methods] */
    public e generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof e) {
            return new e((e) layoutParams);
        }
        if (layoutParams instanceof androidx.appcompat.app.a.C0009a) {
            return new e((androidx.appcompat.app.a.C0009a) layoutParams);
        }
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new e((ViewGroup.MarginLayoutParams) layoutParams) : new e(layoutParams);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(this.R);
    }

    @Override // android.view.View
    public boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.D = false;
        }
        if (!this.D) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.D = true;
            }
        }
        if (actionMasked == 10 || actionMasked == 3) {
            this.D = false;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0289  */
    /* JADX WARN: Code duplicated, block: B:102:0x028c  */
    /* JADX WARN: Code duplicated, block: B:105:0x029f A[LOOP:0: B:104:0x029d->B:105:0x029f, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:108:0x02c1 A[LOOP:1: B:107:0x02bf->B:108:0x02c1, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:112:0x02eb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:113:0x02ed  */
    /* JADX WARN: Code duplicated, block: B:114:0x02f1  */
    /* JADX WARN: Code duplicated, block: B:117:0x02fa A[LOOP:2: B:116:0x02f8->B:117:0x02fa, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:19:0x005f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x0061  */
    /* JADX WARN: Code duplicated, block: B:21:0x0068  */
    /* JADX WARN: Code duplicated, block: B:24:0x0076 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:25:0x0078  */
    /* JADX WARN: Code duplicated, block: B:26:0x007f  */
    /* JADX WARN: Code duplicated, block: B:29:0x00b3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:30:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:31:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:34:0x00ca A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:36:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:39:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:40:0x0100  */
    /* JADX WARN: Code duplicated, block: B:42:0x0105  */
    /* JADX WARN: Code duplicated, block: B:43:0x011d  */
    /* JADX WARN: Code duplicated, block: B:49:0x012b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x012d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0130  */
    /* JADX WARN: Code duplicated, block: B:53:0x0134  */
    /* JADX WARN: Code duplicated, block: B:54:0x0137  */
    /* JADX WARN: Code duplicated, block: B:57:0x0147  */
    /* JADX WARN: Code duplicated, block: B:59:0x014f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:66:0x0168  */
    /* JADX WARN: Code duplicated, block: B:68:0x016c  */
    /* JADX WARN: Code duplicated, block: B:70:0x017e  */
    /* JADX WARN: Code duplicated, block: B:71:0x0181  */
    /* JADX WARN: Code duplicated, block: B:73:0x018c  */
    /* JADX WARN: Code duplicated, block: B:75:0x0198  */
    /* JADX WARN: Code duplicated, block: B:76:0x01a6  */
    /* JADX WARN: Code duplicated, block: B:78:0x01b7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:79:0x01b9  */
    /* JADX WARN: Code duplicated, block: B:80:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:83:0x01d0  */
    /* JADX WARN: Code duplicated, block: B:84:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:86:0x01f7  */
    /* JADX WARN: Code duplicated, block: B:87:0x021b  */
    /* JADX WARN: Code duplicated, block: B:89:0x021e  */
    /* JADX WARN: Code duplicated, block: B:91:0x0227 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:92:0x0229  */
    /* JADX WARN: Code duplicated, block: B:93:0x022d  */
    /* JADX WARN: Code duplicated, block: B:96:0x0241  */
    /* JADX WARN: Code duplicated, block: B:97:0x0264  */
    /* JADX WARN: Code duplicated, block: B:99:0x0267  */
    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        int iC;
        int iD;
        int iMax;
        int iMin;
        boolean zP;
        boolean zP2;
        int measuredHeight;
        TextView textView;
        TextView textView2;
        e eVar;
        e eVar2;
        boolean z2;
        int i6;
        int i7;
        int paddingTop;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int iMax2;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int size;
        int i20;
        int i21;
        int size2;
        int i22;
        int i23;
        int i24;
        int size3;
        boolean z3 = b.g.l.b0.D(this) == 1;
        int width = getWidth();
        int height = getHeight();
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int paddingTop2 = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int i25 = width - paddingRight;
        int[] iArr = this.G;
        iArr[1] = 0;
        iArr[0] = 0;
        int iE = b.g.l.b0.E(this);
        int iMin2 = iE >= 0 ? Math.min(iE, i5 - i3) : 0;
        if (P(this.f533e)) {
            if (z3) {
                iD = D(this.f533e, i25, iArr, iMin2);
                iC = paddingLeft;
            } else {
                iC = C(this.f533e, paddingLeft, iArr, iMin2);
            }
            if (P(this.f537i)) {
                if (z3) {
                    iD = D(this.f537i, iD, iArr, iMin2);
                } else {
                    iC = C(this.f537i, iC, iArr, iMin2);
                }
            }
            if (P(this.f530b)) {
                if (z3) {
                    iC = C(this.f530b, iC, iArr, iMin2);
                } else {
                    iD = D(this.f530b, iD, iArr, iMin2);
                }
            }
            int currentContentInsetLeft = getCurrentContentInsetLeft();
            int currentContentInsetRight = getCurrentContentInsetRight();
            iArr[0] = Math.max(0, currentContentInsetLeft - iC);
            iArr[1] = Math.max(0, currentContentInsetRight - (i25 - iD));
            iMax = Math.max(iC, currentContentInsetLeft);
            iMin = Math.min(iD, i25 - currentContentInsetRight);
            if (P(this.j)) {
                if (z3) {
                    iMin = D(this.j, iMin, iArr, iMin2);
                } else {
                    iMax = C(this.j, iMax, iArr, iMin2);
                }
            }
            if (P(this.f534f)) {
                if (z3) {
                    iMin = D(this.f534f, iMin, iArr, iMin2);
                } else {
                    iMax = C(this.f534f, iMax, iArr, iMin2);
                }
            }
            zP = P(this.f531c);
            zP2 = P(this.f532d);
            if (zP) {
                e eVar3 = (e) this.f531c.getLayoutParams();
                measuredHeight = ((ViewGroup.MarginLayoutParams) eVar3).topMargin + this.f531c.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) eVar3).bottomMargin + 0;
            } else {
                measuredHeight = 0;
            }
            if (zP2) {
                e eVar4 = (e) this.f532d.getLayoutParams();
                measuredHeight += ((ViewGroup.MarginLayoutParams) eVar4).topMargin + this.f532d.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) eVar4).bottomMargin;
            }
            if (!zP || zP2) {
                if (zP) {
                    textView = this.f531c;
                } else {
                    textView = this.f532d;
                }
                if (zP2) {
                    textView2 = this.f532d;
                } else {
                    textView2 = this.f531c;
                }
                eVar = (e) textView.getLayoutParams();
                eVar2 = (e) textView2.getLayoutParams();
                z2 = (!zP && this.f531c.getMeasuredWidth() > 0) || (zP2 && this.f532d.getMeasuredWidth() > 0);
                i6 = this.x & 112;
                i7 = paddingLeft;
                if (i6 == 48) {
                    paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) eVar).topMargin + this.s;
                } else if (i6 != 80) {
                    iMax2 = (((height - paddingTop2) - paddingBottom) - measuredHeight) / 2;
                    i15 = ((ViewGroup.MarginLayoutParams) eVar).topMargin;
                    i16 = this.s;
                    if (iMax2 < i15 + i16) {
                        iMax2 = i15 + i16;
                    } else {
                        i17 = (((height - paddingBottom) - measuredHeight) - iMax2) - paddingTop2;
                        i18 = ((ViewGroup.MarginLayoutParams) eVar).bottomMargin;
                        i19 = this.t;
                        if (i17 < i18 + i19) {
                            iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) eVar2).bottomMargin + i19) - i17));
                        }
                    }
                    paddingTop = paddingTop2 + iMax2;
                } else {
                    paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) eVar2).bottomMargin) - this.t) - measuredHeight;
                }
                if (z3) {
                    if (z2) {
                        i12 = this.q;
                    } else {
                        i12 = 0;
                    }
                    int i26 = i12 - iArr[1];
                    iMin -= Math.max(0, i26);
                    iArr[1] = Math.max(0, -i26);
                    if (zP) {
                        e eVar5 = (e) this.f531c.getLayoutParams();
                        int measuredWidth = iMin - this.f531c.getMeasuredWidth();
                        int measuredHeight2 = this.f531c.getMeasuredHeight() + paddingTop;
                        this.f531c.layout(measuredWidth, paddingTop, iMin, measuredHeight2);
                        i13 = measuredWidth - this.r;
                        paddingTop = measuredHeight2 + ((ViewGroup.MarginLayoutParams) eVar5).bottomMargin;
                    } else {
                        i13 = iMin;
                    }
                    if (zP2) {
                        int i27 = paddingTop + ((ViewGroup.MarginLayoutParams) ((e) this.f532d.getLayoutParams())).topMargin;
                        this.f532d.layout(iMin - this.f532d.getMeasuredWidth(), i27, iMin, this.f532d.getMeasuredHeight() + i27);
                        i14 = iMin - this.r;
                    } else {
                        i14 = iMin;
                    }
                    if (z2) {
                        iMin = Math.min(i13, i14);
                    }
                    iMax = iMax;
                } else {
                    if (z2) {
                        i9 = this.q;
                        i8 = 0;
                    } else {
                        i8 = 0;
                        i9 = 0;
                    }
                    int i28 = i9 - iArr[i8];
                    iMax += Math.max(i8, i28);
                    iArr[i8] = Math.max(i8, -i28);
                    if (zP) {
                        e eVar6 = (e) this.f531c.getLayoutParams();
                        int measuredWidth2 = this.f531c.getMeasuredWidth() + iMax;
                        int measuredHeight3 = this.f531c.getMeasuredHeight() + paddingTop;
                        this.f531c.layout(iMax, paddingTop, measuredWidth2, measuredHeight3);
                        i10 = measuredWidth2 + this.r;
                        paddingTop = measuredHeight3 + ((ViewGroup.MarginLayoutParams) eVar6).bottomMargin;
                    } else {
                        i10 = iMax;
                    }
                    if (zP2) {
                        int i29 = paddingTop + ((ViewGroup.MarginLayoutParams) ((e) this.f532d.getLayoutParams())).topMargin;
                        int measuredWidth3 = this.f532d.getMeasuredWidth() + iMax;
                        this.f532d.layout(iMax, i29, measuredWidth3, this.f532d.getMeasuredHeight() + i29);
                        i11 = measuredWidth3 + this.r;
                    } else {
                        i11 = iMax;
                    }
                    if (z2) {
                        iMax = Math.max(i10, i11);
                    }
                }
                b(this.E, 3);
                size = this.E.size();
                for (i20 = 0; i20 < size; i20++) {
                    iMax = C(this.E.get(i20), iMax, iArr, iMin2);
                }
                i21 = iMin2;
                b(this.E, 5);
                size2 = this.E.size();
                for (i22 = 0; i22 < size2; i22++) {
                    iMin = D(this.E.get(i22), iMin, iArr, i21);
                }
                b(this.E, 1);
                int iU = u(this.E, iArr);
                i23 = (i7 + (((width - i7) - paddingRight) / 2)) - (iU / 2);
                i24 = iU + i23;
                if (i23 >= iMax) {
                    if (i24 > iMin) {
                        iMax = i23 - (i24 - iMin);
                    } else {
                        iMax = i23;
                    }
                }
                size3 = this.E.size();
                while (i8 < size3) {
                    iMax = C(this.E.get(i8), iMax, iArr, i21);
                    i8++;
                }
                this.E.clear();
            }
            i7 = paddingLeft;
            iMin2 = iMin2;
            i8 = 0;
            b(this.E, 3);
            size = this.E.size();
            while (i20 < size) {
                iMax = C(this.E.get(i20), iMax, iArr, iMin2);
            }
            i21 = iMin2;
            b(this.E, 5);
            size2 = this.E.size();
            while (i22 < size2) {
                iMin = D(this.E.get(i22), iMin, iArr, i21);
            }
            b(this.E, 1);
            int iU2 = u(this.E, iArr);
            i23 = (i7 + (((width - i7) - paddingRight) / 2)) - (iU2 / 2);
            i24 = iU2 + i23;
            if (i23 >= iMax) {
                if (i24 > iMin) {
                    iMax = i23 - (i24 - iMin);
                } else {
                    iMax = i23;
                }
            }
            size3 = this.E.size();
            while (i8 < size3) {
                iMax = C(this.E.get(i8), iMax, iArr, i21);
                i8++;
            }
            this.E.clear();
        }
        iC = paddingLeft;
        iD = i25;
        if (P(this.f537i)) {
            if (z3) {
                iD = D(this.f537i, iD, iArr, iMin2);
            } else {
                iC = C(this.f537i, iC, iArr, iMin2);
            }
        }
        if (P(this.f530b)) {
            if (z3) {
                iC = C(this.f530b, iC, iArr, iMin2);
            } else {
                iD = D(this.f530b, iD, iArr, iMin2);
            }
        }
        int currentContentInsetLeft2 = getCurrentContentInsetLeft();
        int currentContentInsetRight2 = getCurrentContentInsetRight();
        iArr[0] = Math.max(0, currentContentInsetLeft2 - iC);
        iArr[1] = Math.max(0, currentContentInsetRight2 - (i25 - iD));
        iMax = Math.max(iC, currentContentInsetLeft2);
        iMin = Math.min(iD, i25 - currentContentInsetRight2);
        if (P(this.j)) {
            if (z3) {
                iMin = D(this.j, iMin, iArr, iMin2);
            } else {
                iMax = C(this.j, iMax, iArr, iMin2);
            }
        }
        if (P(this.f534f)) {
            if (z3) {
                iMin = D(this.f534f, iMin, iArr, iMin2);
            } else {
                iMax = C(this.f534f, iMax, iArr, iMin2);
            }
        }
        zP = P(this.f531c);
        zP2 = P(this.f532d);
        if (zP) {
            e eVar7 = (e) this.f531c.getLayoutParams();
            measuredHeight = ((ViewGroup.MarginLayoutParams) eVar7).topMargin + this.f531c.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) eVar7).bottomMargin + 0;
        } else {
            measuredHeight = 0;
        }
        if (zP2) {
            e eVar8 = (e) this.f532d.getLayoutParams();
            measuredHeight += ((ViewGroup.MarginLayoutParams) eVar8).topMargin + this.f532d.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) eVar8).bottomMargin;
        }
        if (zP) {
            if (zP) {
                textView = this.f531c;
            } else {
                textView = this.f532d;
            }
            if (zP2) {
                textView2 = this.f532d;
            } else {
                textView2 = this.f531c;
            }
            eVar = (e) textView.getLayoutParams();
            eVar2 = (e) textView2.getLayoutParams();
            if (zP) {
            }
            i6 = this.x & 112;
            i7 = paddingLeft;
            if (i6 == 48) {
                paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) eVar).topMargin + this.s;
            } else if (i6 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - measuredHeight) / 2;
                i15 = ((ViewGroup.MarginLayoutParams) eVar).topMargin;
                i16 = this.s;
                if (iMax2 < i15 + i16) {
                    iMax2 = i15 + i16;
                } else {
                    i17 = (((height - paddingBottom) - measuredHeight) - iMax2) - paddingTop2;
                    i18 = ((ViewGroup.MarginLayoutParams) eVar).bottomMargin;
                    i19 = this.t;
                    if (i17 < i18 + i19) {
                        iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) eVar2).bottomMargin + i19) - i17));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) eVar2).bottomMargin) - this.t) - measuredHeight;
            }
            if (z3) {
                if (z2) {
                    i12 = this.q;
                } else {
                    i12 = 0;
                }
                int i210 = i12 - iArr[1];
                iMin -= Math.max(0, i210);
                iArr[1] = Math.max(0, -i210);
                if (zP) {
                    e eVar9 = (e) this.f531c.getLayoutParams();
                    int measuredWidth4 = iMin - this.f531c.getMeasuredWidth();
                    int measuredHeight4 = this.f531c.getMeasuredHeight() + paddingTop;
                    this.f531c.layout(measuredWidth4, paddingTop, iMin, measuredHeight4);
                    i13 = measuredWidth4 - this.r;
                    paddingTop = measuredHeight4 + ((ViewGroup.MarginLayoutParams) eVar9).bottomMargin;
                } else {
                    i13 = iMin;
                }
                if (zP2) {
                    int i211 = paddingTop + ((ViewGroup.MarginLayoutParams) ((e) this.f532d.getLayoutParams())).topMargin;
                    this.f532d.layout(iMin - this.f532d.getMeasuredWidth(), i211, iMin, this.f532d.getMeasuredHeight() + i211);
                    i14 = iMin - this.r;
                } else {
                    i14 = iMin;
                }
                if (z2) {
                    iMin = Math.min(i13, i14);
                }
                iMax = iMax;
                i8 = 0;
            } else {
                if (z2) {
                    i9 = this.q;
                    i8 = 0;
                } else {
                    i8 = 0;
                    i9 = 0;
                }
                int i212 = i9 - iArr[i8];
                iMax += Math.max(i8, i212);
                iArr[i8] = Math.max(i8, -i212);
                if (zP) {
                    e eVar10 = (e) this.f531c.getLayoutParams();
                    int measuredWidth5 = this.f531c.getMeasuredWidth() + iMax;
                    int measuredHeight5 = this.f531c.getMeasuredHeight() + paddingTop;
                    this.f531c.layout(iMax, paddingTop, measuredWidth5, measuredHeight5);
                    i10 = measuredWidth5 + this.r;
                    paddingTop = measuredHeight5 + ((ViewGroup.MarginLayoutParams) eVar10).bottomMargin;
                } else {
                    i10 = iMax;
                }
                if (zP2) {
                    int i213 = paddingTop + ((ViewGroup.MarginLayoutParams) ((e) this.f532d.getLayoutParams())).topMargin;
                    int measuredWidth6 = this.f532d.getMeasuredWidth() + iMax;
                    this.f532d.layout(iMax, i213, measuredWidth6, this.f532d.getMeasuredHeight() + i213);
                    i11 = measuredWidth6 + this.r;
                } else {
                    i11 = iMax;
                }
                if (z2) {
                    iMax = Math.max(i10, i11);
                }
            }
        } else {
            if (zP) {
                textView = this.f531c;
            } else {
                textView = this.f532d;
            }
            if (zP2) {
                textView2 = this.f532d;
            } else {
                textView2 = this.f531c;
            }
            eVar = (e) textView.getLayoutParams();
            eVar2 = (e) textView2.getLayoutParams();
            if (zP) {
            }
            i6 = this.x & 112;
            i7 = paddingLeft;
            if (i6 == 48) {
                paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) eVar).topMargin + this.s;
            } else if (i6 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - measuredHeight) / 2;
                i15 = ((ViewGroup.MarginLayoutParams) eVar).topMargin;
                i16 = this.s;
                if (iMax2 < i15 + i16) {
                    iMax2 = i15 + i16;
                } else {
                    i17 = (((height - paddingBottom) - measuredHeight) - iMax2) - paddingTop2;
                    i18 = ((ViewGroup.MarginLayoutParams) eVar).bottomMargin;
                    i19 = this.t;
                    if (i17 < i18 + i19) {
                        iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) eVar2).bottomMargin + i19) - i17));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) eVar2).bottomMargin) - this.t) - measuredHeight;
            }
            if (z3) {
                if (z2) {
                    i12 = this.q;
                } else {
                    i12 = 0;
                }
                int i214 = i12 - iArr[1];
                iMin -= Math.max(0, i214);
                iArr[1] = Math.max(0, -i214);
                if (zP) {
                    e eVar11 = (e) this.f531c.getLayoutParams();
                    int measuredWidth7 = iMin - this.f531c.getMeasuredWidth();
                    int measuredHeight6 = this.f531c.getMeasuredHeight() + paddingTop;
                    this.f531c.layout(measuredWidth7, paddingTop, iMin, measuredHeight6);
                    i13 = measuredWidth7 - this.r;
                    paddingTop = measuredHeight6 + ((ViewGroup.MarginLayoutParams) eVar11).bottomMargin;
                } else {
                    i13 = iMin;
                }
                if (zP2) {
                    int i215 = paddingTop + ((ViewGroup.MarginLayoutParams) ((e) this.f532d.getLayoutParams())).topMargin;
                    this.f532d.layout(iMin - this.f532d.getMeasuredWidth(), i215, iMin, this.f532d.getMeasuredHeight() + i215);
                    i14 = iMin - this.r;
                } else {
                    i14 = iMin;
                }
                if (z2) {
                    iMin = Math.min(i13, i14);
                }
                iMax = iMax;
                i8 = 0;
            } else {
                if (z2) {
                    i9 = this.q;
                    i8 = 0;
                } else {
                    i8 = 0;
                    i9 = 0;
                }
                int i216 = i9 - iArr[i8];
                iMax += Math.max(i8, i216);
                iArr[i8] = Math.max(i8, -i216);
                if (zP) {
                    e eVar12 = (e) this.f531c.getLayoutParams();
                    int measuredWidth8 = this.f531c.getMeasuredWidth() + iMax;
                    int measuredHeight7 = this.f531c.getMeasuredHeight() + paddingTop;
                    this.f531c.layout(iMax, paddingTop, measuredWidth8, measuredHeight7);
                    i10 = measuredWidth8 + this.r;
                    paddingTop = measuredHeight7 + ((ViewGroup.MarginLayoutParams) eVar12).bottomMargin;
                } else {
                    i10 = iMax;
                }
                if (zP2) {
                    int i217 = paddingTop + ((ViewGroup.MarginLayoutParams) ((e) this.f532d.getLayoutParams())).topMargin;
                    int measuredWidth9 = this.f532d.getMeasuredWidth() + iMax;
                    this.f532d.layout(iMax, i217, measuredWidth9, this.f532d.getMeasuredHeight() + i217);
                    i11 = measuredWidth9 + this.r;
                } else {
                    i11 = iMax;
                }
                if (z2) {
                    iMax = Math.max(i10, i11);
                }
            }
        }
        b(this.E, 3);
        size = this.E.size();
        while (i20 < size) {
            iMax = C(this.E.get(i20), iMax, iArr, iMin2);
        }
        i21 = iMin2;
        b(this.E, 5);
        size2 = this.E.size();
        while (i22 < size2) {
            iMin = D(this.E.get(i22), iMin, iArr, i21);
        }
        b(this.E, 1);
        int iU3 = u(this.E, iArr);
        i23 = (i7 + (((width - i7) - paddingRight) / 2)) - (iU3 / 2);
        i24 = iU3 + i23;
        if (i23 >= iMax) {
            if (i24 > iMin) {
                iMax = i23 - (i24 - iMin);
            } else {
                iMax = i23;
            }
        }
        size3 = this.E.size();
        while (i8 < size3) {
            iMax = C(this.E.get(i8), iMax, iArr, i21);
            i8++;
        }
        this.E.clear();
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        char c2;
        char c3;
        int measuredWidth;
        int iMax;
        int iCombineMeasuredStates;
        int measuredWidth2;
        int iCombineMeasuredStates2;
        int iMax2;
        int measuredHeight;
        int[] iArr = this.G;
        if (h1.b(this)) {
            c2 = 1;
            c3 = 0;
        } else {
            c2 = 0;
            c3 = 1;
        }
        if (P(this.f533e)) {
            F(this.f533e, i2, 0, i3, 0, this.p);
            measuredWidth = this.f533e.getMeasuredWidth() + s(this.f533e);
            iMax = Math.max(0, this.f533e.getMeasuredHeight() + t(this.f533e));
            iCombineMeasuredStates = View.combineMeasuredStates(0, this.f533e.getMeasuredState());
        } else {
            measuredWidth = 0;
            iMax = 0;
            iCombineMeasuredStates = 0;
        }
        if (P(this.f537i)) {
            F(this.f537i, i2, 0, i3, 0, this.p);
            measuredWidth = this.f537i.getMeasuredWidth() + s(this.f537i);
            iMax = Math.max(iMax, this.f537i.getMeasuredHeight() + t(this.f537i));
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f537i.getMeasuredState());
        }
        int currentContentInsetStart = getCurrentContentInsetStart();
        int iMax3 = 0 + Math.max(currentContentInsetStart, measuredWidth);
        iArr[c2] = Math.max(0, currentContentInsetStart - measuredWidth);
        if (P(this.f530b)) {
            F(this.f530b, i2, iMax3, i3, 0, this.p);
            measuredWidth2 = this.f530b.getMeasuredWidth() + s(this.f530b);
            iMax = Math.max(iMax, this.f530b.getMeasuredHeight() + t(this.f530b));
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f530b.getMeasuredState());
        } else {
            measuredWidth2 = 0;
        }
        int currentContentInsetEnd = getCurrentContentInsetEnd();
        int iMax4 = iMax3 + Math.max(currentContentInsetEnd, measuredWidth2);
        iArr[c3] = Math.max(0, currentContentInsetEnd - measuredWidth2);
        if (P(this.j)) {
            iMax4 += E(this.j, i2, iMax4, i3, 0, iArr);
            iMax = Math.max(iMax, this.j.getMeasuredHeight() + t(this.j));
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.j.getMeasuredState());
        }
        if (P(this.f534f)) {
            iMax4 += E(this.f534f, i2, iMax4, i3, 0, iArr);
            iMax = Math.max(iMax, this.f534f.getMeasuredHeight() + t(this.f534f));
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f534f.getMeasuredState());
        }
        int childCount = getChildCount();
        for (int i4 = 0; i4 < childCount; i4++) {
            View childAt = getChildAt(i4);
            if (((e) childAt.getLayoutParams()).f544b == 0 && P(childAt)) {
                iMax4 += E(childAt, i2, iMax4, i3, 0, iArr);
                iMax = Math.max(iMax, childAt.getMeasuredHeight() + t(childAt));
                iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, childAt.getMeasuredState());
            }
        }
        int i5 = this.s + this.t;
        int i6 = this.q + this.r;
        if (P(this.f531c)) {
            E(this.f531c, i2, iMax4 + i6, i3, i5, iArr);
            int measuredWidth3 = this.f531c.getMeasuredWidth() + s(this.f531c);
            measuredHeight = this.f531c.getMeasuredHeight() + t(this.f531c);
            iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates, this.f531c.getMeasuredState());
            iMax2 = measuredWidth3;
        } else {
            iCombineMeasuredStates2 = iCombineMeasuredStates;
            iMax2 = 0;
            measuredHeight = 0;
        }
        if (P(this.f532d)) {
            iMax2 = Math.max(iMax2, E(this.f532d, i2, iMax4 + i6, i3, measuredHeight + i5, iArr));
            measuredHeight += this.f532d.getMeasuredHeight() + t(this.f532d);
            iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates2, this.f532d.getMeasuredState());
        }
        int iMax5 = Math.max(iMax, measuredHeight);
        setMeasuredDimension(View.resolveSizeAndState(Math.max(iMax4 + iMax2 + getPaddingLeft() + getPaddingRight(), getSuggestedMinimumWidth()), i2, (-16777216) & iCombineMeasuredStates2), O() ? 0 : View.resolveSizeAndState(Math.max(iMax5 + getPaddingTop() + getPaddingBottom(), getSuggestedMinimumHeight()), i3, iCombineMeasuredStates2 << 16));
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        MenuItem menuItemFindItem;
        if (!(parcelable instanceof g)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        g gVar = (g) parcelable;
        super.onRestoreInstanceState(gVar.j());
        ActionMenuView actionMenuView = this.f530b;
        androidx.appcompat.view.menu.g gVarN = actionMenuView != null ? actionMenuView.N() : null;
        int i2 = gVar.f545d;
        if (i2 != 0 && this.N != null && gVarN != null && (menuItemFindItem = gVarN.findItem(i2)) != null) {
            menuItemFindItem.expandActionView();
        }
        if (gVar.f546e) {
            H();
        }
    }

    @Override // android.view.View
    public void onRtlPropertiesChanged(int i2) {
        if (Build.VERSION.SDK_INT >= 17) {
            super.onRtlPropertiesChanged(i2);
        }
        h();
        this.u.f(i2 == 1);
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        androidx.appcompat.view.menu.i iVar;
        g gVar = new g(super.onSaveInstanceState());
        d dVar = this.N;
        if (dVar != null && (iVar = dVar.f542c) != null) {
            gVar.f545d = iVar.getItemId();
        }
        gVar.f546e = B();
        return gVar;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.C = false;
        }
        if (!this.C) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.C = true;
            }
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.C = false;
        }
        return true;
    }

    public void setCollapseContentDescription(int i2) {
        setCollapseContentDescription(i2 != 0 ? getContext().getText(i2) : null);
    }

    public void setCollapseIcon(int i2) {
        setCollapseIcon(b.a.k.a.a.b(getContext(), i2));
    }

    public void setCollapsible(boolean z) {
        this.Q = z;
        requestLayout();
    }

    public void setContentInsetEndWithActions(int i2) {
        if (i2 < 0) {
            i2 = Integer.MIN_VALUE;
        }
        if (i2 != this.w) {
            this.w = i2;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setContentInsetStartWithNavigation(int i2) {
        if (i2 < 0) {
            i2 = Integer.MIN_VALUE;
        }
        if (i2 != this.v) {
            this.v = i2;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setLogo(int i2) {
        setLogo(b.a.k.a.a.b(getContext(), i2));
    }

    public void setLogoDescription(int i2) {
        setLogoDescription(getContext().getText(i2));
    }

    public void setNavigationContentDescription(int i2) {
        setNavigationContentDescription(i2 != 0 ? getContext().getText(i2) : null);
    }

    public void setNavigationIcon(int i2) {
        setNavigationIcon(b.a.k.a.a.b(getContext(), i2));
    }

    public void setNavigationOnClickListener(View.OnClickListener onClickListener) {
        l();
        this.f533e.setOnClickListener(onClickListener);
    }

    public void setOnMenuItemClickListener(f fVar) {
        this.J = fVar;
    }

    public void setOverflowIcon(Drawable drawable) {
        j();
        this.f530b.setOverflowIcon(drawable);
    }

    public void setPopupTheme(int i2) {
        if (this.l != i2) {
            this.l = i2;
            if (i2 == 0) {
                this.k = getContext();
            } else {
                this.k = new ContextThemeWrapper(getContext(), i2);
            }
        }
    }

    public void setSubtitle(int i2) {
        setSubtitle(getContext().getText(i2));
    }

    public void setSubtitleTextColor(int i2) {
        setSubtitleTextColor(ColorStateList.valueOf(i2));
    }

    public void setTitle(int i2) {
        setTitle(getContext().getText(i2));
    }

    public void setTitleMarginBottom(int i2) {
        this.t = i2;
        requestLayout();
    }

    public void setTitleMarginEnd(int i2) {
        this.r = i2;
        requestLayout();
    }

    public void setTitleMarginStart(int i2) {
        this.q = i2;
        requestLayout();
    }

    public void setTitleMarginTop(int i2) {
        this.s = i2;
        requestLayout();
    }

    public void setTitleTextColor(int i2) {
        setTitleTextColor(ColorStateList.valueOf(i2));
    }

    public boolean v() {
        d dVar = this.N;
        return (dVar == null || dVar.f542c == null) ? false : true;
    }

    public boolean w() {
        ActionMenuView actionMenuView = this.f530b;
        return actionMenuView != null && actionMenuView.H();
    }

    public void x(int i2) {
        getMenuInflater().inflate(i2, getMenu());
    }

    public void y() {
        Iterator<MenuItem> it = this.I.iterator();
        while (it.hasNext()) {
            getMenu().removeItem(it.next().getItemId());
        }
        G();
    }

    public static class e extends androidx.appcompat.app.a.C0009a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f544b;

        public e(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f544b = 0;
        }

        void a(ViewGroup.MarginLayoutParams marginLayoutParams) {
            ((ViewGroup.MarginLayoutParams) this).leftMargin = marginLayoutParams.leftMargin;
            ((ViewGroup.MarginLayoutParams) this).topMargin = marginLayoutParams.topMargin;
            ((ViewGroup.MarginLayoutParams) this).rightMargin = marginLayoutParams.rightMargin;
            ((ViewGroup.MarginLayoutParams) this).bottomMargin = marginLayoutParams.bottomMargin;
        }

        public e(int i2, int i3) {
            super(i2, i3);
            this.f544b = 0;
            this.f193a = 8388627;
        }

        public e(e eVar) {
            super((androidx.appcompat.app.a.C0009a) eVar);
            this.f544b = 0;
            this.f544b = eVar.f544b;
        }

        public e(androidx.appcompat.app.a.C0009a c0009a) {
            super(c0009a);
            this.f544b = 0;
        }

        public e(ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f544b = 0;
            a(marginLayoutParams);
        }

        public e(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f544b = 0;
        }
    }

    public Toolbar(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.x = 8388627;
        this.E = new ArrayList<>();
        this.F = new ArrayList<>();
        this.G = new int[2];
        this.H = new b.g.l.l(new Runnable() { // from class: androidx.appcompat.widget.a
            @Override // java.lang.Runnable
            public final void run() {
                this.f552b.y();
            }
        });
        this.I = new ArrayList<>();
        this.K = new a();
        this.R = new b();
        Context context2 = getContext();
        int[] iArr = b.a.j.n3;
        b1 b1VarV = b1.v(context2, attributeSet, iArr, i2, 0);
        b.g.l.b0.o0(this, context, iArr, attributeSet, b1VarV.r(), i2, 0);
        this.m = b1VarV.n(b.a.j.P3, 0);
        this.n = b1VarV.n(b.a.j.G3, 0);
        this.x = b1VarV.l(b.a.j.o3, this.x);
        this.o = b1VarV.l(b.a.j.p3, 48);
        int iE = b1VarV.e(b.a.j.J3, 0);
        int i3 = b.a.j.O3;
        iE = b1VarV.s(i3) ? b1VarV.e(i3, iE) : iE;
        this.t = iE;
        this.s = iE;
        this.r = iE;
        this.q = iE;
        int iE2 = b1VarV.e(b.a.j.M3, -1);
        if (iE2 >= 0) {
            this.q = iE2;
        }
        int iE3 = b1VarV.e(b.a.j.L3, -1);
        if (iE3 >= 0) {
            this.r = iE3;
        }
        int iE4 = b1VarV.e(b.a.j.N3, -1);
        if (iE4 >= 0) {
            this.s = iE4;
        }
        int iE5 = b1VarV.e(b.a.j.K3, -1);
        if (iE5 >= 0) {
            this.t = iE5;
        }
        this.p = b1VarV.f(b.a.j.A3, -1);
        int iE6 = b1VarV.e(b.a.j.w3, Integer.MIN_VALUE);
        int iE7 = b1VarV.e(b.a.j.s3, Integer.MIN_VALUE);
        int iF = b1VarV.f(b.a.j.u3, 0);
        int iF2 = b1VarV.f(b.a.j.v3, 0);
        h();
        this.u.e(iF, iF2);
        if (iE6 != Integer.MIN_VALUE || iE7 != Integer.MIN_VALUE) {
            this.u.g(iE6, iE7);
        }
        this.v = b1VarV.e(b.a.j.x3, Integer.MIN_VALUE);
        this.w = b1VarV.e(b.a.j.t3, Integer.MIN_VALUE);
        this.f535g = b1VarV.g(b.a.j.r3);
        this.f536h = b1VarV.p(b.a.j.q3);
        CharSequence charSequenceP = b1VarV.p(b.a.j.I3);
        if (!TextUtils.isEmpty(charSequenceP)) {
            setTitle(charSequenceP);
        }
        CharSequence charSequenceP2 = b1VarV.p(b.a.j.F3);
        if (!TextUtils.isEmpty(charSequenceP2)) {
            setSubtitle(charSequenceP2);
        }
        this.k = getContext();
        setPopupTheme(b1VarV.n(b.a.j.E3, 0));
        Drawable drawableG = b1VarV.g(b.a.j.D3);
        if (drawableG != null) {
            setNavigationIcon(drawableG);
        }
        CharSequence charSequenceP3 = b1VarV.p(b.a.j.C3);
        if (!TextUtils.isEmpty(charSequenceP3)) {
            setNavigationContentDescription(charSequenceP3);
        }
        Drawable drawableG2 = b1VarV.g(b.a.j.y3);
        if (drawableG2 != null) {
            setLogo(drawableG2);
        }
        CharSequence charSequenceP4 = b1VarV.p(b.a.j.z3);
        if (!TextUtils.isEmpty(charSequenceP4)) {
            setLogoDescription(charSequenceP4);
        }
        int i4 = b.a.j.Q3;
        if (b1VarV.s(i4)) {
            setTitleTextColor(b1VarV.c(i4));
        }
        int i5 = b.a.j.H3;
        if (b1VarV.s(i5)) {
            setSubtitleTextColor(b1VarV.c(i5));
        }
        int i6 = b.a.j.B3;
        if (b1VarV.s(i6)) {
            x(b1VarV.n(i6, 0));
        }
        b1VarV.w();
    }

    public void setCollapseContentDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence)) {
            g();
        }
        ImageButton imageButton = this.f537i;
        if (imageButton != null) {
            imageButton.setContentDescription(charSequence);
        }
    }

    public void setCollapseIcon(Drawable drawable) {
        if (drawable != null) {
            g();
            this.f537i.setImageDrawable(drawable);
        } else {
            ImageButton imageButton = this.f537i;
            if (imageButton != null) {
                imageButton.setImageDrawable(this.f535g);
            }
        }
    }

    public void setLogo(Drawable drawable) {
        if (drawable != null) {
            i();
            if (!z(this.f534f)) {
                c(this.f534f, true);
            }
        } else {
            ImageView imageView = this.f534f;
            if (imageView != null && z(imageView)) {
                removeView(this.f534f);
                this.F.remove(this.f534f);
            }
        }
        ImageView imageView2 = this.f534f;
        if (imageView2 != null) {
            imageView2.setImageDrawable(drawable);
        }
    }

    public void setLogoDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence)) {
            i();
        }
        ImageView imageView = this.f534f;
        if (imageView != null) {
            imageView.setContentDescription(charSequence);
        }
    }

    public void setNavigationContentDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence)) {
            l();
        }
        ImageButton imageButton = this.f533e;
        if (imageButton != null) {
            imageButton.setContentDescription(charSequence);
            d1.a(this.f533e, charSequence);
        }
    }

    public void setNavigationIcon(Drawable drawable) {
        if (drawable != null) {
            l();
            if (!z(this.f533e)) {
                c(this.f533e, true);
            }
        } else {
            ImageButton imageButton = this.f533e;
            if (imageButton != null && z(imageButton)) {
                removeView(this.f533e);
                this.F.remove(this.f533e);
            }
        }
        ImageButton imageButton2 = this.f533e;
        if (imageButton2 != null) {
            imageButton2.setImageDrawable(drawable);
        }
    }

    public void setSubtitle(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            TextView textView = this.f532d;
            if (textView != null && z(textView)) {
                removeView(this.f532d);
                this.F.remove(this.f532d);
            }
        } else {
            if (this.f532d == null) {
                Context context = getContext();
                d0 d0Var = new d0(context);
                this.f532d = d0Var;
                d0Var.setSingleLine();
                this.f532d.setEllipsize(TextUtils.TruncateAt.END);
                int i2 = this.n;
                if (i2 != 0) {
                    this.f532d.setTextAppearance(context, i2);
                }
                ColorStateList colorStateList = this.B;
                if (colorStateList != null) {
                    this.f532d.setTextColor(colorStateList);
                }
            }
            if (!z(this.f532d)) {
                c(this.f532d, true);
            }
        }
        TextView textView2 = this.f532d;
        if (textView2 != null) {
            textView2.setText(charSequence);
        }
        this.z = charSequence;
    }

    public void setSubtitleTextColor(ColorStateList colorStateList) {
        this.B = colorStateList;
        TextView textView = this.f532d;
        if (textView != null) {
            textView.setTextColor(colorStateList);
        }
    }

    public void setTitle(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            TextView textView = this.f531c;
            if (textView != null && z(textView)) {
                removeView(this.f531c);
                this.F.remove(this.f531c);
            }
        } else {
            if (this.f531c == null) {
                Context context = getContext();
                d0 d0Var = new d0(context);
                this.f531c = d0Var;
                d0Var.setSingleLine();
                this.f531c.setEllipsize(TextUtils.TruncateAt.END);
                int i2 = this.m;
                if (i2 != 0) {
                    this.f531c.setTextAppearance(context, i2);
                }
                ColorStateList colorStateList = this.A;
                if (colorStateList != null) {
                    this.f531c.setTextColor(colorStateList);
                }
            }
            if (!z(this.f531c)) {
                c(this.f531c, true);
            }
        }
        TextView textView2 = this.f531c;
        if (textView2 != null) {
            textView2.setText(charSequence);
        }
        this.y = charSequence;
    }

    public void setTitleTextColor(ColorStateList colorStateList) {
        this.A = colorStateList;
        TextView textView = this.f531c;
        if (textView != null) {
            textView.setTextColor(colorStateList);
        }
    }

    public static class g extends b.i.a.a {
        public static final Parcelable.Creator<g> CREATOR = new a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f545d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        boolean f546e;

        class a implements Parcelable.ClassLoaderCreator<g> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public g createFromParcel(Parcel parcel) {
                return new g(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public g createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new g(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
            public g[] newArray(int i2) {
                return new g[i2];
            }
        }

        public g(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f545d = parcel.readInt();
            this.f546e = parcel.readInt() != 0;
        }

        @Override // b.i.a.a, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeInt(this.f545d);
            parcel.writeInt(this.f546e ? 1 : 0);
        }

        public g(Parcelable parcelable) {
            super(parcelable);
        }
    }
}
