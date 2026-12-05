package androidx.fragment.app;

import android.annotation.SuppressLint;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: compiled from: FragmentState.java */
/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"BanParcelableUsage"})
final class u implements Parcelable {
    public static final Parcelable.Creator<u> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final String f1614b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final String f1615c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final boolean f1616d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final int f1617e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final int f1618f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final String f1619g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final boolean f1620h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final boolean f1621i;
    final boolean j;
    final Bundle k;
    final boolean l;
    final int m;
    Bundle n;

    /* JADX INFO: compiled from: FragmentState.java */
    class a implements Parcelable.Creator<u> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public u createFromParcel(Parcel parcel) {
            return new u(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public u[] newArray(int i2) {
            return new u[i2];
        }
    }

    u(Fragment fragment) {
        this.f1614b = fragment.getClass().getName();
        this.f1615c = fragment.f1399h;
        this.f1616d = fragment.p;
        this.f1617e = fragment.y;
        this.f1618f = fragment.z;
        this.f1619g = fragment.A;
        this.f1620h = fragment.D;
        this.f1621i = fragment.o;
        this.j = fragment.C;
        this.k = fragment.f1400i;
        this.l = fragment.B;
        this.m = fragment.T.ordinal();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(128);
        sb.append("FragmentState{");
        sb.append(this.f1614b);
        sb.append(" (");
        sb.append(this.f1615c);
        sb.append(")}:");
        if (this.f1616d) {
            sb.append(" fromLayout");
        }
        if (this.f1618f != 0) {
            sb.append(" id=0x");
            sb.append(Integer.toHexString(this.f1618f));
        }
        String str = this.f1619g;
        if (str != null && !str.isEmpty()) {
            sb.append(" tag=");
            sb.append(this.f1619g);
        }
        if (this.f1620h) {
            sb.append(" retainInstance");
        }
        if (this.f1621i) {
            sb.append(" removing");
        }
        if (this.j) {
            sb.append(" detached");
        }
        if (this.l) {
            sb.append(" hidden");
        }
        return sb.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeString(this.f1614b);
        parcel.writeString(this.f1615c);
        parcel.writeInt(this.f1616d ? 1 : 0);
        parcel.writeInt(this.f1617e);
        parcel.writeInt(this.f1618f);
        parcel.writeString(this.f1619g);
        parcel.writeInt(this.f1620h ? 1 : 0);
        parcel.writeInt(this.f1621i ? 1 : 0);
        parcel.writeInt(this.j ? 1 : 0);
        parcel.writeBundle(this.k);
        parcel.writeInt(this.l ? 1 : 0);
        parcel.writeBundle(this.n);
        parcel.writeInt(this.m);
    }

    u(Parcel parcel) {
        this.f1614b = parcel.readString();
        this.f1615c = parcel.readString();
        this.f1616d = parcel.readInt() != 0;
        this.f1617e = parcel.readInt();
        this.f1618f = parcel.readInt();
        this.f1619g = parcel.readString();
        this.f1620h = parcel.readInt() != 0;
        this.f1621i = parcel.readInt() != 0;
        this.j = parcel.readInt() != 0;
        this.k = parcel.readBundle();
        this.l = parcel.readInt() != 0;
        this.n = parcel.readBundle();
        this.m = parcel.readInt();
    }
}
