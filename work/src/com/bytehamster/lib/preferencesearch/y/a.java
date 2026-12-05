package com.bytehamster.lib.preferencesearch.y;

import android.R;
import android.animation.Animator;
import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.annotation.TargetApi;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.view.View;
import android.view.ViewAnimationUtils;

/* JADX INFO: compiled from: AnimationUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: com.bytehamster.lib.preferencesearch.y.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AnimationUtils.java */
    static class ViewOnLayoutChangeListenerC0090a implements View.OnLayoutChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ View f4323a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ com.bytehamster.lib.preferencesearch.y.b f4324b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Context f4325c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ int f4326d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ int f4327e;

        ViewOnLayoutChangeListenerC0090a(View view, com.bytehamster.lib.preferencesearch.y.b bVar, Context context, int i2, int i3) {
            this.f4323a = view;
            this.f4324b = bVar;
            this.f4325c = context;
            this.f4326d = i2;
            this.f4327e = i3;
        }

        @Override // android.view.View.OnLayoutChangeListener
        @TargetApi(21)
        public void onLayoutChange(View view, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9) {
            view.removeOnLayoutChangeListener(this);
            this.f4323a.setVisibility(0);
            int iJ = this.f4324b.j();
            int iK = this.f4324b.k();
            int iN = this.f4324b.n();
            int iM = this.f4324b.m();
            int integer = this.f4325c.getResources().getInteger(R.integer.config_longAnimTime);
            Animator duration = ViewAnimationUtils.createCircularReveal(view, iJ, iK, 0.0f, (float) Math.sqrt((iN * iN) + (iM * iM))).setDuration(integer);
            duration.setInterpolator(new b.m.a.a.b());
            duration.start();
            a.d(this.f4323a, this.f4326d, this.f4327e, integer);
        }
    }

    /* JADX INFO: compiled from: AnimationUtils.java */
    static class b implements ValueAnimator.AnimatorUpdateListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ View f4328a;

        b(View view) {
            this.f4328a = view;
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            this.f4328a.setBackgroundColor(((Integer) valueAnimator.getAnimatedValue()).intValue());
        }
    }

    private static int b(View view) {
        Drawable background = view.getBackground();
        if (background instanceof ColorDrawable) {
            return ((ColorDrawable) background).getColor();
        }
        return 0;
    }

    public static void c(Context context, View view, com.bytehamster.lib.preferencesearch.y.b bVar) {
        int iL = bVar.l();
        int iB = b(view);
        if (Build.VERSION.SDK_INT >= 21) {
            view.addOnLayoutChangeListener(new ViewOnLayoutChangeListenerC0090a(view, bVar, context, iL, iB));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void d(View view, int i2, int i3, int i4) {
        ValueAnimator valueAnimator = new ValueAnimator();
        valueAnimator.setIntValues(i2, i3);
        valueAnimator.setEvaluator(new ArgbEvaluator());
        valueAnimator.addUpdateListener(new b(view));
        valueAnimator.setDuration(i4);
        valueAnimator.start();
    }
}
