package com.onegravity.colorpreference;

/* JADX INFO: compiled from: PreviewSize.java */
/* JADX INFO: loaded from: classes.dex */
public enum d {
    NORMAL,
    LARGE;

    public static d a(int i2) {
        return i2 == 2 ? LARGE : NORMAL;
    }
}
