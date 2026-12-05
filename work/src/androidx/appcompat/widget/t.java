package androidx.appcompat.widget;

import android.content.Context;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import android.widget.PopupWindow;

/* JADX INFO: compiled from: AppCompatPopupWindow.java */
/* JADX INFO: loaded from: classes.dex */
class t extends PopupWindow {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final boolean f799a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f800b;

    static {
        f799a = Build.VERSION.SDK_INT < 21;
    }

    public t(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        a(context, attributeSet, i2, i3);
    }

    private void a(Context context, AttributeSet attributeSet, int i2, int i3) {
        b1 b1VarV = b1.v(context, attributeSet, b.a.j.g2, i2, i3);
        int i4 = b.a.j.i2;
        if (b1VarV.s(i4)) {
            b(b1VarV.a(i4, false));
        }
        setBackgroundDrawable(b1VarV.g(b.a.j.h2));
        b1VarV.w();
    }

    private void b(boolean z) {
        if (f799a) {
            this.f800b = z;
        } else {
            androidx.core.widget.i.a(this, z);
        }
    }

    @Override // android.widget.PopupWindow
    public void showAsDropDown(View view, int i2, int i3) {
        if (f799a && this.f800b) {
            i3 -= view.getHeight();
        }
        super.showAsDropDown(view, i2, i3);
    }

    @Override // android.widget.PopupWindow
    public void update(View view, int i2, int i3, int i4, int i5) {
        if (f799a && this.f800b) {
            i3 -= view.getHeight();
        }
        super.update(view, i2, i3, i4, i5);
    }

    @Override // android.widget.PopupWindow
    public void showAsDropDown(View view, int i2, int i3, int i4) {
        if (f799a && this.f800b) {
            i3 -= view.getHeight();
        }
        super.showAsDropDown(view, i2, i3, i4);
    }
}
