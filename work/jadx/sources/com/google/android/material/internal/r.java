package com.google.android.material.internal;

import android.content.Context;
import android.graphics.PorterDuff;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewParent;
import b.g.l.b0;
import b.g.l.j0;
import b.g.l.v;

/* JADX INFO: compiled from: ViewUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class r {

    /* JADX INFO: compiled from: ViewUtils.java */
    static class a implements v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ c f6850a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ d f6851b;

        a(c cVar, d dVar) {
            this.f6850a = cVar;
            this.f6851b = dVar;
        }

        @Override // b.g.l.v
        public j0 a(View view, j0 j0Var) {
            return this.f6850a.a(view, j0Var, new d(this.f6851b));
        }
    }

    /* JADX INFO: compiled from: ViewUtils.java */
    static class b implements View.OnAttachStateChangeListener {
        b() {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(View view) {
            view.removeOnAttachStateChangeListener(this);
            b0.n0(view);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(View view) {
        }
    }

    /* JADX INFO: compiled from: ViewUtils.java */
    public interface c {
        j0 a(View view, j0 j0Var, d dVar);
    }

    public static void a(View view, c cVar) {
        b0.C0(view, new a(cVar, new d(b0.I(view), view.getPaddingTop(), b0.H(view), view.getPaddingBottom())));
        f(view);
    }

    public static float b(Context context, int i2) {
        return TypedValue.applyDimension(1, i2, context.getResources().getDisplayMetrics());
    }

    public static float c(View view) {
        float fX = 0.0f;
        for (ViewParent parent = view.getParent(); parent instanceof View; parent = parent.getParent()) {
            fX += b0.x((View) parent);
        }
        return fX;
    }

    public static boolean d(View view) {
        return b0.D(view) == 1;
    }

    public static PorterDuff.Mode e(int i2, PorterDuff.Mode mode) {
        if (i2 == 3) {
            return PorterDuff.Mode.SRC_OVER;
        }
        if (i2 == 5) {
            return PorterDuff.Mode.SRC_IN;
        }
        if (i2 == 9) {
            return PorterDuff.Mode.SRC_ATOP;
        }
        switch (i2) {
            case 14:
                return PorterDuff.Mode.MULTIPLY;
            case 15:
                return PorterDuff.Mode.SCREEN;
            case 16:
                return PorterDuff.Mode.ADD;
            default:
                return mode;
        }
    }

    public static void f(View view) {
        if (b0.T(view)) {
            b0.n0(view);
        } else {
            view.addOnAttachStateChangeListener(new b());
        }
    }

    /* JADX INFO: compiled from: ViewUtils.java */
    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f6852a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f6853b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f6854c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f6855d;

        public d(int i2, int i3, int i4, int i5) {
            this.f6852a = i2;
            this.f6853b = i3;
            this.f6854c = i4;
            this.f6855d = i5;
        }

        public d(d dVar) {
            this.f6852a = dVar.f6852a;
            this.f6853b = dVar.f6853b;
            this.f6854c = dVar.f6854c;
            this.f6855d = dVar.f6855d;
        }
    }
}
