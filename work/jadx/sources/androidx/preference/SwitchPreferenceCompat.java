package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.Checkable;
import android.widget.CompoundButton;
import androidx.appcompat.widget.SwitchCompat;

/* JADX INFO: loaded from: classes.dex */
public class SwitchPreferenceCompat extends TwoStatePreference {
    private final a W;
    private CharSequence X;
    private CharSequence Y;

    private class a implements CompoundButton.OnCheckedChangeListener {
        a() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (SwitchPreferenceCompat.this.d(Boolean.valueOf(z))) {
                SwitchPreferenceCompat.this.N0(z);
            } else {
                compoundButton.setChecked(!z);
            }
        }
    }

    public SwitchPreferenceCompat(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        this.W = new a();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.P1, i2, i3);
        Q0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.X1, t.Q1));
        P0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.W1, t.R1));
        U0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.Z1, t.T1));
        T0(androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.Y1, t.U1));
        O0(androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, t.V1, t.S1, false));
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void V0(View view) {
        boolean z = view instanceof SwitchCompat;
        if (z) {
            ((SwitchCompat) view).setOnCheckedChangeListener(null);
        }
        if (view instanceof Checkable) {
            ((Checkable) view).setChecked(this.R);
        }
        if (z) {
            SwitchCompat switchCompat = (SwitchCompat) view;
            switchCompat.setTextOn(this.X);
            switchCompat.setTextOff(this.Y);
            switchCompat.setOnCheckedChangeListener(this.W);
        }
    }

    private void W0(View view) {
        if (((AccessibilityManager) k().getSystemService("accessibility")).isEnabled()) {
            V0(view.findViewById(p.f2029f));
            R0(view.findViewById(R.id.summary));
        }
    }

    @Override // androidx.preference.Preference
    public void T(l lVar) {
        super.T(lVar);
        V0(lVar.M(p.f2029f));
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

    public SwitchPreferenceCompat(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public SwitchPreferenceCompat(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, m.l);
    }
}
