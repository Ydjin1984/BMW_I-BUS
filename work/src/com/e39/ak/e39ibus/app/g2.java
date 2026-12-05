package com.e39.ak.e39ibus.app;

import androidx.fragment.app.Fragment;

/* JADX INFO: compiled from: MyFragmentAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public class g2 extends androidx.fragment.app.s {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    static com.e39.ak.e39ibus.app.j2.a f5134h = new com.e39.ak.e39ibus.app.j2.a();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    static com.e39.ak.e39ibus.app.j2.b f5135i = new com.e39.ak.e39ibus.app.j2.b();
    static com.e39.ak.e39ibus.app.j2.e j = new com.e39.ak.e39ibus.app.j2.e();
    static com.e39.ak.e39ibus.app.j2.d k = new com.e39.ak.e39ibus.app.j2.d();

    public g2(androidx.fragment.app.n nVar) {
        super(nVar);
    }

    @Override // androidx.viewpager.widget.a
    public int c() {
        return x2.d0;
    }

    @Override // androidx.viewpager.widget.a
    public CharSequence e(int i2) {
        if (i2 == x2.i0) {
            return MainActivity.v.getString(R.string.Tab1);
        }
        if (i2 == x2.j0) {
            return MainActivity.v.getString(R.string.Tab2);
        }
        if (i2 == x2.g0) {
            return MainActivity.v.getString(R.string.Tab3);
        }
        if (i2 == x2.k0) {
            return "OBD";
        }
        return null;
    }

    @Override // androidx.fragment.app.s
    public Fragment p(int i2) {
        if (i2 == x2.i0) {
            return f5134h;
        }
        if (i2 == x2.j0) {
            return f5135i;
        }
        if (i2 == x2.g0) {
            return j;
        }
        if (i2 == x2.k0) {
            return k;
        }
        return null;
    }
}
