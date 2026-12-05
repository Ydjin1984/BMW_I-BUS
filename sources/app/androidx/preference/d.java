package androidx.preference;

import android.content.DialogInterface;
import android.os.Bundle;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: compiled from: MultiSelectListPreferenceDialogFragmentCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends f {
    Set<String> A0 = new HashSet();
    boolean B0;
    CharSequence[] C0;
    CharSequence[] D0;

    /* JADX INFO: compiled from: MultiSelectListPreferenceDialogFragmentCompat.java */
    class a implements DialogInterface.OnMultiChoiceClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnMultiChoiceClickListener
        public void onClick(DialogInterface dialogInterface, int i2, boolean z) {
            if (z) {
                d dVar = d.this;
                dVar.B0 = dVar.A0.add(dVar.D0[i2].toString()) | dVar.B0;
            } else {
                d dVar2 = d.this;
                dVar2.B0 = dVar2.A0.remove(dVar2.D0[i2].toString()) | dVar2.B0;
            }
        }
    }

    private MultiSelectListPreference o2() {
        return (MultiSelectListPreference) h2();
    }

    public static d p2(String str) {
        d dVar = new d();
        Bundle bundle = new Bundle(1);
        bundle.putString("key", str);
        dVar.D1(bundle);
        return dVar;
    }

    @Override // androidx.preference.f, androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void R0(Bundle bundle) {
        super.R0(bundle);
        bundle.putStringArrayList("MultiSelectListPreferenceDialogFragmentCompat.values", new ArrayList<>(this.A0));
        bundle.putBoolean("MultiSelectListPreferenceDialogFragmentCompat.changed", this.B0);
        bundle.putCharSequenceArray("MultiSelectListPreferenceDialogFragmentCompat.entries", this.C0);
        bundle.putCharSequenceArray("MultiSelectListPreferenceDialogFragmentCompat.entryValues", this.D0);
    }

    @Override // androidx.preference.f
    public void l2(boolean z) {
        if (z && this.B0) {
            MultiSelectListPreference multiSelectListPreferenceO2 = o2();
            if (multiSelectListPreferenceO2.d(this.A0)) {
                multiSelectListPreferenceO2.Z0(this.A0);
            }
        }
        this.B0 = false;
    }

    @Override // androidx.preference.f
    protected void m2(androidx.appcompat.app.d.a aVar) {
        super.m2(aVar);
        int length = this.D0.length;
        boolean[] zArr = new boolean[length];
        for (int i2 = 0; i2 < length; i2++) {
            zArr[i2] = this.A0.contains(this.D0[i2].toString());
        }
        aVar.h(this.C0, zArr, new a());
    }

    @Override // androidx.preference.f, androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void v0(Bundle bundle) {
        super.v0(bundle);
        if (bundle != null) {
            this.A0.clear();
            this.A0.addAll(bundle.getStringArrayList("MultiSelectListPreferenceDialogFragmentCompat.values"));
            this.B0 = bundle.getBoolean("MultiSelectListPreferenceDialogFragmentCompat.changed", false);
            this.C0 = bundle.getCharSequenceArray("MultiSelectListPreferenceDialogFragmentCompat.entries");
            this.D0 = bundle.getCharSequenceArray("MultiSelectListPreferenceDialogFragmentCompat.entryValues");
            return;
        }
        MultiSelectListPreference multiSelectListPreferenceO2 = o2();
        if (multiSelectListPreferenceO2.U0() == null || multiSelectListPreferenceO2.V0() == null) {
            throw new IllegalStateException("MultiSelectListPreference requires an entries array and an entryValues array.");
        }
        this.A0.clear();
        this.A0.addAll(multiSelectListPreferenceO2.W0());
        this.B0 = false;
        this.C0 = multiSelectListPreferenceO2.U0();
        this.D0 = multiSelectListPreferenceO2.V0();
    }
}
