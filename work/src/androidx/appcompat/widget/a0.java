package androidx.appcompat.widget;

import android.R;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.PopupWindow;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.ThemedSpinnerAdapter;

/* JADX INFO: compiled from: AppCompatSpinner.java */
/* JADX INFO: loaded from: classes.dex */
public class a0 extends Spinner implements b.g.l.a0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f553b = {R.attr.spinnerMode};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final androidx.appcompat.widget.f f554c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Context f555d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private l0 f556e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private SpinnerAdapter f557f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final boolean f558g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private g f559h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    int f560i;
    final Rect j;

    /* JADX INFO: compiled from: AppCompatSpinner.java */
    class a extends l0 {
        final /* synthetic */ e k;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(View view, e eVar) {
            super(view);
            this.k = eVar;
        }

        @Override // androidx.appcompat.widget.l0
        public androidx.appcompat.view.menu.p b() {
            return this.k;
        }

        @Override // androidx.appcompat.widget.l0
        @SuppressLint({"SyntheticAccessor"})
        public boolean c() {
            if (a0.this.getInternalPopup().b()) {
                return true;
            }
            a0.this.b();
            return true;
        }
    }

    /* JADX INFO: compiled from: AppCompatSpinner.java */
    class b implements ViewTreeObserver.OnGlobalLayoutListener {
        b() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if (!a0.this.getInternalPopup().b()) {
                a0.this.b();
            }
            ViewTreeObserver viewTreeObserver = a0.this.getViewTreeObserver();
            if (viewTreeObserver != null) {
                if (Build.VERSION.SDK_INT >= 16) {
                    viewTreeObserver.removeOnGlobalLayoutListener(this);
                } else {
                    viewTreeObserver.removeGlobalOnLayoutListener(this);
                }
            }
        }
    }

    /* JADX INFO: compiled from: AppCompatSpinner.java */
    class c implements g, DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        androidx.appcompat.app.d f562b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private ListAdapter f563c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private CharSequence f564d;

        c() {
        }

        @Override // androidx.appcompat.widget.a0.g
        public boolean b() {
            androidx.appcompat.app.d dVar = this.f562b;
            if (dVar != null) {
                return dVar.isShowing();
            }
            return false;
        }

        @Override // androidx.appcompat.widget.a0.g
        public void c(Drawable drawable) {
            Log.e("AppCompatSpinner", "Cannot set popup background for MODE_DIALOG, ignoring");
        }

        @Override // androidx.appcompat.widget.a0.g
        public void d(int i2) {
            Log.e("AppCompatSpinner", "Cannot set horizontal offset for MODE_DIALOG, ignoring");
        }

        @Override // androidx.appcompat.widget.a0.g
        public void dismiss() {
            androidx.appcompat.app.d dVar = this.f562b;
            if (dVar != null) {
                dVar.dismiss();
                this.f562b = null;
            }
        }

        @Override // androidx.appcompat.widget.a0.g
        public int e() {
            return 0;
        }

        @Override // androidx.appcompat.widget.a0.g
        public void f(int i2, int i3) {
            if (this.f563c == null) {
                return;
            }
            androidx.appcompat.app.d.a aVar = new androidx.appcompat.app.d.a(a0.this.getPopupContext());
            CharSequence charSequence = this.f564d;
            if (charSequence != null) {
                aVar.q(charSequence);
            }
            androidx.appcompat.app.d dVarA = aVar.o(this.f563c, a0.this.getSelectedItemPosition(), this).a();
            this.f562b = dVarA;
            ListView listViewE = dVarA.e();
            if (Build.VERSION.SDK_INT >= 17) {
                listViewE.setTextDirection(i2);
                listViewE.setTextAlignment(i3);
            }
            this.f562b.show();
        }

        @Override // androidx.appcompat.widget.a0.g
        public int h() {
            return 0;
        }

        @Override // androidx.appcompat.widget.a0.g
        public Drawable j() {
            return null;
        }

        @Override // androidx.appcompat.widget.a0.g
        public CharSequence k() {
            return this.f564d;
        }

        @Override // androidx.appcompat.widget.a0.g
        public void m(CharSequence charSequence) {
            this.f564d = charSequence;
        }

        @Override // androidx.appcompat.widget.a0.g
        public void n(int i2) {
            Log.e("AppCompatSpinner", "Cannot set vertical offset for MODE_DIALOG, ignoring");
        }

        @Override // androidx.appcompat.widget.a0.g
        public void o(ListAdapter listAdapter) {
            this.f563c = listAdapter;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            a0.this.setSelection(i2);
            if (a0.this.getOnItemClickListener() != null) {
                a0.this.performItemClick(null, i2, this.f563c.getItemId(i2));
            }
            dismiss();
        }

        @Override // androidx.appcompat.widget.a0.g
        public void p(int i2) {
            Log.e("AppCompatSpinner", "Cannot set horizontal (original) offset for MODE_DIALOG, ignoring");
        }
    }

    /* JADX INFO: compiled from: AppCompatSpinner.java */
    private static class d implements ListAdapter, SpinnerAdapter {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private SpinnerAdapter f566b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private ListAdapter f567c;

        public d(SpinnerAdapter spinnerAdapter, Resources.Theme theme) {
            this.f566b = spinnerAdapter;
            if (spinnerAdapter instanceof ListAdapter) {
                this.f567c = (ListAdapter) spinnerAdapter;
            }
            if (theme != null) {
                if (Build.VERSION.SDK_INT >= 23 && (spinnerAdapter instanceof ThemedSpinnerAdapter)) {
                    ThemedSpinnerAdapter themedSpinnerAdapter = (ThemedSpinnerAdapter) spinnerAdapter;
                    if (themedSpinnerAdapter.getDropDownViewTheme() != theme) {
                        themedSpinnerAdapter.setDropDownViewTheme(theme);
                        return;
                    }
                    return;
                }
                if (spinnerAdapter instanceof x0) {
                    x0 x0Var = (x0) spinnerAdapter;
                    if (x0Var.getDropDownViewTheme() == null) {
                        x0Var.setDropDownViewTheme(theme);
                    }
                }
            }
        }

        @Override // android.widget.ListAdapter
        public boolean areAllItemsEnabled() {
            ListAdapter listAdapter = this.f567c;
            if (listAdapter != null) {
                return listAdapter.areAllItemsEnabled();
            }
            return true;
        }

        @Override // android.widget.Adapter
        public int getCount() {
            SpinnerAdapter spinnerAdapter = this.f566b;
            if (spinnerAdapter == null) {
                return 0;
            }
            return spinnerAdapter.getCount();
        }

        @Override // android.widget.SpinnerAdapter
        public View getDropDownView(int i2, View view, ViewGroup viewGroup) {
            SpinnerAdapter spinnerAdapter = this.f566b;
            if (spinnerAdapter == null) {
                return null;
            }
            return spinnerAdapter.getDropDownView(i2, view, viewGroup);
        }

        @Override // android.widget.Adapter
        public Object getItem(int i2) {
            SpinnerAdapter spinnerAdapter = this.f566b;
            if (spinnerAdapter == null) {
                return null;
            }
            return spinnerAdapter.getItem(i2);
        }

        @Override // android.widget.Adapter
        public long getItemId(int i2) {
            SpinnerAdapter spinnerAdapter = this.f566b;
            if (spinnerAdapter == null) {
                return -1L;
            }
            return spinnerAdapter.getItemId(i2);
        }

        @Override // android.widget.Adapter
        public int getItemViewType(int i2) {
            return 0;
        }

        @Override // android.widget.Adapter
        public View getView(int i2, View view, ViewGroup viewGroup) {
            return getDropDownView(i2, view, viewGroup);
        }

        @Override // android.widget.Adapter
        public int getViewTypeCount() {
            return 1;
        }

        @Override // android.widget.Adapter
        public boolean hasStableIds() {
            SpinnerAdapter spinnerAdapter = this.f566b;
            return spinnerAdapter != null && spinnerAdapter.hasStableIds();
        }

        @Override // android.widget.Adapter
        public boolean isEmpty() {
            return getCount() == 0;
        }

        @Override // android.widget.ListAdapter
        public boolean isEnabled(int i2) {
            ListAdapter listAdapter = this.f567c;
            if (listAdapter != null) {
                return listAdapter.isEnabled(i2);
            }
            return true;
        }

        @Override // android.widget.Adapter
        public void registerDataSetObserver(DataSetObserver dataSetObserver) {
            SpinnerAdapter spinnerAdapter = this.f566b;
            if (spinnerAdapter != null) {
                spinnerAdapter.registerDataSetObserver(dataSetObserver);
            }
        }

        @Override // android.widget.Adapter
        public void unregisterDataSetObserver(DataSetObserver dataSetObserver) {
            SpinnerAdapter spinnerAdapter = this.f566b;
            if (spinnerAdapter != null) {
                spinnerAdapter.unregisterDataSetObserver(dataSetObserver);
            }
        }
    }

    /* JADX INFO: compiled from: AppCompatSpinner.java */
    class e extends n0 implements g {
        private CharSequence K;
        ListAdapter L;
        private final Rect M;
        private int N;

        /* JADX INFO: compiled from: AppCompatSpinner.java */
        class a implements AdapterView.OnItemClickListener {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ a0 f568b;

            a(a0 a0Var) {
                this.f568b = a0Var;
            }

            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
                a0.this.setSelection(i2);
                if (a0.this.getOnItemClickListener() != null) {
                    e eVar = e.this;
                    a0.this.performItemClick(view, i2, eVar.L.getItemId(i2));
                }
                e.this.dismiss();
            }
        }

        /* JADX INFO: compiled from: AppCompatSpinner.java */
        class b implements ViewTreeObserver.OnGlobalLayoutListener {
            b() {
            }

            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                e eVar = e.this;
                if (!eVar.U(a0.this)) {
                    e.this.dismiss();
                } else {
                    e.this.S();
                    e.super.g();
                }
            }
        }

        /* JADX INFO: compiled from: AppCompatSpinner.java */
        class c implements PopupWindow.OnDismissListener {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ ViewTreeObserver.OnGlobalLayoutListener f571b;

            c(ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener) {
                this.f571b = onGlobalLayoutListener;
            }

            @Override // android.widget.PopupWindow.OnDismissListener
            public void onDismiss() {
                ViewTreeObserver viewTreeObserver = a0.this.getViewTreeObserver();
                if (viewTreeObserver != null) {
                    viewTreeObserver.removeGlobalOnLayoutListener(this.f571b);
                }
            }
        }

        public e(Context context, AttributeSet attributeSet, int i2) {
            super(context, attributeSet, i2);
            this.M = new Rect();
            D(a0.this);
            J(true);
            O(0);
            L(new a(a0.this));
        }

        void S() {
            Drawable drawableJ = j();
            int i2 = 0;
            if (drawableJ != null) {
                drawableJ.getPadding(a0.this.j);
                i2 = h1.b(a0.this) ? a0.this.j.right : -a0.this.j.left;
            } else {
                Rect rect = a0.this.j;
                rect.right = 0;
                rect.left = 0;
            }
            int paddingLeft = a0.this.getPaddingLeft();
            int paddingRight = a0.this.getPaddingRight();
            int width = a0.this.getWidth();
            a0 a0Var = a0.this;
            int i3 = a0Var.f560i;
            if (i3 == -2) {
                int iA = a0Var.a((SpinnerAdapter) this.L, j());
                int i4 = a0.this.getContext().getResources().getDisplayMetrics().widthPixels;
                Rect rect2 = a0.this.j;
                int i5 = (i4 - rect2.left) - rect2.right;
                if (iA > i5) {
                    iA = i5;
                }
                F(Math.max(iA, (width - paddingLeft) - paddingRight));
            } else if (i3 == -1) {
                F((width - paddingLeft) - paddingRight);
            } else {
                F(i3);
            }
            d(h1.b(a0.this) ? i2 + (((width - paddingRight) - z()) - T()) : i2 + paddingLeft + T());
        }

        public int T() {
            return this.N;
        }

        boolean U(View view) {
            return b.g.l.b0.T(view) && view.getGlobalVisibleRect(this.M);
        }

        @Override // androidx.appcompat.widget.a0.g
        public void f(int i2, int i3) {
            ViewTreeObserver viewTreeObserver;
            boolean zB = b();
            S();
            I(2);
            super.g();
            ListView listViewL = l();
            listViewL.setChoiceMode(1);
            if (Build.VERSION.SDK_INT >= 17) {
                listViewL.setTextDirection(i2);
                listViewL.setTextAlignment(i3);
            }
            P(a0.this.getSelectedItemPosition());
            if (zB || (viewTreeObserver = a0.this.getViewTreeObserver()) == null) {
                return;
            }
            b bVar = new b();
            viewTreeObserver.addOnGlobalLayoutListener(bVar);
            K(new c(bVar));
        }

        @Override // androidx.appcompat.widget.a0.g
        public CharSequence k() {
            return this.K;
        }

        @Override // androidx.appcompat.widget.a0.g
        public void m(CharSequence charSequence) {
            this.K = charSequence;
        }

        @Override // androidx.appcompat.widget.n0, androidx.appcompat.widget.a0.g
        public void o(ListAdapter listAdapter) {
            super.o(listAdapter);
            this.L = listAdapter;
        }

        @Override // androidx.appcompat.widget.a0.g
        public void p(int i2) {
            this.N = i2;
        }
    }

    /* JADX INFO: compiled from: AppCompatSpinner.java */
    static class f extends View.BaseSavedState {
        public static final Parcelable.Creator<f> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f573b;

        /* JADX INFO: compiled from: AppCompatSpinner.java */
        class a implements Parcelable.Creator<f> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public f createFromParcel(Parcel parcel) {
                return new f(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public f[] newArray(int i2) {
                return new f[i2];
            }
        }

        f(Parcelable parcelable) {
            super(parcelable);
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeByte(this.f573b ? (byte) 1 : (byte) 0);
        }

        f(Parcel parcel) {
            super(parcel);
            this.f573b = parcel.readByte() != 0;
        }
    }

    /* JADX INFO: compiled from: AppCompatSpinner.java */
    interface g {
        boolean b();

        void c(Drawable drawable);

        void d(int i2);

        void dismiss();

        int e();

        void f(int i2, int i3);

        int h();

        Drawable j();

        CharSequence k();

        void m(CharSequence charSequence);

        void n(int i2);

        void o(ListAdapter listAdapter);

        void p(int i2);
    }

    public a0(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.a.a.O);
    }

    int a(SpinnerAdapter spinnerAdapter, Drawable drawable) {
        int i2 = 0;
        if (spinnerAdapter == null) {
            return 0;
        }
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 0);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 0);
        int iMax = Math.max(0, getSelectedItemPosition());
        int iMin = Math.min(spinnerAdapter.getCount(), iMax + 15);
        View view = null;
        int iMax2 = 0;
        for (int iMax3 = Math.max(0, iMax - (15 - (iMin - iMax))); iMax3 < iMin; iMax3++) {
            int itemViewType = spinnerAdapter.getItemViewType(iMax3);
            if (itemViewType != i2) {
                view = null;
                i2 = itemViewType;
            }
            view = spinnerAdapter.getView(iMax3, view, this);
            if (view.getLayoutParams() == null) {
                view.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
            }
            view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
            iMax2 = Math.max(iMax2, view.getMeasuredWidth());
        }
        if (drawable == null) {
            return iMax2;
        }
        drawable.getPadding(this.j);
        Rect rect = this.j;
        return iMax2 + rect.left + rect.right;
    }

    void b() {
        if (Build.VERSION.SDK_INT >= 17) {
            this.f559h.f(getTextDirection(), getTextAlignment());
        } else {
            this.f559h.f(-1, -1);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        androidx.appcompat.widget.f fVar = this.f554c;
        if (fVar != null) {
            fVar.b();
        }
    }

    @Override // android.widget.Spinner
    public int getDropDownHorizontalOffset() {
        g gVar = this.f559h;
        if (gVar != null) {
            return gVar.e();
        }
        if (Build.VERSION.SDK_INT >= 16) {
            return super.getDropDownHorizontalOffset();
        }
        return 0;
    }

    @Override // android.widget.Spinner
    public int getDropDownVerticalOffset() {
        g gVar = this.f559h;
        if (gVar != null) {
            return gVar.h();
        }
        if (Build.VERSION.SDK_INT >= 16) {
            return super.getDropDownVerticalOffset();
        }
        return 0;
    }

    @Override // android.widget.Spinner
    public int getDropDownWidth() {
        if (this.f559h != null) {
            return this.f560i;
        }
        if (Build.VERSION.SDK_INT >= 16) {
            return super.getDropDownWidth();
        }
        return 0;
    }

    final g getInternalPopup() {
        return this.f559h;
    }

    @Override // android.widget.Spinner
    public Drawable getPopupBackground() {
        g gVar = this.f559h;
        if (gVar != null) {
            return gVar.j();
        }
        if (Build.VERSION.SDK_INT >= 16) {
            return super.getPopupBackground();
        }
        return null;
    }

    @Override // android.widget.Spinner
    public Context getPopupContext() {
        return this.f555d;
    }

    @Override // android.widget.Spinner
    public CharSequence getPrompt() {
        g gVar = this.f559h;
        return gVar != null ? gVar.k() : super.getPrompt();
    }

    @Override // b.g.l.a0
    public ColorStateList getSupportBackgroundTintList() {
        androidx.appcompat.widget.f fVar = this.f554c;
        if (fVar != null) {
            return fVar.c();
        }
        return null;
    }

    @Override // b.g.l.a0
    public PorterDuff.Mode getSupportBackgroundTintMode() {
        androidx.appcompat.widget.f fVar = this.f554c;
        if (fVar != null) {
            return fVar.d();
        }
        return null;
    }

    @Override // android.widget.Spinner, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        g gVar = this.f559h;
        if (gVar == null || !gVar.b()) {
            return;
        }
        this.f559h.dismiss();
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    protected void onMeasure(int i2, int i3) {
        super.onMeasure(i2, i3);
        if (this.f559h == null || View.MeasureSpec.getMode(i2) != Integer.MIN_VALUE) {
            return;
        }
        setMeasuredDimension(Math.min(Math.max(getMeasuredWidth(), a(getAdapter(), getBackground())), View.MeasureSpec.getSize(i2)), getMeasuredHeight());
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        ViewTreeObserver viewTreeObserver;
        f fVar = (f) parcelable;
        super.onRestoreInstanceState(fVar.getSuperState());
        if (!fVar.f573b || (viewTreeObserver = getViewTreeObserver()) == null) {
            return;
        }
        viewTreeObserver.addOnGlobalLayoutListener(new b());
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public Parcelable onSaveInstanceState() {
        f fVar = new f(super.onSaveInstanceState());
        g gVar = this.f559h;
        fVar.f573b = gVar != null && gVar.b();
        return fVar;
    }

    @Override // android.widget.Spinner, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        l0 l0Var = this.f556e;
        if (l0Var == null || !l0Var.onTouch(this, motionEvent)) {
            return super.onTouchEvent(motionEvent);
        }
        return true;
    }

    @Override // android.widget.Spinner, android.view.View
    public boolean performClick() {
        g gVar = this.f559h;
        if (gVar == null) {
            return super.performClick();
        }
        if (gVar.b()) {
            return true;
        }
        b();
        return true;
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        androidx.appcompat.widget.f fVar = this.f554c;
        if (fVar != null) {
            fVar.f(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i2) {
        super.setBackgroundResource(i2);
        androidx.appcompat.widget.f fVar = this.f554c;
        if (fVar != null) {
            fVar.g(i2);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownHorizontalOffset(int i2) {
        g gVar = this.f559h;
        if (gVar != null) {
            gVar.p(i2);
            this.f559h.d(i2);
        } else if (Build.VERSION.SDK_INT >= 16) {
            super.setDropDownHorizontalOffset(i2);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownVerticalOffset(int i2) {
        g gVar = this.f559h;
        if (gVar != null) {
            gVar.n(i2);
        } else if (Build.VERSION.SDK_INT >= 16) {
            super.setDropDownVerticalOffset(i2);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownWidth(int i2) {
        if (this.f559h != null) {
            this.f560i = i2;
        } else if (Build.VERSION.SDK_INT >= 16) {
            super.setDropDownWidth(i2);
        }
    }

    @Override // android.widget.Spinner
    public void setPopupBackgroundDrawable(Drawable drawable) {
        g gVar = this.f559h;
        if (gVar != null) {
            gVar.c(drawable);
        } else if (Build.VERSION.SDK_INT >= 16) {
            super.setPopupBackgroundDrawable(drawable);
        }
    }

    @Override // android.widget.Spinner
    public void setPopupBackgroundResource(int i2) {
        setPopupBackgroundDrawable(b.a.k.a.a.b(getPopupContext(), i2));
    }

    @Override // android.widget.Spinner
    public void setPrompt(CharSequence charSequence) {
        g gVar = this.f559h;
        if (gVar != null) {
            gVar.m(charSequence);
        } else {
            super.setPrompt(charSequence);
        }
    }

    @Override // b.g.l.a0
    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        androidx.appcompat.widget.f fVar = this.f554c;
        if (fVar != null) {
            fVar.i(colorStateList);
        }
    }

    @Override // b.g.l.a0
    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        androidx.appcompat.widget.f fVar = this.f554c;
        if (fVar != null) {
            fVar.j(mode);
        }
    }

    public a0(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, -1);
    }

    @Override // android.widget.AdapterView
    public void setAdapter(SpinnerAdapter spinnerAdapter) {
        if (!this.f558g) {
            this.f557f = spinnerAdapter;
            return;
        }
        super.setAdapter(spinnerAdapter);
        if (this.f559h != null) {
            Context context = this.f555d;
            if (context == null) {
                context = getContext();
            }
            this.f559h.o(new d(spinnerAdapter, context.getTheme()));
        }
    }

    public a0(Context context, AttributeSet attributeSet, int i2, int i3) {
        this(context, attributeSet, i2, i3, null);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x006e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0071  */
    /* JADX WARN: Code duplicated, block: B:35:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:38:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:41:0x00d9  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v11 */
    /* JADX WARN: Type inference failed for: r11v12 */
    /* JADX WARN: Type inference failed for: r11v3 */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v7, types: [android.content.res.TypedArray] */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4, types: [android.content.res.TypedArray] */
    /* JADX WARN: Type inference failed for: r6v0, types: [android.view.View, android.widget.Spinner, androidx.appcompat.widget.a0] */
    public a0(Context context, AttributeSet attributeSet, int i2, int i3, Resources.Theme theme) throws Throwable {
        TypedArray typedArrayObtainStyledAttributes;
        CharSequence[] charSequenceArrQ;
        SpinnerAdapter spinnerAdapter;
        super(context, attributeSet, i2);
        this.j = new Rect();
        w0.a(this, getContext());
        b1 b1VarV = b1.v(context, attributeSet, b.a.j.F2, i2, 0);
        this.f554c = new androidx.appcompat.widget.f(this);
        if (theme != null) {
            this.f555d = new b.a.o.d(context, theme);
        } else {
            int iN = b1VarV.n(b.a.j.K2, 0);
            if (iN != 0) {
                this.f555d = new b.a.o.d(context, iN);
            } else {
                this.f555d = context;
            }
        }
        ?? r11 = -1;
        ?? r2 = 0;
        try {
            if (i3 == -1) {
                try {
                    typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f553b, i2, 0);
                    try {
                        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(0);
                        r11 = typedArrayObtainStyledAttributes;
                        if (zHasValue) {
                            i3 = typedArrayObtainStyledAttributes.getInt(0, 0);
                            r11 = typedArrayObtainStyledAttributes;
                        }
                    } catch (Exception e2) {
                        e = e2;
                        Log.i("AppCompatSpinner", "Could not read android:spinnerMode", e);
                        r11 = typedArrayObtainStyledAttributes;
                        if (typedArrayObtainStyledAttributes != null) {
                        }
                        if (i3 != 0) {
                            c cVar = new c();
                            this.f559h = cVar;
                            cVar.m(b1VarV.o(b.a.j.I2));
                        } else if (i3 == 1) {
                            e eVar = new e(this.f555d, attributeSet, i2);
                            b1 b1VarV2 = b1.v(this.f555d, attributeSet, b.a.j.F2, i2, 0);
                            this.f560i = b1VarV2.m(b.a.j.J2, -2);
                            eVar.c(b1VarV2.g(b.a.j.H2));
                            eVar.m(b1VarV.o(b.a.j.I2));
                            b1VarV2.w();
                            this.f559h = eVar;
                            this.f556e = new a(this, eVar);
                        }
                        charSequenceArrQ = b1VarV.q(b.a.j.G2);
                        if (charSequenceArrQ != null) {
                            ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, charSequenceArrQ);
                            arrayAdapter.setDropDownViewResource(b.a.g.t);
                            setAdapter(arrayAdapter);
                        }
                        b1VarV.w();
                        this.f558g = true;
                        spinnerAdapter = this.f557f;
                        if (spinnerAdapter != null) {
                            setAdapter(spinnerAdapter);
                            this.f557f = null;
                        }
                        this.f554c.e(attributeSet, i2);
                    }
                } catch (Exception e3) {
                    e = e3;
                    typedArrayObtainStyledAttributes = null;
                } catch (Throwable th) {
                    th = th;
                    if (r2 != 0) {
                        r2.recycle();
                    }
                    throw th;
                }
                r11.recycle();
            }
            if (i3 != 0) {
                c cVar2 = new c();
                this.f559h = cVar2;
                cVar2.m(b1VarV.o(b.a.j.I2));
            } else if (i3 == 1) {
                e eVar2 = new e(this.f555d, attributeSet, i2);
                b1 b1VarV3 = b1.v(this.f555d, attributeSet, b.a.j.F2, i2, 0);
                this.f560i = b1VarV3.m(b.a.j.J2, -2);
                eVar2.c(b1VarV3.g(b.a.j.H2));
                eVar2.m(b1VarV.o(b.a.j.I2));
                b1VarV3.w();
                this.f559h = eVar2;
                this.f556e = new a(this, eVar2);
            }
            charSequenceArrQ = b1VarV.q(b.a.j.G2);
            if (charSequenceArrQ != null) {
                ArrayAdapter arrayAdapter2 = new ArrayAdapter(context, R.layout.simple_spinner_item, charSequenceArrQ);
                arrayAdapter2.setDropDownViewResource(b.a.g.t);
                setAdapter(arrayAdapter2);
            }
            b1VarV.w();
            this.f558g = true;
            spinnerAdapter = this.f557f;
            if (spinnerAdapter != null) {
                setAdapter(spinnerAdapter);
                this.f557f = null;
            }
            this.f554c.e(attributeSet, i2);
        } catch (Throwable th2) {
            th = th2;
            r2 = r11;
        }
    }
}
