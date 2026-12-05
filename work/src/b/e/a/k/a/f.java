package b.e.a.k.a;

import java.lang.reflect.Array;
import java.text.DecimalFormat;

/* JADX INFO: compiled from: TimeCycleSplineSet.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected a f2774a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected int f2778e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected String f2779f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected long f2782i;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int f2775b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected int[] f2776c = new int[10];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected float[][] f2777d = (float[][]) Array.newInstance((Class<?>) float.class, 10, 3);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected float[] f2780g = new float[3];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected boolean f2781h = false;
    protected float j = Float.NaN;

    public String toString() {
        String str = this.f2779f;
        DecimalFormat decimalFormat = new DecimalFormat("##.##");
        for (int i2 = 0; i2 < this.f2778e; i2++) {
            str = str + "[" + this.f2776c[i2] + " , " + decimalFormat.format(this.f2777d[i2]) + "] ";
        }
        return str;
    }
}
