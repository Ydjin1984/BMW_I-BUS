package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class MultiSelectListPreference extends DialogPreference {
    private CharSequence[] X;
    private CharSequence[] Y;
    private Set<String> Z;

    public MultiSelectListPreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        this.Z = new HashSet();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.l0, i2, i3);
        this.X = androidx.core.content.d.k.q(typedArrayObtainStyledAttributes, t.o0, t.m0);
        this.Y = androidx.core.content.d.k.q(typedArrayObtainStyledAttributes, t.p0, t.n0);
        typedArrayObtainStyledAttributes.recycle();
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

    public CharSequence[] V0() {
        return this.Y;
    }

    public Set<String> W0() {
        return this.Z;
    }

    @Override // androidx.preference.Preference
    protected Object X(TypedArray typedArray, int i2) {
        CharSequence[] textArray = typedArray.getTextArray(i2);
        HashSet hashSet = new HashSet();
        for (CharSequence charSequence : textArray) {
            hashSet.add(charSequence.toString());
        }
        return hashSet;
    }

    public void X0(CharSequence[] charSequenceArr) {
        this.X = charSequenceArr;
    }

    public void Y0(CharSequence[] charSequenceArr) {
        this.Y = charSequenceArr;
    }

    public void Z0(Set<String> set) {
        this.Z.clear();
        this.Z.addAll(set);
        k0(set);
        N();
    }

    @Override // androidx.preference.Preference
    protected void b0(Parcelable parcelable) {
        if (parcelable == null || !parcelable.getClass().equals(a.class)) {
            super.b0(parcelable);
            return;
        }
        a aVar = (a) parcelable;
        super.b0(aVar.getSuperState());
        Z0(aVar.f1941b);
    }

    @Override // androidx.preference.Preference
    protected Parcelable c0() {
        Parcelable parcelableC0 = super.c0();
        if (K()) {
            return parcelableC0;
        }
        a aVar = new a(parcelableC0);
        aVar.f1941b = W0();
        return aVar;
    }

    @Override // androidx.preference.Preference
    protected void d0(Object obj) {
        Z0(y((Set) obj));
    }

    private static class a extends Preference.b {
        public static final Parcelable.Creator<a> CREATOR = new C0035a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        Set<String> f1941b;

        /* JADX INFO: renamed from: androidx.preference.MultiSelectListPreference$a$a, reason: collision with other inner class name */
        static class C0035a implements Parcelable.Creator<a> {
            C0035a() {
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
            int i2 = parcel.readInt();
            this.f1941b = new HashSet();
            String[] strArr = new String[i2];
            parcel.readStringArray(strArr);
            Collections.addAll(this.f1941b, strArr);
        }

        @Override // android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeInt(this.f1941b.size());
            Set<String> set = this.f1941b;
            parcel.writeStringArray((String[]) set.toArray(new String[set.size()]));
        }

        a(Parcelable parcelable) {
            super(parcelable);
        }
    }

    public MultiSelectListPreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public MultiSelectListPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, androidx.core.content.d.k.a(context, m.f2015c, R.attr.dialogPreferenceStyle));
    }
}
