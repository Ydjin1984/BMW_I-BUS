package com.jetradarmobile.snowfall;

import e.t.d.j;
import e.t.d.p;
import e.t.d.t;
import e.w.f;
import java.util.Random;

/* JADX INFO: compiled from: Randomizer.kt */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final /* synthetic */ f[] f7109a = {t.d(new p(t.a(c.class), "random", "getRandom()Ljava/util/Random;"))};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final e.d f7110b = e.f.a(a.f7111c);

    /* JADX INFO: compiled from: Randomizer.kt */
    static final class a extends j implements e.t.c.a<Random> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f7111c = new a();

        a() {
            super(0);
        }

        @Override // e.t.c.a
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public final Random a() {
            return new Random();
        }
    }

    private final Random a() {
        e.d dVar = this.f7110b;
        f fVar = f7109a[0];
        return (Random) dVar.getValue();
    }

    public static /* bridge */ /* synthetic */ int f(c cVar, int i2, int i3, boolean z, int i4, Object obj) {
        if ((i4 & 4) != 0) {
            z = false;
        }
        return cVar.d(i2, i3, z);
    }

    public final double b(int i2) {
        double dNextDouble = a().nextDouble();
        double d2 = i2 + 1;
        Double.isNaN(d2);
        return dNextDouble * d2;
    }

    public final double c() {
        double dNextGaussian = a().nextGaussian();
        double d2 = 3;
        Double.isNaN(d2);
        double d3 = dNextGaussian / d2;
        return (d3 <= ((double) (-1)) || d3 >= ((double) 1)) ? c() : d3;
    }

    public final int d(int i2, int i3, boolean z) {
        return e(i3 - i2, z) + i2;
    }

    public final int e(int i2, boolean z) {
        if (!z) {
            return a().nextInt(i2 + 1);
        }
        double dAbs = Math.abs(c());
        double d2 = i2 + 1;
        Double.isNaN(d2);
        return (int) (dAbs * d2);
    }

    public final int g() {
        return a().nextBoolean() ? 1 : -1;
    }
}
