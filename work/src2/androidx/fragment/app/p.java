package androidx.fragment.app;

import android.annotation.SuppressLint;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: compiled from: FragmentManagerState.java */
/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"BanParcelableUsage"})
final class p implements Parcelable {
    public static final Parcelable.Creator<p> CREATOR = new a();
    ArrayList<u> f1594b;
    ArrayList<String> f1595c;
    b[] f1596d;
    int f1597e;
    String f1598f;
    ArrayList<String> f1599g;
    ArrayList<Bundle> f1600h;
    ArrayList<n.m> f1601i;

    /* JADX INFO: compiled from: FragmentManagerState.java */
    class a implements Parcelable.Creator<p> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        public p createFromParcel(Parcel parcel) {
            return new p(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public p[] newArray(int i2) {
            return new p[i2];
        }
    }

    public p() {
        this.f1598f = null;
        this.f1599g = new ArrayList<>();
        this.f1600h = new ArrayList<>();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeTypedList(this.f1594b);
        parcel.writeStringList(this.f1595c);
        parcel.writeTypedArray(this.f1596d, i2);
        parcel.writeInt(this.f1597e);
        parcel.writeString(this.f1598f);
        parcel.writeStringList(this.f1599g);
        parcel.writeTypedList(this.f1600h);
        parcel.writeTypedList(this.f1601i);
    }

    public p(Parcel parcel) {
        this.f1598f = null;
        this.f1599g = new ArrayList<>();
        this.f1600h = new ArrayList<>();
        this.f1594b = parcel.createTypedArrayList(u.CREATOR);
        this.f1595c = parcel.createStringArrayList();
        this.f1596d = (b[]) parcel.createTypedArray(b.CREATOR);
        this.f1597e = parcel.readInt();
        this.f1598f = parcel.readString();
        this.f1599g = parcel.createStringArrayList();
        this.f1600h = parcel.createTypedArrayList(Bundle.CREATOR);
        this.f1601i = parcel.createTypedArrayList(n.m.CREATOR);
    }
}
