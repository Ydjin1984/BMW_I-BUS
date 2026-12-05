package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.Menu;
import android.view.ViewGroup;
import android.view.Window;

/* JADX INFO: compiled from: DecorToolbar.java */
/* JADX INFO: loaded from: classes.dex */
public interface h0 {
    void A(boolean z);

    void B(int i2);

    void a(Menu menu, androidx.appcompat.view.menu.m.a aVar);

    boolean b();

    boolean c();

    void collapseActionView();

    boolean d();

    boolean e();

    void f();

    boolean g();

    CharSequence getTitle();

    void h();

    void i(androidx.appcompat.view.menu.m.a aVar, androidx.appcompat.view.menu.g.a aVar2);

    void j(CharSequence charSequence);

    int k();

    void l(int i2);

    Menu m();

    void n(int i2);

    void o(u0 u0Var);

    ViewGroup p();

    void q(int i2);

    void r(boolean z);

    void s(Drawable drawable);

    void setIcon(int i2);

    void setIcon(Drawable drawable);

    void setTitle(CharSequence charSequence);

    void setWindowCallback(Window.Callback callback);

    void setWindowTitle(CharSequence charSequence);

    Context t();

    int u();

    b.g.l.f0 v(int i2, long j);

    void w();

    boolean x();

    void y();

    void z(Drawable drawable);
}
