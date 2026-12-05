package com.onegravity.colorpreference;

import java.io.Serializable;

/* JADX INFO: compiled from: ColorShape.java */
/* JADX INFO: loaded from: classes.dex */
public enum b implements Serializable {
    CIRCLE(1),
    SQUARE(2);


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f7245e;

    b(int i2) {
        this.f7245e = i2;
    }

    public static b a(int i2) {
        if (i2 != 1) {
            return i2 != 2 ? CIRCLE : SQUARE;
        }
        return CIRCLE;
    }
}
