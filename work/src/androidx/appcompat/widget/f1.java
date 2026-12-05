package androidx.appcompat.widget;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Resources;
import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.TextView;

/* JADX INFO: compiled from: TooltipPopup.java */
/* JADX INFO: loaded from: classes.dex */
class f1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f667a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final View f668b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final TextView f669c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final WindowManager.LayoutParams f670d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Rect f671e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final int[] f672f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int[] f673g;

    f1(Context context) {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        this.f670d = layoutParams;
        this.f671e = new Rect();
        this.f672f = new int[2];
        this.f673g = new int[2];
        this.f667a = context;
        View viewInflate = LayoutInflater.from(context).inflate(b.a.g.s, (ViewGroup) null);
        this.f668b = viewInflate;
        this.f669c = (TextView) viewInflate.findViewById(b.a.f.s);
        layoutParams.setTitle(f1.class.getSimpleName());
        layoutParams.packageName = context.getPackageName();
        layoutParams.type = 1002;
        layoutParams.width = -2;
        layoutParams.height = -2;
        layoutParams.format = -3;
        layoutParams.windowAnimations = b.a.i.f2494a;
        layoutParams.flags = 24;
    }

    private void a(View view, int i2, int i3, boolean z, WindowManager.LayoutParams layoutParams) {
        int height;
        int i4;
        layoutParams.token = view.getApplicationWindowToken();
        int dimensionPixelOffset = this.f667a.getResources().getDimensionPixelOffset(b.a.d.m);
        if (view.getWidth() < dimensionPixelOffset) {
            i2 = view.getWidth() / 2;
        }
        if (view.getHeight() >= dimensionPixelOffset) {
            int dimensionPixelOffset2 = this.f667a.getResources().getDimensionPixelOffset(b.a.d.l);
            height = i3 + dimensionPixelOffset2;
            i4 = i3 - dimensionPixelOffset2;
        } else {
            height = view.getHeight();
            i4 = 0;
        }
        layoutParams.gravity = 49;
        int dimensionPixelOffset3 = this.f667a.getResources().getDimensionPixelOffset(z ? b.a.d.o : b.a.d.n);
        View viewB = b(view);
        if (viewB == null) {
            Log.e("TooltipPopup", "Cannot find app view");
            return;
        }
        viewB.getWindowVisibleDisplayFrame(this.f671e);
        Rect rect = this.f671e;
        if (rect.left < 0 && rect.top < 0) {
            Resources resources = this.f667a.getResources();
            int identifier = resources.getIdentifier("status_bar_height", "dimen", "android");
            int dimensionPixelSize = identifier != 0 ? resources.getDimensionPixelSize(identifier) : 0;
            DisplayMetrics displayMetrics = resources.getDisplayMetrics();
            this.f671e.set(0, dimensionPixelSize, displayMetrics.widthPixels, displayMetrics.heightPixels);
        }
        viewB.getLocationOnScreen(this.f673g);
        view.getLocationOnScreen(this.f672f);
        int[] iArr = this.f672f;
        int i5 = iArr[0];
        int[] iArr2 = this.f673g;
        iArr[0] = i5 - iArr2[0];
        iArr[1] = iArr[1] - iArr2[1];
        layoutParams.x = (iArr[0] + i2) - (viewB.getWidth() / 2);
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
        this.f668b.measure(iMakeMeasureSpec, iMakeMeasureSpec);
        int measuredHeight = this.f668b.getMeasuredHeight();
        int[] iArr3 = this.f672f;
        int i6 = ((iArr3[1] + i4) - dimensionPixelOffset3) - measuredHeight;
        int i7 = iArr3[1] + height + dimensionPixelOffset3;
        if (z) {
            if (i6 >= 0) {
                layoutParams.y = i6;
                return;
            } else {
                layoutParams.y = i7;
                return;
            }
        }
        if (measuredHeight + i7 <= this.f671e.height()) {
            layoutParams.y = i7;
        } else {
            layoutParams.y = i6;
        }
    }

    private static View b(View view) {
        View rootView = view.getRootView();
        ViewGroup.LayoutParams layoutParams = rootView.getLayoutParams();
        if ((layoutParams instanceof WindowManager.LayoutParams) && ((WindowManager.LayoutParams) layoutParams).type == 2) {
            return rootView;
        }
        for (Context context = view.getContext(); context instanceof ContextWrapper; context = ((ContextWrapper) context).getBaseContext()) {
            if (context instanceof Activity) {
                return ((Activity) context).getWindow().getDecorView();
            }
        }
        return rootView;
    }

    void c() {
        if (d()) {
            ((WindowManager) this.f667a.getSystemService("window")).removeView(this.f668b);
        }
    }

    boolean d() {
        return this.f668b.getParent() != null;
    }

    void e(View view, int i2, int i3, boolean z, CharSequence charSequence) {
        if (d()) {
            c();
        }
        this.f669c.setText(charSequence);
        a(view, i2, i3, z, this.f670d);
        ((WindowManager) this.f667a.getSystemService("window")).addView(this.f668b, this.f670d);
    }
}
