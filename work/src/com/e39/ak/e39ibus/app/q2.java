package com.e39.ak.e39ibus.app;

/* JADX INFO: compiled from: PowerScreen.java */
/* JADX INFO: loaded from: classes.dex */
public class q2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static int f5722a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static double f5723b = 0.0d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static double f5724c = 0.0d;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static double f5725d = 0.0d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static double f5726e = 0.0d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static double f5727f = 0.0d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static double f5728g = 0.0d;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static double f5729h = 0.0d;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static double f5730i = 0.0d;
    public static double j = 0.29d;
    public static double k = 2.17d;
    public static double l = 1.2d;
    public static double m = 0.0d;
    public static double n = 0.015d;
    public static double o = 9.81d;
    public static boolean p = true;
    public static boolean q = false;
    public static int r;
    static int s;
    static long t = System.currentTimeMillis();
    static int u = 1690;
    static double v = 0.0d;

    static Double a(double d2) {
        long jCurrentTimeMillis = System.currentTimeMillis() - t;
        if (jCurrentTimeMillis < 500) {
            jCurrentTimeMillis = 1000;
        }
        double d3 = (d2 - f5727f) * 1000.0d;
        double d4 = jCurrentTimeMillis;
        Double.isNaN(d4);
        Double dValueOf = Double.valueOf(d3 / d4);
        f5727f = d2;
        t = System.currentTimeMillis();
        return dValueOf;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:7:0x003c  */
    public static int b(double d2, double d3) {
        double d4;
        f5723b = ((((j * k) * l) * d2) * d2) / 2.0d;
        if (q) {
            double d5 = v;
            if (d5 != 0.0d) {
                double dCurrentTimeMillis = System.currentTimeMillis() - t;
                Double.isNaN(dCurrentTimeMillis);
                m = Math.asin((d3 - d5) / ((dCurrentTimeMillis * d2) / 1000.0d));
            } else {
                m = 0.0d;
            }
        } else {
            m = 0.0d;
        }
        double d6 = n;
        double d7 = u;
        Double.isNaN(d7);
        f5724c = d6 * d7 * o * Math.cos(m);
        double d8 = u;
        double d9 = o;
        Double.isNaN(d8);
        f5725d = d8 * d9 * Math.sin(m);
        double dDoubleValue = a(d2).doubleValue();
        f5728g = dDoubleValue;
        double d10 = u;
        Double.isNaN(d10);
        double d11 = d10 * dDoubleValue;
        f5726e = d11;
        double d12 = f5723b + f5724c + f5725d + d11;
        f5729h = d12;
        double d13 = d12 * d2;
        f5730i = d13;
        double d14 = d13 / 1000.0d;
        int i2 = r;
        if (d14 >= i2 + 200) {
            return s;
        }
        if (p) {
            d4 = (d13 * 1.36d) / 1000.0d;
            if (d4 > i2) {
                d4 = i2;
            }
        } else {
            d4 = d13 / 1000.0d;
            if (d4 > i2) {
                d4 = i2;
            }
        }
        double d15 = d4 >= 0.0d ? d4 : 0.0d;
        v = d3;
        int i3 = (int) d15;
        s = i3;
        return i3;
    }
}
