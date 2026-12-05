package com.e39.ak.e39ibus.app.j2.c;

import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;
import com.e39.ak.e39ibus.app.j2.a;

/* JADX INFO: compiled from: TextHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:8:0x002c  */
    public static int b(Resources resources) {
        DisplayMetrics displayMetrics = resources.getDisplayMetrics();
        int i2 = (int) (((displayMetrics.heightPixels * 22) / displayMetrics.densityDpi) / (resources.getConfiguration().orientation == 1 ? 4.6f : 2.5f));
        int i3 = i2 - 8;
        String str = a.o0;
        str.hashCode();
        switch (str) {
            case "very big":
                return i2 + 8;
            case "very small":
                return i3;
            case "big":
                return i2 + 4;
            case "small":
                return i2 - 4;
            default:
                return i2;
        }
    }

    public void a(ViewGroup viewGroup, int i2) {
        if (viewGroup.getChildCount() != 0) {
            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                try {
                    a((ViewGroup) viewGroup.getChildAt(i3), i2);
                } catch (Exception unused) {
                }
                if ((viewGroup.getChildAt(i3) instanceof TextView) && !(viewGroup.getChildAt(i3) instanceof Button)) {
                    ((TextView) viewGroup.getChildAt(i3)).setTextColor(i2);
                }
            }
        }
    }
}
