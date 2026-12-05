package com.bytehamster.lib.preferencesearch;

import android.text.TextUtils;

/* JADX INFO: compiled from: Breadcrumb.java */
/* JADX INFO: loaded from: classes.dex */
class j {
    static String a(String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            return str2;
        }
        return str + " > " + str2;
    }
}
