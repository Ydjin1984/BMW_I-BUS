package androidx.fragment.app;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.content.res.Resources;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.AnimationUtils;
import android.view.animation.Transformation;

/* JADX INFO: compiled from: FragmentAnim.java */
/* JADX INFO: loaded from: classes.dex */
class f {

    /* JADX INFO: compiled from: FragmentAnim.java */
    class a implements b.g.h.b.InterfaceC0048b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Fragment f1526a;

        a(Fragment fragment) {
            this.f1526a = fragment;
        }

        @Override // b.g.h.b.InterfaceC0048b
        public void a() {
            if (this.f1526a.r() != null) {
                View viewR = this.f1526a.r();
                this.f1526a.A1(null);
                viewR.clearAnimation();
            }
            this.f1526a.C1(null);
        }
    }

    /* JADX INFO: compiled from: FragmentAnim.java */
    class b implements Animation.AnimationListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ ViewGroup f1527a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Fragment f1528b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ y.g f1529c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ b.g.h.b f1530d;

        /* JADX INFO: compiled from: FragmentAnim.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (b.this.f1528b.r() != null) {
                    b.this.f1528b.A1(null);
                    b bVar = b.this;
                    bVar.f1529c.a(bVar.f1528b, bVar.f1530d);
                }
            }
        }

        b(ViewGroup viewGroup, Fragment fragment, y.g gVar, b.g.h.b bVar) {
            this.f1527a = viewGroup;
            this.f1528b = fragment;
            this.f1529c = gVar;
            this.f1530d = bVar;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            this.f1527a.post(new a());
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
        }
    }

    /* JADX INFO: compiled from: FragmentAnim.java */
    class c extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ ViewGroup f1532a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f1533b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Fragment f1534c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ y.g f1535d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ b.g.h.b f1536e;

        c(ViewGroup viewGroup, View view, Fragment fragment, y.g gVar, b.g.h.b bVar) {
            this.f1532a = viewGroup;
            this.f1533b = view;
            this.f1534c = fragment;
            this.f1535d = gVar;
            this.f1536e = bVar;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f1532a.endViewTransition(this.f1533b);
            Animator animatorS = this.f1534c.s();
            this.f1534c.C1(null);
            if (animatorS == null || this.f1532a.indexOfChild(this.f1533b) >= 0) {
                return;
            }
            this.f1535d.a(this.f1534c, this.f1536e);
        }
    }

    static void a(Fragment fragment, d dVar, y.g gVar) {
        View view = fragment.J;
        ViewGroup viewGroup = fragment.I;
        viewGroup.startViewTransition(view);
        b.g.h.b bVar = new b.g.h.b();
        bVar.c(new a(fragment));
        gVar.b(fragment, bVar);
        if (dVar.f1537a != null) {
            e eVar = new e(dVar.f1537a, viewGroup, view);
            fragment.A1(fragment.J);
            eVar.setAnimationListener(new b(viewGroup, fragment, gVar, bVar));
            fragment.J.startAnimation(eVar);
            return;
        }
        Animator animator = dVar.f1538b;
        fragment.C1(animator);
        animator.addListener(new c(viewGroup, view, fragment, gVar, bVar));
        animator.setTarget(fragment.J);
        animator.start();
    }

    private static int b(Fragment fragment, boolean z, boolean z2) {
        if (z2) {
            return z ? fragment.N() : fragment.O();
        }
        return z ? fragment.w() : fragment.z();
    }

    static d c(Context context, Fragment fragment, boolean z, boolean z2) {
        int iJ = fragment.J();
        int iB = b(fragment, z, z2);
        boolean z3 = false;
        fragment.B1(0, 0, 0, 0);
        ViewGroup viewGroup = fragment.I;
        if (viewGroup != null) {
            int i2 = b.l.b.f3355c;
            if (viewGroup.getTag(i2) != null) {
                fragment.I.setTag(i2, null);
            }
        }
        ViewGroup viewGroup2 = fragment.I;
        if (viewGroup2 != null && viewGroup2.getLayoutTransition() != null) {
            return null;
        }
        Animation animationW0 = fragment.w0(iJ, z, iB);
        if (animationW0 != null) {
            return new d(animationW0);
        }
        Animator animatorX0 = fragment.x0(iJ, z, iB);
        if (animatorX0 != null) {
            return new d(animatorX0);
        }
        if (iB == 0 && iJ != 0) {
            iB = d(iJ, z);
        }
        if (iB != 0) {
            boolean zEquals = "anim".equals(context.getResources().getResourceTypeName(iB));
            if (zEquals) {
                try {
                    Animation animationLoadAnimation = AnimationUtils.loadAnimation(context, iB);
                    if (animationLoadAnimation != null) {
                        return new d(animationLoadAnimation);
                    }
                    z3 = true;
                } catch (Resources.NotFoundException e2) {
                    throw e2;
                } catch (RuntimeException unused) {
                }
            }
            if (!z3) {
                try {
                    Animator animatorLoadAnimator = AnimatorInflater.loadAnimator(context, iB);
                    if (animatorLoadAnimator != null) {
                        return new d(animatorLoadAnimator);
                    }
                } catch (RuntimeException e3) {
                    if (zEquals) {
                        throw e3;
                    }
                    Animation animationLoadAnimation2 = AnimationUtils.loadAnimation(context, iB);
                    if (animationLoadAnimation2 != null) {
                        return new d(animationLoadAnimation2);
                    }
                }
            }
        }
        return null;
    }

    private static int d(int i2, boolean z) {
        if (i2 == 4097) {
            return z ? b.l.a.f3351e : b.l.a.f3352f;
        }
        if (i2 == 4099) {
            return z ? b.l.a.f3349c : b.l.a.f3350d;
        }
        if (i2 != 8194) {
            return -1;
        }
        return z ? b.l.a.f3347a : b.l.a.f3348b;
    }

    /* JADX INFO: compiled from: FragmentAnim.java */
    static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Animation f1537a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Animator f1538b;

        d(Animation animation) {
            this.f1537a = animation;
            this.f1538b = null;
            if (animation == null) {
                throw new IllegalStateException("Animation cannot be null");
            }
        }

        d(Animator animator) {
            this.f1537a = null;
            this.f1538b = animator;
            if (animator == null) {
                throw new IllegalStateException("Animator cannot be null");
            }
        }
    }

    /* JADX INFO: compiled from: FragmentAnim.java */
    static class e extends AnimationSet implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final ViewGroup f1539b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final View f1540c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private boolean f1541d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private boolean f1542e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private boolean f1543f;

        e(Animation animation, ViewGroup viewGroup, View view) {
            super(false);
            this.f1543f = true;
            this.f1539b = viewGroup;
            this.f1540c = view;
            addAnimation(animation);
            viewGroup.post(this);
        }

        @Override // android.view.animation.AnimationSet, android.view.animation.Animation
        public boolean getTransformation(long j, Transformation transformation) {
            this.f1543f = true;
            if (this.f1541d) {
                return !this.f1542e;
            }
            if (!super.getTransformation(j, transformation)) {
                this.f1541d = true;
                b.g.l.y.a(this.f1539b, this);
            }
            return true;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f1541d || !this.f1543f) {
                this.f1539b.endViewTransition(this.f1540c);
                this.f1542e = true;
            } else {
                this.f1543f = false;
                this.f1539b.post(this);
            }
        }

        @Override // android.view.animation.Animation
        public boolean getTransformation(long j, Transformation transformation, float f2) {
            this.f1543f = true;
            if (this.f1541d) {
                return !this.f1542e;
            }
            if (!super.getTransformation(j, transformation, f2)) {
                this.f1541d = true;
                b.g.l.y.a(this.f1539b, this);
            }
            return true;
        }
    }
}
