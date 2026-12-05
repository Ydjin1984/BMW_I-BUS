package com.google.android.material.textfield;

import android.content.Context;
import com.google.android.material.internal.CheckableImageButton;

/* JADX INFO: compiled from: EndIconDelegate.java */
/* JADX INFO: loaded from: classes.dex */
abstract class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    TextInputLayout f6991a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Context f6992b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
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
