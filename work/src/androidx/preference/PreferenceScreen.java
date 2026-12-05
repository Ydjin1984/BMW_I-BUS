package androidx.preference;

import android.R;
import android.content.Context;
import android.util.AttributeSet;

/* JADX INFO: loaded from: classes.dex */
public final class PreferenceScreen extends PreferenceGroup {
    private boolean a0;

    public PreferenceScreen(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, androidx.core.content.d.k.a(context, m.f2020h, R.attr.preferenceScreenStyle));
        this.a0 = true;
    }

    @Override // androidx.preference.PreferenceGroup
    protected boolean T0() {
        return false;
    }

    @Override // androidx.preference.Preference
    protected void U() {
        j.b bVarG;
        if (q() != null || n() != null || S0() == 0 || (bVarG = A().g()) == null) {
            return;
        }
        bVarG.f(this);
    }

    public boolean b1() {
        return this.a0;
    }
}
