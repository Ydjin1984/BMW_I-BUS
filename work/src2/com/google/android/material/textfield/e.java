package com.google.android.material.textfield;

import android.content.Context;
import com.google.android.material.internal.CheckableImageButton;

/* JADX INFO: compiled from: EndIconDelegate.java */
/* JADX INFO: loaded from: classes.dex */
abstract class e {
    TextInputLayout f6991a;
    Context f6992b;
    CheckableImageButton f6993c;

    e(TextInputLayout textInputLayout) {
        this.f6991a = textInputLayout;
        this.f6992b = textInputLayout.getContext();
        this.f6993c = textInputLayout.getEndIconView();
    }

    abstract void a();

    boolean b(int i2) {
        return true;
    }

    void c(boolean z) {
    }

    boolean d() {
        return false;
    }
}
