package com.bytehamster.lib.preferencesearch;

import android.R;
import android.annotation.TargetApi;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Handler;
import android.util.Log;
import android.util.TypedValue;
import androidx.preference.Preference;
import androidx.preference.PreferenceGroup;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: compiled from: SearchPreferenceResult.java */
/* JADX INFO: loaded from: classes.dex */
public class w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f4320a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f4321b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f4322c;

    w(String str, int i2, String str2) {
        this.f4320a = str;
        this.f4321b = i2;
        this.f4322c = str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void m(final androidx.preference.g gVar) {
        final int iD;
        final Preference preferenceH = gVar.h(d());
        if (preferenceH == null) {
            Log.e("doHighlight", "Preference not found on given screen");
            return;
        }
        final RecyclerView recyclerViewW1 = gVar.W1();
        Object adapter = recyclerViewW1.getAdapter();
        if (!(adapter instanceof PreferenceGroup.c) || (iD = ((PreferenceGroup.c) adapter).d(preferenceH)) == -1) {
            h(gVar, preferenceH);
        } else {
            recyclerViewW1.j1(iD);
            recyclerViewW1.postDelayed(new Runnable() { // from class: com.bytehamster.lib.preferencesearch.i
                @Override // java.lang.Runnable
                public final void run() {
                    this.f4259b.j(recyclerViewW1, iD, gVar, preferenceH);
                }
            }, 200L);
        }
    }

    private void h(androidx.preference.g gVar, final Preference preference) {
        TypedValue typedValue = new TypedValue();
        gVar.o().getTheme().resolveAttribute(R.attr.textColorPrimary, typedValue, true);
        TypedArray typedArrayObtainStyledAttributes = gVar.o().obtainStyledAttributes(typedValue.data, new int[]{R.attr.textColorPrimary});
        int color = typedArrayObtainStyledAttributes.getColor(0, -12627531);
        typedArrayObtainStyledAttributes.recycle();
        final Drawable drawableO = preference.o();
        final boolean zJ = preference.J();
        Drawable drawableB = b.a.k.a.a.b(gVar.v(), p.f4283a);
        drawableB.setColorFilter(color, PorterDuff.Mode.SRC_IN);
        preference.t0(drawableB);
        gVar.g2(preference);
        new Handler().postDelayed(new Runnable() { // from class: com.bytehamster.lib.preferencesearch.g
            @Override // java.lang.Runnable
            public final void run() {
                w.n(preference, drawableO, zJ);
            }
        }, 1000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public /* synthetic */ void j(RecyclerView recyclerView, int i2, androidx.preference.g gVar, Preference preference) {
        RecyclerView.d0 d0VarX = recyclerView.X(i2);
        if (d0VarX != null) {
            Drawable background = d0VarX.f2104b.getBackground();
            if (Build.VERSION.SDK_INT >= 21 && (background instanceof RippleDrawable)) {
                c((RippleDrawable) background);
                return;
            }
        }
        h(gVar, preference);
    }

    static /* synthetic */ void n(Preference preference, Drawable drawable, boolean z) {
        preference.t0(drawable);
        preference.u0(z);
    }

    public void a(androidx.appcompat.app.e eVar) {
        androidx.fragment.app.n nVarZ = eVar.z();
        nVarZ.l().p(nVarZ.h0("SearchPreferenceFragment")).i();
    }

    @TargetApi(21)
    protected void c(final RippleDrawable rippleDrawable) {
        Handler handler = new Handler();
        rippleDrawable.setState(new int[]{R.attr.state_pressed, R.attr.state_enabled});
        handler.postDelayed(new Runnable() { // from class: com.bytehamster.lib.preferencesearch.f
            @Override // java.lang.Runnable
            public final void run() {
                rippleDrawable.setState(new int[0]);
            }
        }, 1000L);
    }

    public String d() {
        return this.f4320a;
    }

    public int e() {
        return this.f4321b;
    }

    public String f() {
        return this.f4322c;
    }

    public void g(final androidx.preference.g gVar) {
        new Handler().post(new Runnable() { // from class: com.bytehamster.lib.preferencesearch.h
            @Override // java.lang.Runnable
            public final void run() {
                this.f4257b.m(gVar);
            }
        });
    }
}
