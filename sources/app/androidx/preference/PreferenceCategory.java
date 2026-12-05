package androidx.preference;

import android.R;
import android.content.Context;
import android.os.Build;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class PreferenceCategory extends PreferenceGroup {
    public PreferenceCategory(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
    }

    @Override // androidx.preference.Preference
    public boolean H0() {
        return !super.I();
    }

    @Override // androidx.preference.Preference
    public boolean I() {
        return false;
    }

    @Override // androidx.preference.Preference
    public void T(l lVar) {
        TextView textView;
        super.T(lVar);
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 28) {
            lVar.f2104b.setAccessibilityHeading(true);
            return;
        }
        if (i2 < 21) {
            TypedValue typedValue = new TypedValue();
            if (k().getTheme().resolveAttribute(m.f2014b, typedValue, true) && (textView = (TextView) lVar.M(R.id.title)) != null) {
                if (textView.getCurrentTextColor() != androidx.core.content.a.c(k(), n.f2022a)) {
                    return;
                }
                textView.setTextColor(typedValue.data);
            }
        }
    }

    @Override // androidx.preference.Preference
    @Deprecated
    public void Y(b.g.l.k0.c cVar) {
        b.g.l.k0.c.C0056c c0056cR;
        super.Y(cVar);
        if (Build.VERSION.SDK_INT >= 28 || (c0056cR = cVar.r()) == null) {
            return;
        }
        cVar.e0(b.g.l.k0.c.C0056c.f(c0056cR.c(), c0056cR.d(), c0056cR.a(), c0056cR.b(), true, c0056cR.e()));
    }

    public PreferenceCategory(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public PreferenceCategory(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, androidx.core.content.d.k.a(context, m.f2018f, R.attr.preferenceCategoryStyle));
    }
}
