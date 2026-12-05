package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class TwoStatePreference extends Preference {
    protected boolean R;
    private CharSequence S;
    private CharSequence T;
    private boolean U;
    private boolean V;

    public TwoStatePreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
    }

    @Override // androidx.preference.Preference
    public boolean H0() {
        boolean z;
        if (this.V) {
            z = this.R;
        } else {
            z = !this.R;
        }
        return z || super.H0();
    }

    public boolean M0() {
        return this.R;
    }

    public void N0(boolean z) {
        boolean z2 = this.R != z;
        if (z2 || !this.U) {
            this.R = z;
            this.U = true;
            h0(z);
            if (z2) {
                O(H0());
                N();
            }
        }
    }

    public void O0(boolean z) {
        this.V = z;
    }

    public void P0(CharSequence charSequence) {
        this.T = charSequence;
        if (M0()) {
            return;
        }
        N();
    }

    public void Q0(CharSequence charSequence) {
        this.S = charSequence;
        if (M0()) {
            N();
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0030  */
    /* JADX WARN: Code duplicated, block: B:19:0x003a  */
    /* JADX WARN: Code duplicated, block: B:23:0x0043  */
    /* JADX WARN: Code duplicated, block: B:26:0x004b  */
    /* JADX WARN: Code duplicated, block: B:28:? A[RETURN, SYNTHETIC] */
    protected void R0(View view) {
        int i2;
        CharSequence charSequenceC;
        if (view instanceof TextView) {
            TextView textView = (TextView) view;
            boolean z = true;
            if (!this.R || TextUtils.isEmpty(this.S)) {
                if (!this.R && !TextUtils.isEmpty(this.T)) {
                    textView.setText(this.T);
                }
                if (z) {
                    charSequenceC = C();
                    if (!TextUtils.isEmpty(charSequenceC)) {
                        textView.setText(charSequenceC);
                        z = false;
                    }
                }
                i2 = z ? 8 : 0;
                if (i2 != textView.getVisibility()) {
                    textView.setVisibility(i2);
                }
            }
            textView.setText(this.S);
            z = false;
            if (z) {
                charSequenceC = C();
                if (!TextUtils.isEmpty(charSequenceC)) {
                    textView.setText(charSequenceC);
                    z = false;
                }
            }
            if (z) {
            }
            if (i2 != textView.getVisibility()) {
                textView.setVisibility(i2);
            }
        }
    }

    protected void S0(l lVar) {
        R0(lVar.M(R.id.summary));
    }

    @Override // androidx.preference.Preference
    protected void U() {
        super.U();
        boolean z = !M0();
        if (d(Boolean.valueOf(z))) {
            N0(z);
        }
    }

    @Override // androidx.preference.Preference
    protected Object X(TypedArray typedArray, int i2) {
        return Boolean.valueOf(typedArray.getBoolean(i2, false));
    }

    @Override // androidx.preference.Preference
    protected void b0(Parcelable parcelable) {
        if (parcelable == null || !parcelable.getClass().equals(a.class)) {
            super.b0(parcelable);
            return;
        }
        a aVar = (a) parcelable;
        super.b0(aVar.getSuperState());
        N0(aVar.f1961b);
    }

    @Override // androidx.preference.Preference
    protected Parcelable c0() {
        Parcelable parcelableC0 = super.c0();
        if (K()) {
            return parcelableC0;
        }
        a aVar = new a(parcelableC0);
        aVar.f1961b = M0();
        return aVar;
    }

    @Override // androidx.preference.Preference
    protected void d0(Object obj) {
        if (obj == null) {
            obj = Boolean.FALSE;
        }
        N0(v(((Boolean) obj).booleanValue()));
    }

    static class a extends Preference.b {
        public static final Parcelable.Creator<a> CREATOR = new C0036a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f1961b;

        /* JADX INFO: renamed from: androidx.preference.TwoStatePreference$a$a, reason: collision with other inner class name */
        static class C0036a implements Parcelable.Creator<a> {
            C0036a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public a createFromParcel(Parcel parcel) {
                return new a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public a[] newArray(int i2) {
                return new a[i2];
            }
        }

        a(Parcel parcel) {
            super(parcel);
            this.f1961b = parcel.readInt() == 1;
        }

        @Override // android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeInt(this.f1961b ? 1 : 0);
        }

        a(Parcelable parcelable) {
            super(parcelable);
        }
    }

    public TwoStatePreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public TwoStatePreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }
}
