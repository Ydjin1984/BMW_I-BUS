package androidx.appcompat.view.menu;

import android.content.DialogInterface;
import android.os.IBinder;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;

/* JADX INFO: compiled from: MenuDialogHelper.java */
/* JADX INFO: loaded from: classes.dex */
class h implements DialogInterface.OnKeyListener, DialogInterface.OnClickListener, DialogInterface.OnDismissListener, m.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private g f403b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private androidx.appcompat.app.d f404c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    e f405d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private m.a f406e;

    public h(g gVar) {
        this.f403b = gVar;
    }

    @Override // androidx.appcompat.view.menu.m.a
    public void a(g gVar, boolean z) {
        if (z || gVar == this.f403b) {
            c();
        }
        m.a aVar = this.f406e;
        if (aVar != null) {
            aVar.a(gVar, z);
        }
    }

    @Override // androidx.appcompat.view.menu.m.a
    public boolean b(g gVar) {
        m.a aVar = this.f406e;
        if (aVar != null) {
            return aVar.b(gVar);
        }
        return false;
    }

    public void c() {
        androidx.appcompat.app.d dVar = this.f404c;
        if (dVar != null) {
            dVar.dismiss();
        }
    }

    public void d(IBinder iBinder) {
        g gVar = this.f403b;
        androidx.appcompat.app.d.a aVar = new androidx.appcompat.app.d.a(gVar.w());
        e eVar = new e(aVar.b(), b.a.g.j);
        this.f405d = eVar;
        eVar.k(this);
        this.f403b.b(this.f405d);
        aVar.c(this.f405d.b(), this);
        View viewA = gVar.A();
        if (viewA != null) {
            aVar.e(viewA);
        } else {
            aVar.f(gVar.y()).q(gVar.z());
        }
        aVar.l(this);
        androidx.appcompat.app.d dVarA = aVar.a();
        this.f404c = dVarA;
        dVarA.setOnDismissListener(this);
        WindowManager.LayoutParams attributes = this.f404c.getWindow().getAttributes();
        attributes.type = 1003;
        if (iBinder != null) {
            attributes.token = iBinder;
        }
        attributes.flags |= 131072;
        this.f404c.show();
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i2) {
        this.f403b.N((i) this.f405d.b().getItem(i2), 0);
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        this.f405d.a(this.f403b, true);
    }

    @Override // android.content.DialogInterface.OnKeyListener
    public boolean onKey(DialogInterface dialogInterface, int i2, KeyEvent keyEvent) {
        Window window;
        View decorView;
        KeyEvent.DispatcherState keyDispatcherState;
        View decorView2;
        KeyEvent.DispatcherState keyDispatcherState2;
        if (i2 == 82 || i2 == 4) {
            if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                Window window2 = this.f404c.getWindow();
                if (window2 != null && (decorView2 = window2.getDecorView()) != null && (keyDispatcherState2 = decorView2.getKeyDispatcherState()) != null) {
                    keyDispatcherState2.startTracking(keyEvent, this);
                    return true;
                }
            } else if (keyEvent.getAction() == 1 && !keyEvent.isCanceled() && (window = this.f404c.getWindow()) != null && (decorView = window.getDecorView()) != null && (keyDispatcherState = decorView.getKeyDispatcherState()) != null && keyDispatcherState.isTracking(keyEvent)) {
                this.f403b.e(true);
                dialogInterface.dismiss();
                return true;
            }
        }
        return this.f403b.performShortcut(i2, keyEvent, 0);
    }
}
