package b.e.a.k.a;

import java.lang.reflect.Array;
import java.text.DecimalFormat;

/* JADX INFO: compiled from: TimeCycleSplineSet.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class f {
    protected a f2774a;
    protected int f2778e;
    protected String f2779f;
    protected long f2782i;
    protected int f2775b = 0;
    protected int[] f2776c = new int[10];
    protected float[][] f2777d = (float[][]) Array.newInstance((Class<?>) float.class, 10, 3);
    protected float[] f2780g = new float[3];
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
