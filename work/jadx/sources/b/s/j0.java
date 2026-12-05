package b.s;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: Visibility.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class j0 extends m {
    private static final String[] L = {"android:visibility:visibility", "android:visibility:parent"};
    private int M = 3;

    /* JADX INFO: compiled from: Visibility.java */
    class a extends n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ ViewGroup f3524a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f3525b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ View f3526c;

        a(ViewGroup viewGroup, View view, View view2) {
            this.f3524a = viewGroup;
            this.f3525b = view;
            this.f3526c = view2;
        }

        @Override // b.s.n, b.s.m.f
        public void a(m mVar) {
            x.a(this.f3524a).c(this.f3525b);
        }

        @Override // b.s.n, b.s.m.f
        public void b(m mVar) {
            if (this.f3525b.getParent() == null) {
                x.a(this.f3524a).a(this.f3525b);
            } else {
                j0.this.f();
            }
        }

        @Override // b.s.m.f
        public void e(m mVar) {
            this.f3526c.setTag(j.f3521b, null);
            x.a(this.f3524a).c(this.f3525b);
            mVar.P(this);
        }
    }

    /* JADX INFO: compiled from: Visibility.java */
    private static class b extends AnimatorListenerAdapter implements m.f, b.s.a.InterfaceC0073a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final View f3528a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f3529b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final ViewGroup f3530c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final boolean f3531d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private boolean f3532e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        boolean f3533f = false;

        b(View view, int i2, boolean z) {
            this.f3528a = view;
            this.f3529b = i2;
            this.f3530c = (ViewGroup) view.getParent();
            this.f3531d = z;
            g(true);
        }

        private void f() {
            if (!this.f3533f) {
                c0.h(this.f3528a, this.f3529b);
                ViewGroup viewGroup = this.f3530c;
                if (viewGroup != null) {
                    viewGroup.invalidate();
                }
            }
            g(false);
        }

        private void g(boolean z) {
            ViewGroup viewGroup;
            if (!this.f3531d || this.f3532e == z || (viewGroup = this.f3530c) == null) {
                return;
            }
            this.f3532e = z;
            x.c(viewGroup, z);
        }

        @Override // b.s.m.f
        public void a(m mVar) {
            g(false);
        }

        @Override // b.s.m.f
        public void b(m mVar) {
            g(true);
        }

        @Override // b.s.m.f
        public void c(m mVar) {
        }

        @Override // b.s.m.f
        public void d(m mVar) {
        }

        @Override // b.s.m.f
        public void e(m mVar) {
            f();
            mVar.P(this);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
            this.f3533f = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            f();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener, b.s.a.InterfaceC0073a
        public void onAnimationPause(Animator animator) {
            if (this.f3533f) {
                return;
            }
            c0.h(this.f3528a, this.f3529b);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationRepeat(Animator animator) {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener, b.s.a.InterfaceC0073a
        public void onAnimationResume(Animator animator) {
            if (this.f3533f) {
                return;
            }
            c0.h(this.f3528a, 0);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
        }
    }

    /* JADX INFO: compiled from: Visibility.java */
    private static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        boolean f3534a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f3535b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f3536c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f3537d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        ViewGroup f3538e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        ViewGroup f3539f;

        c() {
        }
    }

    private void c0(s sVar) {
        sVar.f3574a.put("android:visibility:visibility", Integer.valueOf(sVar.f3575b.getVisibility()));
        sVar.f3574a.put("android:visibility:parent", sVar.f3575b.getParent());
        int[] iArr = new int[2];
        sVar.f3575b.getLocationOnScreen(iArr);
        sVar.f3574a.put("android:visibility:screenLocation", iArr);
    }

    private c d0(s sVar, s sVar2) {
        c cVar = new c();
        cVar.f3534a = false;
        cVar.f3535b = false;
        if (sVar == null || !sVar.f3574a.containsKey("android:visibility:visibility")) {
            cVar.f3536c = -1;
            cVar.f3538e = null;
        } else {
            cVar.f3536c = ((Integer) sVar.f3574a.get("android:visibility:visibility")).intValue();
            cVar.f3538e = (ViewGroup) sVar.f3574a.get("android:visibility:parent");
        }
        if (sVar2 == null || !sVar2.f3574a.containsKey("android:visibility:visibility")) {
            cVar.f3537d = -1;
            cVar.f3539f = null;
        } else {
            cVar.f3537d = ((Integer) sVar2.f3574a.get("android:visibility:visibility")).intValue();
            cVar.f3539f = (ViewGroup) sVar2.f3574a.get("android:visibility:parent");
        }
        if (sVar != null && sVar2 != null) {
            int i2 = cVar.f3536c;
            int i3 = cVar.f3537d;
            if (i2 == i3 && cVar.f3538e == cVar.f3539f) {
                return cVar;
            }
            if (i2 != i3) {
                if (i2 == 0) {
                    cVar.f3535b = false;
                    cVar.f3534a = true;
                } else if (i3 == 0) {
                    cVar.f3535b = true;
                    cVar.f3534a = true;
                }
            } else if (cVar.f3539f == null) {
                cVar.f3535b = false;
                cVar.f3534a = true;
            } else if (cVar.f3538e == null) {
                cVar.f3535b = true;
                cVar.f3534a = true;
            }
        } else if (sVar == null && cVar.f3537d == 0) {
            cVar.f3535b = true;
            cVar.f3534a = true;
        } else if (sVar2 == null && cVar.f3536c == 0) {
            cVar.f3535b = false;
            cVar.f3534a = true;
        }
        return cVar;
    }

    @Override // b.s.m
    public String[] D() {
        return L;
    }

    @Override // b.s.m
    public boolean F(s sVar, s sVar2) {
        if (sVar == null && sVar2 == null) {
            return false;
        }
        if (sVar != null && sVar2 != null && sVar2.f3574a.containsKey("android:visibility:visibility") != sVar.f3574a.containsKey("android:visibility:visibility")) {
            return false;
        }
        c cVarD0 = d0(sVar, sVar2);
        if (cVarD0.f3534a) {
            return cVarD0.f3536c == 0 || cVarD0.f3537d == 0;
        }
        return false;
    }

    public abstract Animator e0(ViewGroup viewGroup, View view, s sVar, s sVar2);

    public Animator f0(ViewGroup viewGroup, s sVar, int i2, s sVar2, int i3) {
        if ((this.M & 1) != 1 || sVar2 == null) {
            return null;
        }
        if (sVar == null) {
            View view = (View) sVar2.f3575b.getParent();
            if (d0(t(view, false), E(view, false)).f3534a) {
                return null;
            }
        }
        return e0(viewGroup, sVar2.f3575b, sVar, sVar2);
    }

    @Override // b.s.m
    public void g(s sVar) {
        c0(sVar);
    }

    public abstract Animator g0(ViewGroup viewGroup, View view, s sVar, s sVar2);

    /* JADX WARN: Code duplicated, block: B:25:0x0045  */
    public Animator h0(ViewGroup viewGroup, s sVar, int i2, s sVar2, int i3) {
        View view;
        boolean z;
        boolean z2;
        View view2;
        if ((this.M & 2) != 2 || sVar == null) {
            return null;
        }
        View view3 = sVar.f3575b;
        View viewA = sVar2 != null ? sVar2.f3575b : null;
        int i4 = j.f3521b;
        View view4 = (View) view3.getTag(i4);
        if (view4 != null) {
            view2 = null;
            z2 = true;
        } else {
            if (viewA == null || viewA.getParent() == null) {
                if (viewA != null) {
                    view = null;
                    z = false;
                } else {
                    viewA = null;
                    view = null;
                    z = true;
                }
            } else if (i3 == 4 || view3 == viewA) {
                view = viewA;
                z = false;
                viewA = null;
            } else {
                viewA = null;
                view = null;
                z = true;
            }
            if (z) {
                if (view3.getParent() != null) {
                    if (view3.getParent() instanceof View) {
                        View view5 = (View) view3.getParent();
                        if (d0(E(view5, true), t(view5, true)).f3534a) {
                            int id = view5.getId();
                            if (view5.getParent() != null || id == -1 || viewGroup.findViewById(id) == null || !this.A) {
                            }
                        } else {
                            viewA = r.a(viewGroup, view3, view5);
                        }
                    }
                    z2 = false;
                    View view6 = view;
                    view4 = viewA;
                    view2 = view6;
                }
                view2 = view;
                z2 = false;
                view4 = view3;
            } else {
                z2 = false;
                View view7 = view;
                view4 = viewA;
                view2 = view7;
            }
        }
        if (view4 == null) {
            if (view2 == null) {
                return null;
            }
            int visibility = view2.getVisibility();
            c0.h(view2, 0);
            Animator animatorG0 = g0(viewGroup, view2, sVar, sVar2);
            if (animatorG0 != null) {
                b bVar = new b(view2, i3, true);
                animatorG0.addListener(bVar);
                b.s.a.a(animatorG0, bVar);
                a(bVar);
            } else {
                c0.h(view2, visibility);
            }
            return animatorG0;
        }
        if (!z2) {
            int[] iArr = (int[]) sVar.f3574a.get("android:visibility:screenLocation");
            int i5 = iArr[0];
            int i6 = iArr[1];
            int[] iArr2 = new int[2];
            viewGroup.getLocationOnScreen(iArr2);
            view4.offsetLeftAndRight((i5 - iArr2[0]) - view4.getLeft());
            view4.offsetTopAndBottom((i6 - iArr2[1]) - view4.getTop());
            x.a(viewGroup).a(view4);
        }
        Animator animatorG1 = g0(viewGroup, view4, sVar, sVar2);
        if (!z2) {
            if (animatorG1 == null) {
                x.a(viewGroup).c(view4);
            } else {
                view3.setTag(i4, view4);
                a(new a(viewGroup, view4, view3));
            }
        }
        return animatorG1;
    }

    public void i0(int i2) {
        if ((i2 & (-4)) != 0) {
            throw new IllegalArgumentException("Only MODE_IN and MODE_OUT flags are allowed");
        }
        this.M = i2;
    }

    @Override // b.s.m
    public void j(s sVar) {
        c0(sVar);
    }

    @Override // b.s.m
    public Animator n(ViewGroup viewGroup, s sVar, s sVar2) {
        c cVarD0 = d0(sVar, sVar2);
        if (!cVarD0.f3534a) {
            return null;
        }
        if (cVarD0.f3538e == null && cVarD0.f3539f == null) {
            return null;
        }
        return cVarD0.f3535b ? f0(viewGroup, sVar, cVarD0.f3536c, sVar2, cVarD0.f3537d) : h0(viewGroup, sVar, cVarD0.f3536c, sVar2, cVarD0.f3537d);
    }
}
