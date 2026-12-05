package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Build;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Checkable;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.TextView;
import c.b.a.b.f;
import c.b.a.b.h;
import com.google.android.material.chip.Chip;
import com.google.android.material.internal.o;
import com.google.android.material.textfield.TextInputLayout;

/* JADX INFO: loaded from: classes.dex */
class ChipTextInputComboView extends FrameLayout implements Checkable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Chip f7023b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final TextInputLayout f7024c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final EditText f7025d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private TextWatcher f7026e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private TextView f7027f;

    private class b extends o {
        private b() {
        }

        @Override // com.google.android.material.internal.o, android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            if (TextUtils.isEmpty(editable)) {
                ChipTextInputComboView.this.f7023b.setText(ChipTextInputComboView.this.c("00"));
            } else {
                ChipTextInputComboView.this.f7023b.setText(ChipTextInputComboView.this.c(editable));
            }
        }
    }

    public ChipTextInputComboView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String c(CharSequence charSequence) {
        return c.j(getResources(), charSequence);
    }

    private void d() {
        if (Build.VERSION.SDK_INT >= 24) {
            this.f7025d.setImeHintLocales(getContext().getResources().getConfiguration().getLocales());
        }
    }

    @Override // android.widget.Checkable
    public boolean isChecked() {
        return this.f7023b.isChecked();
    }

    @Override // android.view.View
    protected void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        d();
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z) {
        this.f7023b.setChecked(z);
        this.f7025d.setVisibility(z ? 0 : 4);
        this.f7023b.setVisibility(z ? 8 : 0);
        if (isChecked()) {
            this.f7025d.requestFocus();
            if (TextUtils.isEmpty(this.f7025d.getText())) {
                return;
            }
            EditText editText = this.f7025d;
            editText.setSelection(editText.getText().length());
        }
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.f7023b.setOnClickListener(onClickListener);
    }

    @Override // android.view.View
    public void setTag(int i2, Object obj) {
        this.f7023b.setTag(i2, obj);
    }

    @Override // android.widget.Checkable
    public void toggle() {
        this.f7023b.toggle();
    }

    public ChipTextInputComboView(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        Chip chip = (Chip) layoutInflaterFrom.inflate(h.n, (ViewGroup) this, false);
        this.f7023b = chip;
        TextInputLayout textInputLayout = (TextInputLayout) layoutInflaterFrom.inflate(h.o, (ViewGroup) this, false);
        this.f7024c = textInputLayout;
        EditText editText = textInputLayout.getEditText();
        this.f7025d = editText;
        editText.setVisibility(4);
        b bVar = new b();
        this.f7026e = bVar;
        editText.addTextChangedListener(bVar);
        d();
        addView(chip);
        addView(textInputLayout);
        this.f7027f = (TextView) findViewById(f.l);
        editText.setSaveEnabled(false);
    }
}
