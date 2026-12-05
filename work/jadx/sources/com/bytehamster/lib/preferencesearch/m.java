package com.bytehamster.lib.preferencesearch;

import android.text.TextUtils;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: compiled from: PreferenceItem.java */
/* JADX INFO: loaded from: classes.dex */
class m extends l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static i.a.a.a.a.a f4265a = new i.a.a.a.a.a(Locale.getDefault());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    String f4266b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    String f4267c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    String f4268d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    String f4269e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    String f4270f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    String f4271g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    int f4273i;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    ArrayList<String> f4272h = new ArrayList<>();
    private float j = 0.0f;
    private String k = null;

    m() {
    }

    private String b() {
        StringBuilder sb = new StringBuilder();
        if (!TextUtils.isEmpty(this.f4266b)) {
            sb.append("ø");
            sb.append(this.f4266b);
        }
        if (!TextUtils.isEmpty(this.f4267c)) {
            sb.append("ø");
            sb.append(this.f4267c);
        }
        if (!TextUtils.isEmpty(this.f4269e)) {
            sb.append("ø");
            sb.append(this.f4269e);
        }
        if (!TextUtils.isEmpty(this.f4270f)) {
            sb.append("ø");
            sb.append(this.f4270f);
        }
        if (!TextUtils.isEmpty(this.f4271g)) {
            sb.append("ø");
            sb.append(this.f4271g);
        }
        return sb.toString();
    }

    @Override // com.bytehamster.lib.preferencesearch.l
    public int a() {
        return 2;
    }

    float c(String str) {
        if (TextUtils.isEmpty(str)) {
            return 0.0f;
        }
        if (TextUtils.equals(this.k, str)) {
            return this.j;
        }
        String strB = b();
        float fIntValue = f4265a.a(strB, "ø" + str).intValue() / (((str.length() + 1) * 3) - 2);
        this.j = fIntValue;
        this.k = str;
        return fIntValue;
    }

    boolean d() {
        return (this.f4266b == null && this.f4267c == null) ? false : true;
    }

    boolean e(String str) {
        return b().contains(str);
    }

    boolean f(String str) {
        return ((double) c(str)) > 0.3d;
    }

    public String toString() {
        return "PreferenceItem: " + this.f4266b + " " + this.f4267c + " " + this.f4268d;
    }
}
