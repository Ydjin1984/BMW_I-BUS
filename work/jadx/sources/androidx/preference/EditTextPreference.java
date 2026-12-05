package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public class EditTextPreference extends DialogPreference {
    private String X;
    private a Y;

    public interface a {
        void a(EditText editText);
    }

    public static final class c implements Preference.g<EditTextPreference> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static c f1938a;

        private c() {
        }

        public static c b() {
            if (f1938a == null) {
                f1938a = new c();
            }
            return f1938a;
        }

        @Override // androidx.preference.Preference.g
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public CharSequence a(EditTextPreference editTextPreference) {
            return TextUtils.isEmpty(editTextPreference.U0()) ? editTextPreference.k().getString(r.f2036c) : editTextPreference.U0();
        }
    }

    public EditTextPreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.R, i2, i3);
        int i4 = t.S;
        if (androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i4, i4, false)) {
            D0(c.b());
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public boolean H0() {
        return TextUtils.isEmpty(this.X) || super.H0();
    }

    a T0() {
        return this.Y;
    }

    public String U0() {
        return this.X;
    }

    public void V0(a aVar) {
        this.Y = aVar;
    }

    public void W0(String str) {
        boolean zH0 = H0();
        this.X = str;
        j0(str);
        boolean zH1 = H0();
        if (zH1 != zH0) {
            O(zH1);
        }
        N();
    }

    @Override // androidx.preference.Preference
    protected Object X(TypedArray typedArray, int i2) {
        return typedArray.getString(i2);
    }

    @Override // androidx.preference.Preference
    protected void b0(Parcelable parcelable) {
        if (parcelable == null || !parcelable.getClass().equals(b.class)) {
            super.b0(parcelable);
            return;
        }
        b bVar = (b) parcelable;
        super.b0(bVar.getSuperState());
        W0(bVar.f1937b);
    }

    @Override // androidx.preference.Preference
    protected Parcelable c0() {
        Parcelable parcelableC0 = super.c0();
        if (K()) {
            return parcelableC0;
        }
        b bVar = new b(parcelableC0);
        bVar.f1937b = U0();
        return bVar;
    }

    @Override // androidx.preference.Preference
    protected void d0(Object obj) {
        W0(x((String) obj));
    }

    private static class b extends Preference.b {
        public static final Parcelable.Creator<b> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f1937b;

        static class a implements Parcelable.Creator<b> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public b createFromParcel(Parcel parcel) {
                return new b(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public b[] newArray(int i2) {
                return new b[i2];
            }
        }

        b(Parcel parcel) {
            super(parcel);
            this.f1937b = parcel.readString();
        }

        @Override // android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeString(this.f1937b);
        }

        b(Parcelable parcelable) {
            super(parcelable);
        }
    }

    public EditTextPreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public EditTextPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, androidx.core.content.d.k.a(context, m.f2017e, R.attr.editTextPreferenceStyle));
    }
}
