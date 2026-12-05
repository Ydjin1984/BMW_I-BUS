package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: compiled from: ThemeColors.java */
/* JADX INFO: loaded from: classes.dex */
public class a3 {
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    int a(SharedPreferences sharedPreferences, Context context, int i2) {
        String string = sharedPreferences.getString(context.getString(R.string.Key_Theme), "Dark");
        string.hashCode();
        byte b2 = -1;
        switch (string.hashCode()) {
            case -1650372460:
                if (string.equals("Yellow")) {
                    b2 = 0;
                }
                break;
            case 82033:
                if (string.equals("Red")) {
                    b2 = 1;
                }
                break;
            case 2073722:
                if (string.equals("Blue")) {
                    b2 = 2;
                }
                break;
            case 2122646:
                if (string.equals("Dark")) {
                    b2 = 3;
                }
                break;
            case 69066467:
                if (string.equals("Green")) {
                    b2 = 4;
                }
                break;
            case 73417974:
                if (string.equals("Light")) {
                    b2 = 5;
                }
                break;
            case 83549193:
                if (string.equals("White")) {
                    b2 = 6;
                }
                break;
        }
        int i3 = R.drawable.custom_progressbar;
        int i4 = R.drawable.button_border;
        int i5 = R.color.darkdarkgrey;
        int i6 = R.color.white;
        switch (b2) {
            case 0:
                i4 = R.drawable.button_border_yellow;
                i3 = R.drawable.custom_progressbar_yellow;
                break;
            case 1:
                i4 = R.drawable.button_border_red;
                i3 = R.drawable.custom_progressbar_red;
                break;
            case 2:
                i4 = R.drawable.button_border_blue;
                i3 = R.drawable.custom_progressbar_blue;
                break;
            case 4:
                i4 = R.drawable.button_border_green;
                i3 = R.drawable.custom_progressbar_green;
                break;
            case 5:
                i4 = R.drawable.button_border_light;
                i3 = R.drawable.custom_progressbar_light;
                i5 = R.color.white;
                i6 = R.color.black;
                break;
            case 6:
                i4 = R.drawable.button_border_white;
                i3 = R.drawable.custom_progressbar_white;
                break;
        }
        if (i2 == 0) {
            return i4;
        }
        if (i2 != 1) {
            return i2 != 2 ? i6 : i5;
        }
        return i3;
    }
}
