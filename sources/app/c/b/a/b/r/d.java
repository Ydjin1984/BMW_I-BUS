package c.b.a.b.r;

import android.animation.TypeEvaluator;
import android.graphics.drawable.Drawable;
import android.util.Property;

/* JADX INFO: compiled from: CircularRevealWidget.java */
/* JADX INFO: loaded from: classes.dex */
public interface d {

    /* JADX INFO: compiled from: CircularRevealWidget.java */
    public static class b implements TypeEvaluator<e> {
        public static final TypeEvaluator<e> f4145a = new b();
        private final e f4146b = new e();

        @Override // android.animation.TypeEvaluator
        public e evaluate(float f2, e eVar, e eVar2) {
            this.f4146b.a(c.b.a.b.x.a.c(eVar.f4149a, eVar2.f4149a, f2), c.b.a.b.x.a.c(eVar.f4150b, eVar2.f4150b, f2), c.b.a.b.x.a.c(eVar.f4151c, eVar2.f4151c, f2));
            return this.f4146b;
        }
    }

    /* JADX INFO: compiled from: CircularRevealWidget.java */
    public static class c extends Property<d, e> {
        public static final Property<d, e> f4147a = new c("circularReveal");

        private c(String str) {
            super(e.class, str);
        }

        @Override // android.util.Property
        public e get(d dVar) {
            return dVar.getRevealInfo();
        }

        @Override // android.util.Property
        public void set(d dVar, e eVar) {
            dVar.setRevealInfo(eVar);
        }
    }
    /* JADX INFO: compiled from: CircularRevealWidget.java */
    public static class C0087d extends Property<d, Integer> {
        public static final Property<d, Integer> f4148a = new C0087d("circularRevealScrimColor");

        private C0087d(String str) {
            super(Integer.class, str);
        }

        @Override // android.util.Property
        public Integer get(d dVar) {
            return Integer.valueOf(dVar.getCircularRevealScrimColor());
        }

        @Override // android.util.Property
        public void set(d dVar, Integer num) {
            dVar.setCircularRevealScrimColor(num.intValue());
        }
    }

    /* JADX INFO: compiled from: CircularRevealWidget.java */
    public static class e {
        public float f4149a;
        public float f4150b;
        public float f4151c;

        public void a(float f2, float f3, float f4) {
            this.f4149a = f2;
            this.f4150b = f3;
            this.f4151c = f4;
        }

        private e() {
        }

        public e(float f2, float f3, float f4) {
            this.f4149a = f2;
            this.f4150b = f3;
            this.f4151c = f4;
        }
    }

    void a();

    void b();

    int getCircularRevealScrimColor();

    e getRevealInfo();

    void setCircularRevealOverlayDrawable(Drawable drawable);

    void setCircularRevealScrimColor(int i2);

    void setRevealInfo(e eVar);
}
