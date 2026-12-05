package androidx.preference;

import android.content.Context;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: ExpandButton.java */
/* JADX INFO: loaded from: classes.dex */
final class b extends Preference {
    private long R;

    b(Context context, List<Preference> list, long j) {
        super(context);
        M0();
        N0(list);
        this.R = j + 1000000;
    }

    private void M0() {
        w0(q.f2030a);
        s0(o.f2023a);
        E0(r.f2035b);
        A0(999);
    }

    private void N0(List<Preference> list) {
        ArrayList arrayList = new ArrayList();
        CharSequence string = null;
        for (Preference preference : list) {
            CharSequence charSequenceE = preference.E();
            boolean z = preference instanceof PreferenceGroup;
            if (z && !TextUtils.isEmpty(charSequenceE)) {
                arrayList.add((PreferenceGroup) preference);
            }
            if (arrayList.contains(preference.u())) {
                if (z) {
                    arrayList.add((PreferenceGroup) preference);
                }
            } else if (!TextUtils.isEmpty(charSequenceE)) {
                string = string == null ? charSequenceE : k().getString(r.f2038e, string, charSequenceE);
            }
        }
        C0(string);
    }

    @Override // androidx.preference.Preference
    public void T(l lVar) {
        super.T(lVar);
        lVar.P(false);
    }

    @Override // androidx.preference.Preference
    long p() {
        return this.R;
    }
}
