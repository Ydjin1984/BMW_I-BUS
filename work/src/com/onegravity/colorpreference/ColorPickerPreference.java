package com.onegravity.colorpreference;

import android.content.Context;
import android.util.AttributeSet;

/* JADX INFO: loaded from: classes.dex */
public class ColorPickerPreference extends ColorPreferenceCompat implements com.onegravity.colorpicker.b {
    public ColorPickerPreference(Context context) {
        super(context);
    }

    @Override // androidx.preference.Preference
    protected void U() {
        new com.onegravity.colorpicker.a(k(), N0(), true, this).n();
    }

    @Override // com.onegravity.colorpicker.b
    public void a() {
    }

    @Override // com.onegravity.colorpicker.e
    public void b(int i2) {
        P0(i2);
    }

    public ColorPickerPreference(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public ColorPickerPreference(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
    }
}
