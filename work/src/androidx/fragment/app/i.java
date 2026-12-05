package androidx.fragment.app;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;

/* JADX INFO: compiled from: FragmentController.java */
/* JADX INFO: loaded from: classes.dex */
public class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final k<?> f1548a;

    private i(k<?> kVar) {
        this.f1548a = kVar;
    }

    public static i b(k<?> kVar) {
        return new i((k) b.g.k.h.g(kVar, "callbacks == null"));
    }

    public void a(Fragment fragment) {
        k<?> kVar = this.f1548a;
        kVar.f1554f.j(kVar, kVar, fragment);
    }

    public void c() {
        this.f1548a.f1554f.y();
    }

    public void d(Configuration configuration) {
        this.f1548a.f1554f.A(configuration);
    }

    public boolean e(MenuItem menuItem) {
        return this.f1548a.f1554f.B(menuItem);
    }

    public void f() {
        this.f1548a.f1554f.C();
    }

    public boolean g(Menu menu, MenuInflater menuInflater) {
        return this.f1548a.f1554f.D(menu, menuInflater);
    }

    public void h() {
        this.f1548a.f1554f.E();
    }

    public void i() {
        this.f1548a.f1554f.G();
    }

    public void j(boolean z) {
        this.f1548a.f1554f.H(z);
    }

    public boolean k(MenuItem menuItem) {
        return this.f1548a.f1554f.J(menuItem);
    }

    public void l(Menu menu) {
        this.f1548a.f1554f.K(menu);
    }

    public void m() {
        this.f1548a.f1554f.M();
    }

    public void n(boolean z) {
        this.f1548a.f1554f.N(z);
    }

    public boolean o(Menu menu) {
        return this.f1548a.f1554f.O(menu);
    }

    public void p() {
        this.f1548a.f1554f.Q();
    }

    public void q() {
        this.f1548a.f1554f.R();
    }

    public void r() {
        this.f1548a.f1554f.T();
    }

    public boolean s() {
        return this.f1548a.f1554f.a0(true);
    }

    public n t() {
        return this.f1548a.f1554f;
    }

    public void u() {
        this.f1548a.f1554f.Q0();
    }

    public View v(View view, String str, Context context, AttributeSet attributeSet) {
        return this.f1548a.f1554f.t0().onCreateView(view, str, context, attributeSet);
    }

    public void w(Parcelable parcelable) {
        k<?> kVar = this.f1548a;
        if (!(kVar instanceof androidx.lifecycle.x)) {
            throw new IllegalStateException("Your FragmentHostCallback must implement ViewModelStoreOwner to call restoreSaveState(). Call restoreAllState()  if you're still using retainNestedNonConfig().");
        }
        kVar.f1554f.d1(parcelable);
    }

    public Parcelable x() {
        return this.f1548a.f1554f.f1();
    }
}
