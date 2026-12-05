package androidx.appcompat.app;

import android.app.Dialog;
import android.content.Context;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: AppCompatDialog.java */
/* JADX INFO: loaded from: classes.dex */
public class i extends Dialog implements f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private g f258b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final b.g.l.i.a f259c;

    /* JADX INFO: compiled from: AppCompatDialog.java */
    class a implements b.g.l.i.a {
        a() {
        }

        @Override // b.g.l.i.a
        public boolean h(KeyEvent keyEvent) {
            return i.this.c(keyEvent);
        }
    }

    public i(Context context, int i2) {
        super(context, b(context, i2));
        this.f259c = new a();
        g gVarA = a();
        gVarA.F(b(context, i2));
        gVarA.r(null);
    }

    private static int b(Context context, int i2) {
        if (i2 != 0) {
            return i2;
        }
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(b.a.a.A, typedValue, true);
        return typedValue.resourceId;
    }

    public g a() {
        if (this.f258b == null) {
            this.f258b = g.h(this, this);
        }
        return this.f258b;
    }

    @Override // android.app.Dialog
    public void addContentView(View view, ViewGroup.LayoutParams layoutParams) {
        a().d(view, layoutParams);
    }

    boolean c(KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent);
    }

    public boolean d(int i2) {
        return a().A(i2);
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public void dismiss() {
        super.dismiss();
        a().s();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return b.g.l.i.e(this.f259c, getWindow().getDecorView(), this, keyEvent);
    }

    @Override // android.app.Dialog
    public <T extends View> T findViewById(int i2) {
        return (T) a().i(i2);
    }

    @Override // android.app.Dialog
    public void invalidateOptionsMenu() {
        a().p();
    }

    @Override // androidx.appcompat.app.f
    public void k(b.a.o.b bVar) {
    }

    @Override // androidx.appcompat.app.f
    public void o(b.a.o.b bVar) {
    }

    @Override // android.app.Dialog
    protected void onCreate(Bundle bundle) {
        a().o();
        super.onCreate(bundle);
        a().r(bundle);
    }

    @Override // android.app.Dialog
    protected void onStop() {
        super.onStop();
        a().x();
    }

    @Override // androidx.appcompat.app.f
    public b.a.o.b r(b.a.o.b.a aVar) {
        return null;
    }

    @Override // android.app.Dialog
    public void setContentView(int i2) {
        a().B(i2);
    }

    @Override // android.app.Dialog
    public void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        a().G(charSequence);
    }

    @Override // android.app.Dialog
    public void setContentView(View view) {
        a().C(view);
    }

    @Override // android.app.Dialog
    public void setContentView(View view, ViewGroup.LayoutParams layoutParams) {
        a().D(view, layoutParams);
    }

    @Override // android.app.Dialog
    public void setTitle(int i2) {
        super.setTitle(i2);
        a().G(getContext().getString(i2));
    }
}
