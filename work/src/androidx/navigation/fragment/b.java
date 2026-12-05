package androidx.navigation.fragment;

import android.app.Dialog;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.h;
import androidx.navigation.NavController;
import androidx.navigation.m;
import androidx.navigation.q;
import androidx.navigation.r;
import androidx.navigation.u;

/* JADX INFO: compiled from: NavHostFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends Fragment {
    private m c0;
    private Boolean d0 = null;
    private View e0;
    private int f0;
    private boolean g0;

    public static NavController U1(Fragment fragment) {
        for (Fragment fragmentK = fragment; fragmentK != null; fragmentK = fragmentK.K()) {
            if (fragmentK instanceof b) {
                return ((b) fragmentK).W1();
            }
            Fragment fragmentW0 = fragmentK.L().w0();
            if (fragmentW0 instanceof b) {
                return ((b) fragmentW0).W1();
            }
        }
        View viewA0 = fragment.a0();
        if (viewA0 != null) {
            return q.a(viewA0);
        }
        Dialog dialogY1 = fragment instanceof androidx.fragment.app.d ? ((androidx.fragment.app.d) fragment).Y1() : null;
        if (dialogY1 != null && dialogY1.getWindow() != null) {
            return q.a(dialogY1.getWindow().getDecorView());
        }
        throw new IllegalStateException("Fragment " + fragment + " does not have a NavController set");
    }

    private int V1() {
        int iF = F();
        return (iF == 0 || iF == -1) ? c.f1840a : iF;
    }

    @Override // androidx.fragment.app.Fragment
    public void C0() {
        super.C0();
        View view = this.e0;
        if (view != null && q.a(view) == this.c0) {
            q.d(this.e0, null);
        }
        this.e0 = null;
    }

    @Override // androidx.fragment.app.Fragment
    public void H0(Context context, AttributeSet attributeSet, Bundle bundle) {
        super.H0(context, attributeSet, bundle);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, u.p);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(u.q, 0);
        if (resourceId != 0) {
            this.f0 = resourceId;
        }
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, d.r);
        if (typedArrayObtainStyledAttributes2.getBoolean(d.s, false)) {
            this.g0 = true;
        }
        typedArrayObtainStyledAttributes2.recycle();
    }

    @Override // androidx.fragment.app.Fragment
    public void O0(boolean z) {
        m mVar = this.c0;
        if (mVar != null) {
            mVar.b(z);
        } else {
            this.d0 = Boolean.valueOf(z);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void R0(Bundle bundle) {
        super.R0(bundle);
        Bundle bundleQ = this.c0.q();
        if (bundleQ != null) {
            bundle.putBundle("android-support-nav:fragment:navControllerState", bundleQ);
        }
        if (this.g0) {
            bundle.putBoolean("android-support-nav:fragment:defaultHost", true);
        }
        int i2 = this.f0;
        if (i2 != 0) {
            bundle.putInt("android-support-nav:fragment:graphId", i2);
        }
    }

    @Deprecated
    protected r<? extends a.C0032a> T1() {
        return new a(v1(), u(), V1());
    }

    @Override // androidx.fragment.app.Fragment
    public void U0(View view, Bundle bundle) {
        super.U0(view, bundle);
        if (!(view instanceof ViewGroup)) {
            throw new IllegalStateException("created host view " + view + " is not a ViewGroup");
        }
        q.d(view, this.c0);
        if (view.getParent() != null) {
            View view2 = (View) view.getParent();
            this.e0 = view2;
            if (view2.getId() == F()) {
                q.d(this.e0, this.c0);
            }
        }
    }

    public final NavController W1() {
        m mVar = this.c0;
        if (mVar != null) {
            return mVar;
        }
        throw new IllegalStateException("NavController is not available before onCreate()");
    }

    protected void X1(NavController navController) {
        navController.i().a(new DialogFragmentNavigator(v1(), u()));
        navController.i().a(T1());
    }

    @Override // androidx.fragment.app.Fragment
    public void s0(Context context) {
        super.s0(context);
        if (this.g0) {
            L().l().u(this).i();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void t0(Fragment fragment) {
        super.t0(fragment);
        ((DialogFragmentNavigator) this.c0.i().d(DialogFragmentNavigator.class)).h(fragment);
    }

    @Override // androidx.fragment.app.Fragment
    public void v0(Bundle bundle) {
        Bundle bundle2;
        m mVar = new m(v1());
        this.c0 = mVar;
        mVar.u(this);
        this.c0.v(u1().c());
        m mVar2 = this.c0;
        Boolean bool = this.d0;
        mVar2.b(bool != null && bool.booleanValue());
        this.d0 = null;
        this.c0.w(m());
        X1(this.c0);
        if (bundle != null) {
            bundle2 = bundle.getBundle("android-support-nav:fragment:navControllerState");
            if (bundle.getBoolean("android-support-nav:fragment:defaultHost", false)) {
                this.g0 = true;
                L().l().u(this).i();
            }
            this.f0 = bundle.getInt("android-support-nav:fragment:graphId");
        } else {
            bundle2 = null;
        }
        if (bundle2 != null) {
            this.c0.p(bundle2);
        }
        int i2 = this.f0;
        if (i2 != 0) {
            this.c0.r(i2);
        } else {
            Bundle bundleT = t();
            int i3 = bundleT != null ? bundleT.getInt("android-support-nav:fragment:graphId") : 0;
            Bundle bundle3 = bundleT != null ? bundleT.getBundle("android-support-nav:fragment:startDestinationArgs") : null;
            if (i3 != 0) {
                this.c0.s(i3, bundle3);
            }
        }
        super.v0(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        h hVar = new h(layoutInflater.getContext());
        hVar.setId(V1());
        return hVar;
    }
}
