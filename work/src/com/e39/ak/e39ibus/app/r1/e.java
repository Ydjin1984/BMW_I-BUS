package com.e39.ak.e39ibus.app.r1;

import android.content.Context;
import com.e39.ak.e39ibus.app.R;

/* JADX INFO: compiled from: LightsInfos.java */
/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Context f5836a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    String[] f5837b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    boolean[] f5838c;

    public e(Context context) {
        this.f5836a = context;
        String[] stringArray = context.getResources().getStringArray(R.array.light_array);
        this.f5837b = stringArray;
        this.f5838c = new boolean[stringArray.length];
    }
}
