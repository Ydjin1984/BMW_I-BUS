package androidx.preference;

import android.content.DialogInterface;
import android.os.Bundle;

/* JADX INFO: compiled from: ListPreferenceDialogFragmentCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends f {
    int A0;
    private CharSequence[] B0;
    private CharSequence[] C0;

    /* JADX INFO: compiled from: ListPreferenceDialogFragmentCompat.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            c cVar = c.this;
            cVar.A0 = i2;
            cVar.onClick(dialogInterface, -1);
            dialogInterface.dismiss();
        }
    }

    private ListPreference o2() {
        return (ListPreference) h2();
    }

    public static c p2(String str) {
        c cVar = new c();
        Bundle bundle = new Bundle(1);
        bundle.putString("key", str);
        cVar.D1(bundle);
        return cVar;
    }

    @Override // androidx.preference.f, androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void R0(Bundle bundle) {
        super.R0(bundle);
        bundle.putInt("ListPreferenceDialogFragment.index", this.A0);
        bundle.putCharSequenceArray("ListPreferenceDialogFragment.entries", this.B0);
        bundle.putCharSequenceArray("ListPreferenceDialogFragment.entryValues", this.C0);
    }

    @Override // androidx.preference.f
    public void l2(boolean z) {
        int i2;
        if (!z || (i2 = this.A0) < 0) {
            return;
        }
        String string = this.C0[i2].toString();
        ListPreference listPreferenceO2 = o2();
        if (listPreferenceO2.d(string)) {
            listPreferenceO2.d1(string);
        }
    }

    @Override // androidx.preference.f
    protected void m2(androidx.appcompat.app.d.a aVar) {
        super.m2(aVar);
        aVar.p(this.B0, this.A0, new a());
        aVar.n(null, null);
    }

    @Override // androidx.preference.f, androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void v0(Bundle bundle) {
        super.v0(bundle);
        if (bundle != null) {
            this.A0 = bundle.getInt("ListPreferenceDialogFragment.index", 0);
            this.B0 = bundle.getCharSequenceArray("ListPreferenceDialogFragment.entries");
            this.C0 = bundle.getCharSequenceArray("ListPreferenceDialogFragment.entryValues");
            return;
        }
        ListPreference listPreferenceO2 = o2();
        if (listPreferenceO2.U0() == null || listPreferenceO2.W0() == null) {
            throw new IllegalStateException("ListPreference requires an entries array and an entryValues array.");
        }
        this.A0 = listPreferenceO2.T0(listPreferenceO2.X0());
        this.B0 = listPreferenceO2.U0();
        this.C0 = listPreferenceO2.W0();
    }
}
