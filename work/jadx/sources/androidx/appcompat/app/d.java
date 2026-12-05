package androidx.appcompat.app;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.View;
import android.widget.ListAdapter;
import android.widget.ListView;

/* JADX INFO: compiled from: AlertDialog.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends i implements DialogInterface {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final AlertController f213d;

    /* JADX INFO: compiled from: AlertDialog.java */
    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final AlertController.f f214a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f215b;

        public a(Context context) {
            this(context, d.f(context, 0));
        }

        public d a() {
            d dVar = new d(this.f214a.f171a, this.f215b);
            this.f214a.a(dVar.f213d);
            dVar.setCancelable(this.f214a.r);
            if (this.f214a.r) {
                dVar.setCanceledOnTouchOutside(true);
            }
            dVar.setOnCancelListener(this.f214a.s);
            dVar.setOnDismissListener(this.f214a.t);
            DialogInterface.OnKeyListener onKeyListener = this.f214a.u;
            if (onKeyListener != null) {
                dVar.setOnKeyListener(onKeyListener);
            }
            return dVar;
        }

        public Context b() {
            return this.f214a.f171a;
        }

        public a c(ListAdapter listAdapter, DialogInterface.OnClickListener onClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.w = listAdapter;
            fVar.x = onClickListener;
            return this;
        }

        public a d(boolean z) {
            this.f214a.r = z;
            return this;
        }

        public a e(View view) {
            this.f214a.f177g = view;
            return this;
        }

        public a f(Drawable drawable) {
            this.f214a.f174d = drawable;
            return this;
        }

        public a g(CharSequence charSequence) {
            this.f214a.f178h = charSequence;
            return this;
        }

        public a h(CharSequence[] charSequenceArr, boolean[] zArr, DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.v = charSequenceArr;
            fVar.J = onMultiChoiceClickListener;
            fVar.F = zArr;
            fVar.G = true;
            return this;
        }

        public a i(int i2, DialogInterface.OnClickListener onClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.l = fVar.f171a.getText(i2);
            this.f214a.n = onClickListener;
            return this;
        }

        public a j(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.l = charSequence;
            fVar.n = onClickListener;
            return this;
        }

        public a k(DialogInterface.OnCancelListener onCancelListener) {
            this.f214a.s = onCancelListener;
            return this;
        }

        public a l(DialogInterface.OnKeyListener onKeyListener) {
            this.f214a.u = onKeyListener;
            return this;
        }

        public a m(int i2, DialogInterface.OnClickListener onClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.f179i = fVar.f171a.getText(i2);
            this.f214a.k = onClickListener;
            return this;
        }

        public a n(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.f179i = charSequence;
            fVar.k = onClickListener;
            return this;
        }

        public a o(ListAdapter listAdapter, int i2, DialogInterface.OnClickListener onClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.w = listAdapter;
            fVar.x = onClickListener;
            fVar.I = i2;
            fVar.H = true;
            return this;
        }

        public a p(CharSequence[] charSequenceArr, int i2, DialogInterface.OnClickListener onClickListener) {
            AlertController.f fVar = this.f214a;
            fVar.v = charSequenceArr;
            fVar.x = onClickListener;
            fVar.I = i2;
            fVar.H = true;
            return this;
        }

        public a q(CharSequence charSequence) {
            this.f214a.f176f = charSequence;
            return this;
        }

        public a r(View view) {
            AlertController.f fVar = this.f214a;
            fVar.z = view;
            fVar.y = 0;
            fVar.E = false;
            return this;
        }

        public a(Context context, int i2) {
            this.f214a = new AlertController.f(new ContextThemeWrapper(context, d.f(context, i2)));
            this.f215b = i2;
        }
    }

    protected d(Context context, int i2) {
        super(context, f(context, i2));
        this.f213d = new AlertController(getContext(), this, getWindow());
    }

    static int f(Context context, int i2) {
        if (((i2 >>> 24) & 255) >= 1) {
            return i2;
        }
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(b.a.a.o, typedValue, true);
        return typedValue.resourceId;
    }

    public ListView e() {
        return this.f213d.d();
    }

    @Override // androidx.appcompat.app.i, android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.f213d.e();
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i2, KeyEvent keyEvent) {
        if (this.f213d.g(i2, keyEvent)) {
            return true;
        }
        return super.onKeyDown(i2, keyEvent);
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i2, KeyEvent keyEvent) {
        if (this.f213d.h(i2, keyEvent)) {
            return true;
        }
        return super.onKeyUp(i2, keyEvent);
    }

    @Override // androidx.appcompat.app.i, android.app.Dialog
    public void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        this.f213d.q(charSequence);
    }
}
