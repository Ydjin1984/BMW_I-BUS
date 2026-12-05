package com.google.android.material.datepicker;

import android.R;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.x;
import b.g.l.b0;
import com.google.android.material.internal.CheckableImageButton;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* JADX INFO: compiled from: MaterialDatePicker.java */
/* JADX INFO: loaded from: classes.dex */
public final class i<S> extends androidx.fragment.app.d {
    static final Object s0 = "CONFIRM_BUTTON_TAG";
    static final Object t0 = "CANCEL_BUTTON_TAG";
    static final Object u0 = "TOGGLE_BUTTON_TAG";
    private com.google.android.material.datepicker.d<S> A0;
    private p<S> B0;
    private com.google.android.material.datepicker.a C0;
    private h<S> D0;
    private int E0;
    private CharSequence F0;
    private boolean G0;
    private int H0;
    private TextView I0;
    private CheckableImageButton J0;
    private c.b.a.b.c0.g K0;
    private Button L0;
    private final LinkedHashSet<j<? super S>> v0 = new LinkedHashSet<>();
    private final LinkedHashSet<View.OnClickListener> w0 = new LinkedHashSet<>();
    private final LinkedHashSet<DialogInterface.OnCancelListener> x0 = new LinkedHashSet<>();
    private final LinkedHashSet<DialogInterface.OnDismissListener> y0 = new LinkedHashSet<>();
    private int z0;

    /* JADX INFO: compiled from: MaterialDatePicker.java */
    class a implements View.OnClickListener {
        a() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Iterator it = i.this.v0.iterator();
            while (it.hasNext()) {
                ((j) it.next()).a(i.this.t2());
            }
            i.this.W1();
        }
    }

    /* JADX INFO: compiled from: MaterialDatePicker.java */
    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Iterator it = i.this.w0.iterator();
            while (it.hasNext()) {
                ((View.OnClickListener) it.next()).onClick(view);
            }
            i.this.W1();
        }
    }

    /* JADX INFO: compiled from: MaterialDatePicker.java */
    class c extends o<S> {
        c() {
        }

        @Override // com.google.android.material.datepicker.o
        public void a(S s) {
            i.this.A2();
            i.this.L0.setEnabled(i.this.A0.f());
        }
    }

    /* JADX INFO: compiled from: MaterialDatePicker.java */
    class d implements View.OnClickListener {
        d() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            i.this.L0.setEnabled(i.this.A0.f());
            i.this.J0.toggle();
            i iVar = i.this;
            iVar.B2(iVar.J0);
            i.this.z2();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void A2() {
        String strR2 = r2();
        this.I0.setContentDescription(String.format(X(c.b.a.b.j.m), strR2));
        this.I0.setText(strR2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B2(CheckableImageButton checkableImageButton) {
        this.J0.setContentDescription(this.J0.isChecked() ? checkableImageButton.getContext().getString(c.b.a.b.j.p) : checkableImageButton.getContext().getString(c.b.a.b.j.r));
    }

    private static Drawable p2(Context context) {
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_checked}, b.a.k.a.a.b(context, c.b.a.b.e.f4041b));
        stateListDrawable.addState(new int[0], b.a.k.a.a.b(context, c.b.a.b.e.f4042c));
        return stateListDrawable;
    }

    private static int q2(Context context) {
        Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(c.b.a.b.d.Q) + resources.getDimensionPixelOffset(c.b.a.b.d.R) + resources.getDimensionPixelOffset(c.b.a.b.d.P);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(c.b.a.b.d.L);
        int i2 = m.f6695b;
        return dimensionPixelSize + dimensionPixelSize2 + (resources.getDimensionPixelSize(c.b.a.b.d.J) * i2) + ((i2 - 1) * resources.getDimensionPixelOffset(c.b.a.b.d.O)) + resources.getDimensionPixelOffset(c.b.a.b.d.H);
    }

    private static int s2(Context context) {
        Resources resources = context.getResources();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(c.b.a.b.d.I);
        int i2 = l.m().f6691e;
        return (dimensionPixelOffset * 2) + (resources.getDimensionPixelSize(c.b.a.b.d.K) * i2) + ((i2 - 1) * resources.getDimensionPixelOffset(c.b.a.b.d.N));
    }

    private int u2(Context context) {
        int i2 = this.z0;
        return i2 != 0 ? i2 : this.A0.c(context);
    }

    private void v2(Context context) {
        this.J0.setTag(u0);
        this.J0.setImageDrawable(p2(context));
        this.J0.setChecked(this.H0 != 0);
        b0.q0(this.J0, null);
        B2(this.J0);
        this.J0.setOnClickListener(new d());
    }

    static boolean w2(Context context) {
        return y2(context, R.attr.windowFullscreen);
    }

    static boolean x2(Context context) {
        return y2(context, c.b.a.b.b.y);
    }

    static boolean y2(Context context, int i2) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(c.b.a.b.z.b.c(context, c.b.a.b.b.u, h.class.getCanonicalName()), new int[]{i2});
        boolean z = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void z2() {
        int iU2 = u2(v1());
        this.D0 = h.k2(this.A0, iU2, this.C0);
        this.B0 = this.J0.isChecked() ? k.V1(this.A0, iU2, this.C0) : this.D0;
        A2();
        x xVarL = u().l();
        xVarL.q(c.b.a.b.f.w, this.B0);
        xVarL.k();
        this.B0.T1(new c());
    }

    @Override // androidx.fragment.app.d, androidx.fragment.app.Fragment
    public final void R0(Bundle bundle) {
        super.R0(bundle);
        bundle.putInt("OVERRIDE_THEME_RES_ID", this.z0);
        bundle.putParcelable("DATE_SELECTOR_KEY", this.A0);
        com.google.android.material.datepicker.a.b bVar = new com.google.android.material.datepicker.a.b(this.C0);
        if (this.D0.g2() != null) {
            bVar.b(this.D0.g2().f6693g);
        }
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", bVar.a());
        bundle.putInt("TITLE_TEXT_RES_ID_KEY", this.E0);
        bundle.putCharSequence("TITLE_TEXT_KEY", this.F0);
    }

    @Override // androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void S0() {
        super.S0();
        Window window = e2().getWindow();
        if (this.G0) {
            window.setLayout(-1, -1);
            window.setBackgroundDrawable(this.K0);
        } else {
            window.setLayout(-2, -2);
            int dimensionPixelOffset = R().getDimensionPixelOffset(c.b.a.b.d.M);
            Rect rect = new Rect(dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset);
            window.setBackgroundDrawable(new InsetDrawable((Drawable) this.K0, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset));
            window.getDecorView().setOnTouchListener(new c.b.a.b.t.a(e2(), rect));
        }
        z2();
    }

    @Override // androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void T0() {
        this.B0.U1();
        super.T0();
    }

    @Override // androidx.fragment.app.d
    public final Dialog a2(Bundle bundle) {
        Dialog dialog = new Dialog(v1(), u2(v1()));
        Context context = dialog.getContext();
        this.G0 = w2(context);
        int iC = c.b.a.b.z.b.c(context, c.b.a.b.b.m, i.class.getCanonicalName());
        c.b.a.b.c0.g gVar = new c.b.a.b.c0.g(context, null, c.b.a.b.b.u, c.b.a.b.k.w);
        this.K0 = gVar;
        gVar.M(context);
        this.K0.X(ColorStateList.valueOf(iC));
        this.K0.W(b0.x(dialog.getWindow().getDecorView()));
        return dialog;
    }

    @Override // androidx.fragment.app.d, android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        Iterator<DialogInterface.OnCancelListener> it = this.x0.iterator();
        while (it.hasNext()) {
            it.next().onCancel(dialogInterface);
        }
        super.onCancel(dialogInterface);
    }

    @Override // androidx.fragment.app.d, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        Iterator<DialogInterface.OnDismissListener> it = this.y0.iterator();
        while (it.hasNext()) {
            it.next().onDismiss(dialogInterface);
        }
        ViewGroup viewGroup = (ViewGroup) a0();
        if (viewGroup != null) {
            viewGroup.removeAllViews();
        }
        super.onDismiss(dialogInterface);
    }

    public String r2() {
        return this.A0.b(v());
    }

    public final S t2() {
        return this.A0.a();
    }

    @Override // androidx.fragment.app.d, androidx.fragment.app.Fragment
    public final void v0(Bundle bundle) {
        super.v0(bundle);
        if (bundle == null) {
            bundle = t();
        }
        this.z0 = bundle.getInt("OVERRIDE_THEME_RES_ID");
        this.A0 = (com.google.android.material.datepicker.d) bundle.getParcelable("DATE_SELECTOR_KEY");
        this.C0 = (com.google.android.material.datepicker.a) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.E0 = bundle.getInt("TITLE_TEXT_RES_ID_KEY");
        this.F0 = bundle.getCharSequence("TITLE_TEXT_KEY");
        this.H0 = bundle.getInt("INPUT_MODE_KEY");
    }

    @Override // androidx.fragment.app.Fragment
    public final View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(this.G0 ? c.b.a.b.h.x : c.b.a.b.h.w, viewGroup);
        Context context = viewInflate.getContext();
        if (this.G0) {
            viewInflate.findViewById(c.b.a.b.f.w).setLayoutParams(new LinearLayout.LayoutParams(s2(context), -2));
        } else {
            View viewFindViewById = viewInflate.findViewById(c.b.a.b.f.x);
            View viewFindViewById2 = viewInflate.findViewById(c.b.a.b.f.w);
            viewFindViewById.setLayoutParams(new LinearLayout.LayoutParams(s2(context), -1));
            viewFindViewById2.setMinimumHeight(q2(v1()));
        }
        TextView textView = (TextView) viewInflate.findViewById(c.b.a.b.f.C);
        this.I0 = textView;
        b0.s0(textView, 1);
        this.J0 = (CheckableImageButton) viewInflate.findViewById(c.b.a.b.f.D);
        TextView textView2 = (TextView) viewInflate.findViewById(c.b.a.b.f.E);
        CharSequence charSequence = this.F0;
        if (charSequence != null) {
            textView2.setText(charSequence);
        } else {
            textView2.setText(this.E0);
        }
        v2(context);
        this.L0 = (Button) viewInflate.findViewById(c.b.a.b.f.f4049c);
        if (this.A0.f()) {
            this.L0.setEnabled(true);
        } else {
            this.L0.setEnabled(false);
        }
        this.L0.setTag(s0);
        this.L0.setOnClickListener(new a());
        Button button = (Button) viewInflate.findViewById(c.b.a.b.f.f4047a);
        button.setTag(t0);
        button.setOnClickListener(new b());
        return viewInflate;
    }
}
