package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.text.InputFilter;
import android.text.Spanned;
import android.util.Log;

/* JADX INFO: compiled from: MinMaxFilter.java */
/* JADX INFO: loaded from: classes.dex */
public class c2 implements InputFilter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f4950a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f4951b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Context f4952c;

    public c2(int i2, int i3, Context context) {
        this.f4950a = i2;
        this.f4951b = i3;
        this.f4952c = context;
    }

    private boolean a(int i2, int i3, int i4) {
        if (i3 > i2) {
            if (i4 >= i2 && i4 <= i3) {
                return true;
            }
        } else if (i4 >= i3 && i4 <= i2) {
            return true;
        }
        return false;
    }

    @Override // android.text.InputFilter
    public CharSequence filter(CharSequence charSequence, int i2, int i3, Spanned spanned, int i4, int i5) {
        try {
            String string = charSequence.toString();
            String string2 = spanned.toString();
            if (string.equals("-")) {
                return "-";
            }
            boolean z = false;
            if (string.contains("-") || string2.contains("-")) {
                string = string.replace("-", "");
                string2 = string2.replace("-", "");
                z = true;
            }
            int i6 = Integer.parseInt(string2 + string);
            if (z) {
                i6 *= -1;
            }
            Log.i("MinMaxFilter", i6 + "");
            if (a(this.f4950a, this.f4951b, i6)) {
                return null;
            }
            int i7 = this.f4950a;
            if (i6 < i7 && i7 >= 10 && i6 != 0) {
                return String.valueOf(i6 * 10);
            }
            new e1(this.f4952c).d(this.f4952c.getString(R.string.NumberInput).replace("xx", String.valueOf(this.f4950a)).replace("yy", String.valueOf(this.f4951b)));
            return "";
        } catch (NumberFormatException unused) {
        }
    }

    public c2(String str, String str2, Context context) {
        this.f4950a = Integer.parseInt(str);
        this.f4951b = Integer.parseInt(str2);
        this.f4952c = context;
    }
}
