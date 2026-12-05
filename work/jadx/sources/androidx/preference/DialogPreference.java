package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;

/* JADX INFO: loaded from: classes.dex */
public abstract class DialogPreference extends Preference {
    private CharSequence R;
    private CharSequence S;
    private Drawable T;
    private CharSequence U;
    private CharSequence V;
    private int W;

    public interface a {
        <T extends Preference> T h(CharSequence charSequence);
    }

    public DialogPreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.D, i2, i3);
        String strO = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.N, t.E);
        this.R = strO;
        if (strO == null) {
            this.R = E();
        }
        this.S = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.M, t.F);
        this.T = androidx.core.content.d.k.c(typedArrayObtainStyledAttributes, t.K, t.G);
        this.U = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.P, t.H);
        this.V = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.O, t.I);
        this.W = androidx.core.content.d.k.n(typedArrayObtainStyledAttributes, t.L, t.J, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    public Drawable M0() {
        return this.T;
    }

    public int N0() {
        return this.W;
    }

    public CharSequence O0() {
        return this.S;
    }

    public CharSequence P0() {
        return this.R;
    }

    public CharSequence Q0() {
        return this.V;
    }

    public CharSequence R0() {
        return this.U;
    }

    public void S0(CharSequence charSequence) {
        this.S = charSequence;
    }

    @Override // androidx.preference.Preference
    protected void U() {
        A().u(this);
    }

    public DialogPreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public DialogPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, androidx.core.content.d.k.a(context, m.f2015c, R.attr.dialogPreferenceStyle));
    }
}
