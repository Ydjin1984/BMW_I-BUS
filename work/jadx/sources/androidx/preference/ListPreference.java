package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class ListPreference extends DialogPreference {
    private CharSequence[] X;
    private CharSequence[] Y;
    private String Z;
    private String a0;
    private boolean b0;

    public static final class b implements Preference.g<ListPreference> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static b f1940a;

        private b() {
        }

        public static b b() {
            if (f1940a == null) {
                f1940a = new b();
            }
            return f1940a;
        }

        @Override // androidx.preference.Preference.g
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public CharSequence a(ListPreference listPreference) {
            return TextUtils.isEmpty(listPreference.V0()) ? listPreference.k().getString(r.f2036c) : listPreference.V0();
        }
    }

    public ListPreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.c0, i2, i3);
        this.X = androidx.core.content.d.k.q(typedArrayObtainStyledAttributes, t.f0, t.d0);
        this.Y = androidx.core.content.d.k.q(typedArrayObtainStyledAttributes, t.g0, t.e0);
        int i4 = t.h0;
        if (androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i4, i4, false)) {
            D0(b.b());
        }
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, t.s0, i2, i3);
        this.a0 = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes2, t.a1, t.A0);
        typedArrayObtainStyledAttributes2.recycle();
    }

    private int Y0() {
        return T0(this.Z);
    }

    @Override // androidx.preference.Preference
    public CharSequence C() {
        if (D() != null) {
            return D().a(this);
        }
        CharSequence charSequenceV0 = V0();
        CharSequence charSequenceC = super.C();
        String str = this.a0;
        if (str == null) {
            return charSequenceC;
        }
        Object[] objArr = new Object[1];
        if (charSequenceV0 == null) {
            charSequenceV0 = "";
        }
        objArr[0] = charSequenceV0;
        String str2 = String.format(str, objArr);
        if (TextUtils.equals(str2, charSequenceC)) {
            return charSequenceC;
        }
        Log.w("ListPreference", "Setting a summary with a String formatting marker is no longer supported. You should use a SummaryProvider instead.");
        return str2;
    }

    @Override // androidx.preference.Preference
    public void C0(CharSequence charSequence) {
        super.C0(charSequence);
        if (charSequence == null && this.a0 != null) {
            this.a0 = null;
        } else {
            if (charSequence == null || charSequence.equals(this.a0)) {
                return;
            }
            this.a0 = charSequence.toString();
        }
    }

    public int T0(String str) {
        CharSequence[] charSequenceArr;
        if (str == null || (charSequenceArr = this.Y) == null) {
            return -1;
        }
        for (int length = charSequenceArr.length - 1; length >= 0; length--) {
            if (this.Y[length].equals(str)) {
                return length;
            }
        }
        return -1;
    }

    public CharSequence[] U0() {
        return this.X;
    }

    public CharSequence V0() {
        CharSequence[] charSequenceArr;
        int iY0 = Y0();
        if (iY0 < 0 || (charSequenceArr = this.X) == null) {
            return null;
        }
        return charSequenceArr[iY0];
    }

    public CharSequence[] W0() {
        return this.Y;
    }

    @Override // androidx.preference.Preference
    protected Object X(TypedArray typedArray, int i2) {
        return typedArray.getString(i2);
    }

    public String X0() {
        return this.Z;
    }

    public void Z0(int i2) {
        a1(k().getResources().getTextArray(i2));
    }

    public void a1(CharSequence[] charSequenceArr) {
        this.X = charSequenceArr;
    }

    @Override // androidx.preference.Preference
    protected void b0(Parcelable parcelable) {
        if (parcelable == null || !parcelable.getClass().equals(a.class)) {
            super.b0(parcelable);
            return;
        }
        a aVar = (a) parcelable;
        super.b0(aVar.getSuperState());
        d1(aVar.f1939b);
    }

    public void b1(int i2) {
        c1(k().getResources().getTextArray(i2));
    }

    @Override // androidx.preference.Preference
    protected Parcelable c0() {
        Parcelable parcelableC0 = super.c0();
        if (K()) {
            return parcelableC0;
        }
        a aVar = new a(parcelableC0);
        aVar.f1939b = X0();
        return aVar;
    }

    public void c1(CharSequence[] charSequenceArr) {
        this.Y = charSequenceArr;
    }

    @Override // androidx.preference.Preference
    protected void d0(Object obj) {
        d1(x((String) obj));
    }

    public void d1(String str) {
        boolean z = !TextUtils.equals(this.Z, str);
        if (z || !this.b0) {
            this.Z = str;
            this.b0 = true;
            j0(str);
            if (z) {
                N();
            }
        }
    }

    private static class a extends Preference.b {
        public static final Parcelable.Creator<a> CREATOR = new C0034a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f1939b;

        /* JADX INFO: renamed from: androidx.preference.ListPreference$a$a, reason: collision with other inner class name */
        static class C0034a implements Parcelable.Creator<a> {
            C0034a() {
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
            this.f1939b = parcel.readString();
        }

        @Override // android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeString(this.f1939b);
        }

        a(Parcelable parcelable) {
            super(parcelable);
        }
    }

    public ListPreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public ListPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, androidx.core.content.d.k.a(context, m.f2015c, R.attr.dialogPreferenceStyle));
    }
}
