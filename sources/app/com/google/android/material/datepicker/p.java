package com.google.android.material.datepicker;

import androidx.fragment.app.Fragment;
import java.util.LinkedHashSet;

/* JADX INFO: compiled from: PickerFragment.java */
/* JADX INFO: loaded from: classes.dex */
abstract class p<S> extends Fragment {
    protected final LinkedHashSet<o<S>> c0 = new LinkedHashSet<>();

    p() {
    }

    boolean T1(o<S> oVar) {
        return this.c0.add(oVar);
    }

    void U1() {
        this.c0.clear();
    }
}
