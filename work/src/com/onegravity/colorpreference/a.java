package com.onegravity.colorpreference;

import android.app.Dialog;
import android.app.DialogFragment;
import android.content.Context;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.view.View;
import android.widget.GridLayout;
import com.onegravity.colorpicker.g;

/* JADX INFO: compiled from: ColorDialog.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends DialogFragment {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private GridLayout f7240b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private InterfaceC0185a f7241c;

    /* JADX INFO: renamed from: com.onegravity.colorpreference.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ColorDialog.java */
    public interface InterfaceC0185a {
    }

    private void b() {
        Dialog dialog;
        if (this.f7241c == null || this.f7240b == null || (dialog = getDialog()) == null) {
            return;
        }
        Resources resources = this.f7240b.getContext().getResources();
        DisplayMetrics displayMetrics = resources.getDisplayMetrics();
        this.f7240b.measure(View.MeasureSpec.makeMeasureSpec(displayMetrics.widthPixels, Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(displayMetrics.heightPixels, Integer.MIN_VALUE));
        int measuredWidth = this.f7240b.getMeasuredWidth();
        int measuredHeight = this.f7240b.getMeasuredHeight();
        int dimensionPixelSize = resources.getDimensionPixelSize(g.f7198g);
        dialog.getWindow().setLayout(measuredWidth + dimensionPixelSize, measuredHeight + dimensionPixelSize);
    }

    public void a(InterfaceC0185a interfaceC0185a) {
        this.f7241c = interfaceC0185a;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.app.DialogFragment, android.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        if (context instanceof InterfaceC0185a) {
            a((InterfaceC0185a) context);
        }
    }

    @Override // android.app.DialogFragment, android.app.Fragment
    public void onStart() {
        super.onStart();
        b();
    }
}
