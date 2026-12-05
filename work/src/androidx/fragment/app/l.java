package androidx.fragment.app;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: FragmentLayoutInflaterFactory.java */
/* JADX INFO: loaded from: classes.dex */
class l implements LayoutInflater.Factory2 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final n f1555b;

    /* JADX INFO: compiled from: FragmentLayoutInflaterFactory.java */
    class a implements View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ v f1556b;

        a(v vVar) {
            this.f1556b = vVar;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(View view) {
            Fragment fragmentK = this.f1556b.k();
            this.f1556b.m();
            d0.n((ViewGroup) fragmentK.J.getParent(), l.this.f1555b).j();
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(View view) {
        }
    }

    l(n nVar) {
        this.f1555b = nVar;
    }

    @Override // android.view.LayoutInflater.Factory
    public View onCreateView(String str, Context context, AttributeSet attributeSet) {
        return onCreateView(null, str, context, attributeSet);
    }

    @Override // android.view.LayoutInflater.Factory2
    public View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        v vVarV;
        if (h.class.getName().equals(str)) {
            return new h(context, attributeSet, this.f1555b);
        }
        if (!"fragment".equals(str)) {
            return null;
        }
        String attributeValue = attributeSet.getAttributeValue(null, "class");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.l.c.f3359d);
        if (attributeValue == null) {
            attributeValue = typedArrayObtainStyledAttributes.getString(b.l.c.f3360e);
        }
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(b.l.c.f3361f, -1);
        String string = typedArrayObtainStyledAttributes.getString(b.l.c.f3362g);
        typedArrayObtainStyledAttributes.recycle();
        if (attributeValue == null || !j.b(context.getClassLoader(), attributeValue)) {
            return null;
        }
        int id = view != null ? view.getId() : 0;
        if (id == -1 && resourceId == -1 && string == null) {
            throw new IllegalArgumentException(attributeSet.getPositionDescription() + ": Must specify unique android:id, android:tag, or have a parent with an id for " + attributeValue);
        }
        Fragment fragmentG0 = resourceId != -1 ? this.f1555b.g0(resourceId) : null;
        if (fragmentG0 == null && string != null) {
            fragmentG0 = this.f1555b.h0(string);
        }
        if (fragmentG0 == null && id != -1) {
            fragmentG0 = this.f1555b.g0(id);
        }
        if (fragmentG0 == null) {
            fragmentG0 = this.f1555b.p0().a(context.getClassLoader(), attributeValue);
            fragmentG0.p = true;
            fragmentG0.y = resourceId != 0 ? resourceId : id;
            fragmentG0.z = id;
            fragmentG0.A = string;
            fragmentG0.q = true;
            n nVar = this.f1555b;
            fragmentG0.u = nVar;
            fragmentG0.v = nVar.s0();
            fragmentG0.H0(this.f1555b.s0().j(), attributeSet, fragmentG0.f1395d);
            vVarV = this.f1555b.g(fragmentG0);
            if (n.E0(2)) {
                Log.v("FragmentManager", "Fragment " + fragmentG0 + " has been inflated via the <fragment> tag: id=0x" + Integer.toHexString(resourceId));
            }
        } else {
            if (fragmentG0.q) {
                throw new IllegalArgumentException(attributeSet.getPositionDescription() + ": Duplicate id 0x" + Integer.toHexString(resourceId) + ", tag " + string + ", or parent id 0x" + Integer.toHexString(id) + " with another fragment for " + attributeValue);
            }
            fragmentG0.q = true;
            n nVar2 = this.f1555b;
            fragmentG0.u = nVar2;
            fragmentG0.v = nVar2.s0();
            fragmentG0.H0(this.f1555b.s0().j(), attributeSet, fragmentG0.f1395d);
            vVarV = this.f1555b.v(fragmentG0);
            if (n.E0(2)) {
                Log.v("FragmentManager", "Retained Fragment " + fragmentG0 + " has been re-attached via the <fragment> tag: id=0x" + Integer.toHexString(resourceId));
            }
        }
        fragmentG0.I = (ViewGroup) view;
        vVarV.m();
        vVarV.j();
        View view2 = fragmentG0.J;
        if (view2 == null) {
            throw new IllegalStateException("Fragment " + attributeValue + " did not create a view.");
        }
        if (resourceId != 0) {
            view2.setId(resourceId);
        }
        if (fragmentG0.J.getTag() == null) {
            fragmentG0.J.setTag(string);
        }
        fragmentG0.J.addOnAttachStateChangeListener(new a(vVarV));
        return fragmentG0.J;
    }
}
