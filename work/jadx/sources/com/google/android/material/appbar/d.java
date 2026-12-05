package com.google.android.material.appbar;

import android.view.View;
import b.g.l.b0;

/* JADX INFO: compiled from: ViewOffsetHelper.java */
/* JADX INFO: loaded from: classes.dex */
class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final View f6498a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f6499b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f6500c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f6501d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f6502e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f6503f = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f6504g = true;

    public d(View view) {
        this.f6498a = view;
    }

    void a() {
        View view = this.f6498a;
        b0.b0(view, this.f6501d - (view.getTop() - this.f6499b));
        View view2 = this.f6498a;
        b0.a0(view2, this.f6502e - (view2.getLeft() - this.f6500c));
    }

    public int b() {
        return this.f6501d;
    }

    void c() {
        this.f6499b = this.f6498a.getTop();
        this.f6500c = this.f6498a.getLeft();
    }

    public boolean d(int i2) {
        if (!this.f6504g || this.f6502e == i2) {
            return false;
        }
        this.f6502e = i2;
        a();
        return true;
    }

    public boolean e(int i2) {
        if (!this.f6503f || this.f6501d == i2) {
            return false;
        }
        this.f6501d = i2;
        a();
        return true;
    }
}
