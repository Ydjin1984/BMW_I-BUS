package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.Checkable;
import android.widget.CompoundButton;
import android.widget.Switch;

/* JADX INFO: loaded from: classes.dex */
public class SwitchPreference extends TwoStatePreference {
    private final a W;
    private CharSequence X;
    private CharSequence Y;

    private class a implements CompoundButton.OnCheckedChangeListener {
        a() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (SwitchPreference.this.d(Boolean.valueOf(z))) {
                SwitchPreference.this.N0(z);
            } else {
                compoundButton.setChecked(!z);
            }
        }
    }

    public SwitchPreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        this.W = new a();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.E1, i2, i3);
        Q0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.M1, t.F1));
        P0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.L1, t.G1));
        U0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.O1, t.I1));
        T0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.N1, t.J1));
        O0(androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, t.K1, t.H1, false));
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void V0(View view) {
        boolean z = view instanceof Switch;
        if (z) {
            ((Switch) view).setOnCheckedChangeListener(null);
        }
        if (view instanceof Checkable) {
            ((Checkable) view).setChecked(this.R);
        }
        if (z) {
            Switch r4 = (Switch) view;
            r4.setTextOn(this.X);
            r4.setTextOff(this.Y);
            r4.setOnCheckedChangeListener(this.W);
        }
    }

    private void W0(View view) {
        if (((AccessibilityManager) k().getSystemService("accessibility")).isEnabled()) {
            V0(view.findViewById(R.id.switch_widget));
            R0(view.findViewById(R.id.summary));
        }
    }

    @Override // androidx.preference.Preference
    public void T(l lVar) {
        super.T(lVar);
        V0(lVar.M(R.id.switch_widget));
        S0(lVar);
    }

    public void T0(CharSequence charSequence) {
        this.Y = charSequence;
        N();
    }

    public void U0(CharSequence charSequence) {
        this.X = charSequence;
        N();
    }

    @Override // androidx.preference.Preference
    protected void g0(View view) {
        super.g0(view);
        W0(view);
    }

    public SwitchPreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public SwitchPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, androidx.core.content.d.k.a(context, m.m, R.attr.switchPreferenceStyle));
    }
}
