package com.onegravity.colorpicker;

import android.annotation.SuppressLint;
import android.content.Context;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;

/* JADX INFO: compiled from: ExactComponent.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final e f7181a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private EditText f7182b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private EditText f7183c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private EditText f7184d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private EditText f7185e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ColorWheelView f7186f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f7187g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final boolean f7188h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f7189i;
    private boolean j;
    private final TextWatcher k = new a();

    /* JADX INFO: compiled from: ExactComponent.java */
    class a implements TextWatcher {
        a() {
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            if (d.this.j) {
                return;
            }
            try {
                int iC = m.c(d.this.f7182b.getText().toString(), d.this.f7183c.getText().toString(), d.this.f7184d.getText().toString(), d.this.f7185e.getText().toString(), d.this.f7188h);
                d.this.f7186f.setNewCenterColor(iC);
                if (d.this.f7181a != null) {
                    d.this.f7181a.b(iC);
                }
            } catch (NumberFormatException unused) {
            }
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
        }
    }

    d(int i2, int i3, boolean z, e eVar) {
        this.f7187g = i2;
        this.f7189i = i3;
        this.f7188h = z;
        this.f7181a = eVar;
    }

    private void l(int i2) {
        this.j = true;
        String[] strArrB = m.b(i2);
        this.f7182b.setText(strArrB[0]);
        this.f7183c.setText(strArrB[1]);
        this.f7184d.setText(strArrB[2]);
        this.f7185e.setText(strArrB[3]);
        this.j = false;
    }

    void i(Context context, int i2) {
        this.f7189i = i2;
        l(i2);
        this.f7186f.setOldCenterColor(this.f7187g);
        this.f7186f.setNewCenterColor(this.f7189i);
        ((InputMethodManager) context.getSystemService("input_method")).showSoftInput(this.f7183c, 0);
    }

    @SuppressLint({"InflateParams"})
    View j(Context context) {
        View viewInflate = LayoutInflater.from(context).inflate(i.f7210a, (ViewGroup) null);
        this.f7182b = (EditText) viewInflate.findViewById(h.f7202b);
        this.f7183c = (EditText) viewInflate.findViewById(h.f7205e);
        this.f7184d = (EditText) viewInflate.findViewById(h.f7204d);
        this.f7185e = (EditText) viewInflate.findViewById(h.f7203c);
        InputFilter[] inputFilterArr = {new InputFilter.LengthFilter(2)};
        this.f7182b.setFilters(inputFilterArr);
        this.f7183c.setFilters(inputFilterArr);
        this.f7184d.setFilters(inputFilterArr);
        this.f7185e.setFilters(inputFilterArr);
        this.f7182b.setVisibility(this.f7188h ? 0 : 8);
        l(this.f7187g);
        this.f7182b.addTextChangedListener(this.k);
        this.f7183c.addTextChangedListener(this.k);
        this.f7184d.addTextChangedListener(this.k);
        this.f7185e.addTextChangedListener(this.k);
        ColorWheelView colorWheelView = (ColorWheelView) viewInflate.findViewById(h.f7208h);
        this.f7186f = colorWheelView;
        colorWheelView.setOldCenterColor(this.f7187g);
        this.f7186f.setNewCenterColor(this.f7189i);
        return viewInflate;
    }

    void k(Context context) {
        ((InputMethodManager) context.getSystemService("input_method")).hideSoftInputFromWindow(this.f7182b.getWindowToken(), 0);
    }
}
