package b.e.a.k.a;

import java.text.DecimalFormat;

/* JADX INFO: compiled from: SplineSet.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class e {
    protected a f2769a;
    protected int[] f2770b = new int[10];
    protected float[] f2771c = new float[10];
    private int f2772d;
    private String f2773e;

    public float a(float f2) {
        return (float) this.f2769a.a(f2, 0);
    }

    public String toString() {
        String str = this.f2773e;
        DecimalFormat decimalFormat = new DecimalFormat("##.##");
        for (int i2 = 0; i2 < this.f2772d; i2++) {
            str = str + "[" + this.f2770b[i2] + " , " + decimalFormat.format(this.f2771c[i2]) + "] ";
        }
        return str;
    }
}
