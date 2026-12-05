package b.s;

import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PointF;
import android.util.Property;

/* JADX INFO: compiled from: PathProperty.java */
/* JADX INFO: loaded from: classes.dex */
class h<T> extends Property<T, Float> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Property<T, PointF> f3510a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final PathMeasure f3511b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final float f3512c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final float[] f3513d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final PointF f3514e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f3515f;

    h(Property<T, PointF> property, Path path) {
        super(Float.class, property.getName());
        this.f3513d = new float[2];
        this.f3514e = new PointF();
        this.f3510a = property;
        PathMeasure pathMeasure = new PathMeasure(path, false);
        this.f3511b = pathMeasure;
        this.f3512c = pathMeasure.getLength();
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public Float get(T t) {
        return Float.valueOf(this.f3515f);
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void set(T t, Float f2) {
        this.f3515f = f2.floatValue();
        this.f3511b.getPosTan(this.f3512c * f2.floatValue(), this.f3513d, null);
        PointF pointF = this.f3514e;
        float[] fArr = this.f3513d;
        pointF.x = fArr[0];
        pointF.y = fArr[1];
        this.f3510a.set(t, pointF);
    }
}
