package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.os.Handler;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class PreferenceGroup extends Preference {
    final b.d.g<String, Long> R;
    private final Handler S;
    private List<Preference> T;
    private boolean U;
    private int V;
    private boolean W;
    private int X;
    private b Y;
    private final Runnable Z;

    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (this) {
                PreferenceGroup.this.R.clear();
            }
        }
    }

    public interface b {
        void a();
    }

    public interface c {
        int c(String str);

        int d(Preference preference);
    }

    public PreferenceGroup(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        this.R = new b.d.g<>();
        this.S = new Handler();
        this.U = true;
        this.V = 0;
        this.W = false;
        this.X = Integer.MAX_VALUE;
        this.Y = null;
        this.Z = new a();
        this.T = new ArrayList();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.j1, i2, i3);
        int i4 = t.l1;
        this.U = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i4, i4, true);
        int i5 = t.k1;
        if (typedArrayObtainStyledAttributes.hasValue(i5)) {
            Y0(androidx.core.content.d.k.d(typedArrayObtainStyledAttributes, i5, i5, Integer.MAX_VALUE));
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    private boolean X0(Preference preference) {
        boolean zRemove;
        synchronized (this) {
            preference.a0();
            if (preference.u() == this) {
                preference.c(null);
            }
            zRemove = this.T.remove(preference);
            if (zRemove) {
                String strR = preference.r();
                if (strR != null) {
                    this.R.put(strR, Long.valueOf(preference.p()));
                    this.S.removeCallbacks(this.Z);
                    this.S.post(this.Z);
                }
                if (this.W) {
                    preference.W();
                }
            }
        }
        return zRemove;
    }

    public void M0(Preference preference) {
        N0(preference);
    }

    public boolean N0(Preference preference) {
        long jF;
        if (this.T.contains(preference)) {
            return true;
        }
        if (preference.r() != null) {
            PreferenceGroup preferenceGroupU = this;
            while (preferenceGroupU.u() != null) {
                preferenceGroupU = preferenceGroupU.u();
            }
            String strR = preference.r();
            if (preferenceGroupU.O0(strR) != null) {
                Log.e("PreferenceGroup", "Found duplicated key: \"" + strR + "\". This can cause unintended behaviour, please use unique keys for every preference.");
            }
        }
        if (preference.t() == Integer.MAX_VALUE) {
            if (this.U) {
                int i2 = this.V;
                this.V = i2 + 1;
                preference.A0(i2);
            }
            if (preference instanceof PreferenceGroup) {
                ((PreferenceGroup) preference).Z0(this.U);
            }
        }
        int iBinarySearch = Collections.binarySearch(this.T, preference);
        if (iBinarySearch < 0) {
            iBinarySearch = (iBinarySearch * (-1)) - 1;
        }
        if (!U0(preference)) {
            return false;
        }
        synchronized (this) {
            this.T.add(iBinarySearch, preference);
        }
        j jVarA = A();
        String strR2 = preference.r();
        if (strR2 == null || !this.R.containsKey(strR2)) {
            jF = jVarA.f();
        } else {
            jF = this.R.get(strR2).longValue();
            this.R.remove(strR2);
        }
        preference.S(jVarA, jF);
        preference.c(this);
        if (this.W) {
            preference.Q();
        }
        P();
        return true;
    }

    @Override // androidx.preference.Preference
    public void O(boolean z) {
        super.O(z);
        int iS0 = S0();
        for (int i2 = 0; i2 < iS0; i2++) {
            R0(i2).Z(this, z);
        }
    }

    public <T extends Preference> T O0(CharSequence charSequence) {
        T t;
        if (charSequence == null) {
            throw new IllegalArgumentException("Key cannot be null");
        }
        if (TextUtils.equals(r(), charSequence)) {
            return this;
        }
        int iS0 = S0();
        for (int i2 = 0; i2 < iS0; i2++) {
            PreferenceGroup preferenceGroup = (T) R0(i2);
            if (TextUtils.equals(preferenceGroup.r(), charSequence)) {
                return preferenceGroup;
            }
            if ((preferenceGroup instanceof PreferenceGroup) && (t = (T) preferenceGroup.O0(charSequence)) != null) {
                return t;
            }
        }
        return null;
    }

    public int P0() {
        return this.X;
    }

    @Override // androidx.preference.Preference
    public void Q() {
        super.Q();
        this.W = true;
        int iS0 = S0();
        for (int i2 = 0; i2 < iS0; i2++) {
            R0(i2).Q();
        }
    }

    public b Q0() {
        return this.Y;
    }

    public Preference R0(int i2) {
        return this.T.get(i2);
    }

    public int S0() {
        return this.T.size();
    }

    protected boolean T0() {
        return true;
    }

    protected boolean U0(Preference preference) {
        preference.Z(this, H0());
        return true;
    }

    public void V0() {
        synchronized (this) {
            List<Preference> list = this.T;
            for (int size = list.size() - 1; size >= 0; size--) {
                X0(list.get(0));
            }
        }
        P();
    }

    @Override // androidx.preference.Preference
    public void W() {
        super.W();
        this.W = false;
        int iS0 = S0();
        for (int i2 = 0; i2 < iS0; i2++) {
            R0(i2).W();
        }
    }

    public boolean W0(Preference preference) {
        boolean zX0 = X0(preference);
        P();
        return zX0;
    }

    public void Y0(int i2) {
        if (i2 != Integer.MAX_VALUE && !G()) {
            Log.e("PreferenceGroup", getClass().getSimpleName() + " should have a key defined if it contains an expandable preference");
        }
        this.X = i2;
    }

    public void Z0(boolean z) {
        this.U = z;
    }

    void a1() {
        synchronized (this) {
            Collections.sort(this.T);
        }
    }

    @Override // androidx.preference.Preference
    protected void b0(Parcelable parcelable) {
        if (parcelable == null || !parcelable.getClass().equals(d.class)) {
            super.b0(parcelable);
            return;
        }
        d dVar = (d) parcelable;
        this.X = dVar.f1953b;
        super.b0(dVar.getSuperState());
    }

    @Override // androidx.preference.Preference
    protected Parcelable c0() {
        return new d(super.c0(), this.X);
    }

    @Override // androidx.preference.Preference
    protected void g(Bundle bundle) {
        super.g(bundle);
        int iS0 = S0();
        for (int i2 = 0; i2 < iS0; i2++) {
            R0(i2).g(bundle);
        }
    }

    @Override // androidx.preference.Preference
    protected void h(Bundle bundle) {
        super.h(bundle);
        int iS0 = S0();
        for (int i2 = 0; i2 < iS0; i2++) {
            R0(i2).h(bundle);
        }
    }

    static class d extends Preference.b {
        public static final Parcelable.Creator<d> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f1953b;

        static class a implements Parcelable.Creator<d> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public d createFromParcel(Parcel parcel) {
                return new d(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public d[] newArray(int i2) {
                return new d[i2];
            }
        }

        d(Parcel parcel) {
            super(parcel);
            this.f1953b = parcel.readInt();
        }

        @Override // android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeInt(this.f1953b);
        }

        d(Parcelable parcelable, int i2) {
            super(parcelable);
            this.f1953b = i2;
        }
    }

    public PreferenceGroup(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public PreferenceGroup(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }
}
