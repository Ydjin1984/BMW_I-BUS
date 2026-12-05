package c.b.a.b.m;

import android.animation.TypeEvaluator;
import android.graphics.Matrix;

/* JADX INFO: compiled from: MatrixEvaluator.java */
/* JADX INFO: loaded from: classes.dex */
public class g implements TypeEvaluator<Matrix> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final float[] f4105a = new float[9];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final float[] f4106b = new float[9];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Matrix f4107c = new Matrix();

    public Matrix a(float f2, Matrix matrix, Matrix matrix2) {
        matrix.getValues(this.f4105a);
        matrix2.getValues(this.f4106b);
        for (int i2 = 0; i2 < 9; i2++) {
            float[] fArr = this.f4106b;
            float f3 = fArr[i2];
            float[] fArr2 = this.f4105a;
            fArr[i2] = fArr2[i2] + ((f3 - fArr2[i2]) * f2);
        }
        this.f4107c.setValues(this.f4106b);
        return this.f4107c;
    }
}
