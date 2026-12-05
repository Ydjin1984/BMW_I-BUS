package androidx.preference;

import android.R;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;

/* JADX INFO: loaded from: classes.dex */
public class DropDownPreference extends ListPreference {
    private final Context c0;
    private final ArrayAdapter d0;
    private Spinner e0;
    private final AdapterView.OnItemSelectedListener f0;

    class a implements AdapterView.OnItemSelectedListener {
        a() {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            if (i2 >= 0) {
                String string = DropDownPreference.this.W0()[i2].toString();
                if (string.equals(DropDownPreference.this.X0()) || !DropDownPreference.this.d(string)) {
                    return;
                }
                DropDownPreference.this.d1(string);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    public DropDownPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, m.f2016d);
    }

    private int f1(String str) {
        CharSequence[] charSequenceArrW0 = W0();
        if (str == null || charSequenceArrW0 == null) {
            return -1;
        }
        for (int length = charSequenceArrW0.length - 1; length >= 0; length--) {
            if (charSequenceArrW0[length].equals(str)) {
                return length;
            }
        }
        return -1;
    }

    private void g1() {
        this.d0.clear();
        if (U0() != null) {
            for (CharSequence charSequence : U0()) {
                this.d0.add(charSequence.toString());
            }
        }
    }

    @Override // androidx.preference.Preference
    protected void N() {
        super.N();
        ArrayAdapter arrayAdapter = this.d0;
        if (arrayAdapter != null) {
            arrayAdapter.notifyDataSetChanged();
        }
    }

    @Override // androidx.preference.Preference
    public void T(l lVar) {
        Spinner spinner = (Spinner) lVar.f2104b.findViewById(p.f2028e);
        this.e0 = spinner;
        spinner.setAdapter((SpinnerAdapter) this.d0);
        this.e0.setOnItemSelectedListener(this.f0);
        this.e0.setSelection(f1(X0()));
        super.T(lVar);
    }

    @Override // androidx.preference.DialogPreference, androidx.preference.Preference
    protected void U() {
        this.e0.performClick();
    }

    @Override // androidx.preference.ListPreference
    public void a1(CharSequence[] charSequenceArr) {
        super.a1(charSequenceArr);
        g1();
    }

    protected ArrayAdapter e1() {
        return new ArrayAdapter(this.c0, R.layout.simple_spinner_dropdown_item);
    }

    public DropDownPreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public DropDownPreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        this.f0 = new a();
        this.c0 = context;
        this.d0 = e1();
        g1();
    }
}
