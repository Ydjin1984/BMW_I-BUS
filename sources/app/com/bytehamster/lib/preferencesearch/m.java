package com.bytehamster.lib.preferencesearch;

import android.text.TextUtils;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: compiled from: PreferenceItem.java */
/* JADX INFO: loaded from: classes.dex */
class m extends l {
    private static i.a.a.a.a.a f4265a = new i.a.a.a.a.a(Locale.getDefault());
    String f4266b;
    String f4267c;
    String f4268d;
    String f4269e;
    String f4270f;
    String f4271g;
    int f4273i;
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
