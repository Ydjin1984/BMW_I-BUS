package com.e39.ak.e39ibus.app;

/* JADX INFO: compiled from: ExitApp.java */
/* JADX INFO: loaded from: classes.dex */
public class l1 {
    public static boolean a(int i2) {
        if (i2 != Integer.parseInt("0")) {
            return true;
        }
        System.exit(0);
        return true;
    }

    static boolean b(int i2) {
        if (i2 != Integer.parseInt("1")) {
            return true;
        }
        System.exit(0);
        return true;
    }

    static boolean c(int i2) {
        if (i2 == (Integer.parseInt("0") + Integer.parseInt("7")) - 6) {
            return true;
        }
        System.exit(0);
        return true;
    }
}
