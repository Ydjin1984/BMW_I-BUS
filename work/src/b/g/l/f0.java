package b.g.l;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.os.Build;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.Interpolator;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: ViewPropertyAnimatorCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class f0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final WeakReference<View> f3190a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Runnable f3191b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Runnable f3192c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f3193d = -1;

    /* JADX INFO: compiled from: ViewPropertyAnimatorCompat.java */
    class a extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ g0 f3194a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f3195b;

        a(g0 g0Var, View view) {
            this.f3194a = g0Var;
            this.f3195b = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
            this.f3194a.c(this.f3195b);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f3194a.a(this.f3195b);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            this.f3194a.b(this.f3195b);
        }
    }

    /* JADX INFO: compiled from: ViewPropertyAnimatorCompat.java */
    static class b {
        static ViewPropertyAnimator a(ViewPropertyAnimator viewPropertyAnimator, ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
            return viewPropertyAnimator.setUpdateListener(animatorUpdateListener);
        }
    }

    /* JADX INFO: compiled from: ViewPropertyAnimatorCompat.java */
    static class c implements g0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        f0 f3197a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f3198b;

        c(f0 f0Var) {
            this.f3197a = f0Var;
        }

        @Override // b.g.l.g0
        @SuppressLint({"WrongConstant"})
        public void a(View view) {
            int i2 = this.f3197a.f3193d;
            if (i2 > -1) {
                view.setLayerType(i2, null);
                this.f3197a.f3193d = -1;
            }
            if (Build.VERSION.SDK_INT >= 16 || !this.f3198b) {
                f0 f0Var = this.f3197a;
                Runnable runnable = f0Var.f3192c;
                if (runnable != null) {
                    f0Var.f3192c = null;
                    runnable.run();
                }
                Object tag = view.getTag(2113929216);
                g0 g0Var = tag instanceof g0 ? (g0) tag : null;
                if (g0Var != null) {
                    g0Var.a(view);
                }
                this.f3198b = true;
            }
        }

        @Override // b.g.l.g0
        public void b(View view) {
            this.f3198b = false;
            if (this.f3197a.f3193d > -1) {
                view.setLayerType(2, null);
            }
            f0 f0Var = this.f3197a;
            Runnable runnable = f0Var.f3191b;
            if (runnable != null) {
                f0Var.f3191b = null;
                runnable.run();
            }
            Object tag = view.getTag(2113929216);
            g0 g0Var = tag instanceof g0 ? (g0) tag : null;
            if (g0Var != null) {
                g0Var.b(view);
            }
        }

        @Override // b.g.l.g0
        public void c(View view) {
            Object tag = view.getTag(2113929216);
            g0 g0Var = tag instanceof g0 ? (g0) tag : null;
            if (g0Var != null) {
                g0Var.c(view);
            }
        }
    }

    f0(View view) {
        this.f3190a = new WeakReference<>(view);
    }

    private void h(View view, g0 g0Var) {
        if (g0Var != null) {
            view.animate().setListener(new a(g0Var, view));
        } else {
            view.animate().setListener(null);
        }
    }

    public f0 a(float f2) {
        View view = this.f3190a.get();
        if (view != null) {
            view.animate().alpha(f2);
        }
        return this;
    }

    public void b() {
        View view = this.f3190a.get();
        if (view != null) {
            view.animate().cancel();
        }
    }

    public long c() {
        View view = this.f3190a.get();
        if (view != null) {
            return view.animate().getDuration();
        }
        return 0L;
    }

    public f0 e(long j) {
        View view = this.f3190a.get();
        if (view != null) {
            view.animate().setDuration(j);
        }
        return this;
    }

    public f0 f(Interpolator interpolator) {
        View view = this.f3190a.get();
        if (view != null) {
            view.animate().setInterpolator(interpolator);
        }
        return this;
    }

    public f0 g(g0 g0Var) {
        View view = this.f3190a.get();
        if (view != null) {
            if (Build.VERSION.SDK_INT >= 16) {
                h(view, g0Var);
            } else {
                view.setTag(2113929216, g0Var);
                h(view, new c(this));
            }
        }
        return this;
    }

    public f0 i(long j) {
        View view = this.f3190a.get();
        if (view != null) {
            view.animate().setStartDelay(j);
        }
        return this;
    }

    public f0 j(final i0 i0Var) {
        final View view = this.f3190a.get();
        if (view != null && Build.VERSION.SDK_INT >= 19) {
            b.a(view.animate(), i0Var != null ? new ValueAnimator.AnimatorUpdateListener() { // from class: b.g.l.b
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    i0Var.a(view);
                }
            } : null);
        }
        return this;
    }

    public void k() {
        View view = this.f3190a.get();
        if (view != null) {
            view.animate().start();
        }
    }

    public f0 l(float f2) {
        View view = this.f3190a.get();
        if (view != null) {
            view.animate().translationY(f2);
        }
        return this;
    }
}
