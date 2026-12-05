package b.s;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: Fade.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends j0 {

    /* JADX INFO: compiled from: Fade.java */
    class a extends n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ View f3483a;

        a(View view) {
            this.f3483a = view;
        }

        @Override // b.s.m.f
        public void e(m mVar) {
            c0.g(this.f3483a, 1.0f);
            c0.a(this.f3483a);
            mVar.P(this);
        }
    }

    /* JADX INFO: compiled from: Fade.java */
    private static class b extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final View f3485a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private boolean f3486b = false;

        b(View view) {
            this.f3485a = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            c0.g(this.f3485a, 1.0f);
            if (this.f3486b) {
                this.f3485a.setLayerType(0, null);
            }
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            if (b.g.l.b0.Q(this.f3485a) && this.f3485a.getLayerType() == 0) {
                this.f3486b = true;
                this.f3485a.setLayerType(2, null);
            }
        }
    }

    public d(int i2) {
        i0(i2);
    }

    private Animator j0(View view, float f2, float f3) {
        if (f2 == f3) {
            return null;
        }
        c0.g(view, f2);
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, c0.f3481b, f3);
        objectAnimatorOfFloat.addListener(new b(view));
        a(new a(view));
        return objectAnimatorOfFloat;
    }

    private static float k0(s sVar, float f2) {
        Float f3;
        return (sVar == null || (f3 = (Float) sVar.f3574a.get("android:fade:transitionAlpha")) == null) ? f2 : f3.floatValue();
    }

    @Override // b.s.j0
    public Animator e0(ViewGroup viewGroup, View view, s sVar, s sVar2) {
        float fK0 = k0(sVar, 0.0f);
        return j0(view, fK0 != 1.0f ? fK0 : 0.0f, 1.0f);
    }

    @Override // b.s.j0
    public Animator g0(ViewGroup viewGroup, View view, s sVar, s sVar2) {
        c0.e(view);
        return j0(view, k0(sVar, 1.0f), 0.0f);
    }

    @Override // b.s.j0, b.s.m
    public void j(s sVar) {
        super.j(sVar);
        sVar.f3574a.put("android:fade:transitionAlpha", Float.valueOf(c0.c(sVar.f3575b)));
    }
}
