package c.a.a.a.a;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;

/* JADX INFO: compiled from: ChartAnimator.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private ValueAnimator.AnimatorUpdateListener f3666a;
    protected float f3667b = 1.0f;
    protected float f3668c = 1.0f;

    public a(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        this.f3666a = animatorUpdateListener;
    }

    private ObjectAnimator e(int i2, b.c0 c0Var) {
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, "phaseY", 0.0f, 1.0f);
        objectAnimatorOfFloat.setInterpolator(c0Var);
        objectAnimatorOfFloat.setDuration(i2);
        return objectAnimatorOfFloat;
    }

    public void a(int i2) {
        b(i2, b.f3669a);
    }

    public void b(int i2, b.c0 c0Var) {
        ObjectAnimator objectAnimatorE = e(i2, c0Var);
        objectAnimatorE.addUpdateListener(this.f3666a);
        objectAnimatorE.start();
    }

    public float c() {
        return this.f3668c;
    }

    public float d() {
        return this.f3667b;
    }
}
