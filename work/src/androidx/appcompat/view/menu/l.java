package androidx.appcompat.view.menu;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Build;
import android.view.Display;
import android.view.View;
import android.view.WindowManager;
import android.widget.PopupWindow;
import b.g.l.b0;

/* JADX INFO: compiled from: MenuPopupHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f429a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final g f430b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f431c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f432d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f433e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private View f434f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f435g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f436h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private m.a f437i;
    private k j;
    private PopupWindow.OnDismissListener k;
    private final PopupWindow.OnDismissListener l;

    /* JADX INFO: compiled from: MenuPopupHelper.java */
    class a implements PopupWindow.OnDismissListener {
        a() {
        }

        @Override // android.widget.PopupWindow.OnDismissListener
        public void onDismiss() {
            l.this.e();
        }
    }

    public l(Context context, g gVar, View view, boolean z, int i2) {
        this(context, gVar, view, z, i2, 0);
    }

    private k a() {
        Display defaultDisplay = ((WindowManager) this.f429a.getSystemService("window")).getDefaultDisplay();
        Point point = new Point();
        if (Build.VERSION.SDK_INT >= 17) {
            defaultDisplay.getRealSize(point);
        } else {
            defaultDisplay.getSize(point);
        }
        k dVar = Math.min(point.x, point.y) >= this.f429a.getResources().getDimensionPixelSize(b.a.d.f2451c) ? new d(this.f429a, this.f434f, this.f432d, this.f433e, this.f431c) : new q(this.f429a, this.f430b, this.f434f, this.f432d, this.f433e, this.f431c);
        dVar.o(this.f430b);
        dVar.x(this.l);
        dVar.s(this.f434f);
        dVar.k(this.f437i);
        dVar.u(this.f436h);
        dVar.v(this.f435g);
        return dVar;
    }

    private void l(int i2, int i3, boolean z, boolean z2) {
        k kVarC = c();
        kVarC.y(z2);
        if (z) {
            if ((b.g.l.h.b(this.f435g, b0.D(this.f434f)) & 7) == 5) {
                i2 -= this.f434f.getWidth();
            }
            kVarC.w(i2);
            kVarC.z(i3);
            int i4 = (int) ((this.f429a.getResources().getDisplayMetrics().density * 48.0f) / 2.0f);
            kVarC.t(new Rect(i2 - i4, i3 - i4, i2 + i4, i3 + i4));
        }
        kVarC.g();
    }

    public void b() {
        if (d()) {
            this.j.dismiss();
        }
    }

    public k c() {
        if (this.j == null) {
            this.j = a();
        }
        return this.j;
    }

    public boolean d() {
        k kVar = this.j;
        return kVar != null && kVar.b();
    }

    protected void e() {
        this.j = null;
        PopupWindow.OnDismissListener onDismissListener = this.k;
        if (onDismissListener != null) {
            onDismissListener.onDismiss();
        }
    }

    public void f(View view) {
        this.f434f = view;
    }

    public void g(boolean z) {
        this.f436h = z;
        k kVar = this.j;
        if (kVar != null) {
            kVar.u(z);
        }
    }

    public void h(int i2) {
        this.f435g = i2;
    }

    public void i(PopupWindow.OnDismissListener onDismissListener) {
        this.k = onDismissListener;
    }

    public void j(m.a aVar) {
        this.f437i = aVar;
        k kVar = this.j;
        if (kVar != null) {
            kVar.k(aVar);
        }
    }

    public void k() {
        if (!m()) {
            throw new IllegalStateException("MenuPopupHelper cannot be used without an anchor");
        }
    }

    public boolean m() {
        if (d()) {
            return true;
        }
        if (this.f434f == null) {
            return false;
        }
        l(0, 0, false, false);
        return true;
    }

    public boolean n(int i2, int i3) {
        if (d()) {
            return true;
        }
        if (this.f434f == null) {
            return false;
        }
        l(i2, i3, true, true);
        return true;
    }

    public l(Context context, g gVar, View view, boolean z, int i2, int i3) {
        this.f435g = 8388611;
        this.l = new a();
        this.f429a = context;
        this.f430b = gVar;
        this.f434f = view;
        this.f431c = z;
        this.f432d = i2;
        this.f433e = i3;
    }
}
