package com.google.android.material.internal;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.util.StateSet;
import java.util.ArrayList;

/* JADX INFO: compiled from: StateListAnimator.java */
/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ArrayList<b> f6825a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private b f6826b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    ValueAnimator f6827c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Animator.AnimatorListener f6828d = new a();

    /* JADX INFO: compiled from: StateListAnimator.java */
    class a extends AnimatorListenerAdapter {
        a() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            l lVar = l.this;
            if (lVar.f6827c == animator) {
                lVar.f6827c = null;
            }
        }
    }

    /* JADX INFO: compiled from: StateListAnimator.java */
    static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final int[] f6830a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final ValueAnimator f6831b;

        b(int[] iArr, ValueAnimator valueAnimator) {
            this.f6830a = iArr;
            this.f6831b = valueAnimator;
        }
    }

    private void b() {
        ValueAnimator valueAnimator = this.f6827c;
        if (valueAnimator != null) {
            valueAnimator.cancel();
            this.f6827c = null;
        }
    }

    private void e(b bVar) {
        ValueAnimator valueAnimator = bVar.f6831b;
        this.f6827c = valueAnimator;
        valueAnimator.start();
    }

    public void a(int[] iArr, ValueAnimator valueAnimator) {
        b bVar = new b(iArr, valueAnimator);
        valueAnimator.addListener(this.f6828d);
        this.f6825a.add(bVar);
    }

    public void c() {
        ValueAnimator valueAnimator = this.f6827c;
        if (valueAnimator != null) {
            valueAnimator.end();
            this.f6827c = null;
        }
    }

    public void d(int[] iArr) {
        b bVar;
        int size = this.f6825a.size();
        int i2 = 0;
        while (true) {
            if (i2 >= size) {
                bVar = null;
                break;
            }
            bVar = this.f6825a.get(i2);
            if (StateSet.stateSetMatches(bVar.f6830a, iArr)) {
                break;
            } else {
                i2++;
            }
        }
        b bVar2 = this.f6826b;
        if (bVar == bVar2) {
            return;
        }
        if (bVar2 != null) {
            b();
        }
        this.f6826b = bVar;
        if (bVar != null) {
            e(bVar);
        }
    }
}
