package androidx.navigation;

import android.annotation.SuppressLint;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.UUID;

/* JADX INFO: compiled from: NavBackStackEntryState.java */
/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"BanParcelableUsage"})
final class f implements Parcelable {
    public static final Parcelable.Creator<f> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final UUID f1825b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f1826c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Bundle f1827d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Bundle f1828e;

    /* JADX INFO: compiled from: NavBackStackEntryState.java */
    class a implements Parcelable.Creator<f> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public f createFromParcel(Parcel parcel) {
            return new f(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public f[] newArray(int i2) {
            return new f[i2];
        }
    }

    f(e eVar) {
        this.f1825b = eVar.f1821g;
        this.f1826c = eVar.e().i();
        this.f1827d = eVar.b();
        Bundle bundle = new Bundle();
        this.f1828e = bundle;
        eVar.j(bundle);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    Bundle j() {
        return this.f1827d;
    }

    int k() {
        return this.f1826c;
    }

    Bundle l() {
        return this.f1828e;
    }

    UUID m() {
        return this.f1825b;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeString(this.f1825b.toString());
        parcel.writeInt(this.f1826c);
        parcel.writeBundle(this.f1827d);
        parcel.writeBundle(this.f1828e);
    }

    f(Parcel parcel) {
        this.f1825b = UUID.fromString(parcel.readString());
        this.f1826c = parcel.readInt();
        this.f1827d = parcel.readBundle(f.class.getClassLoader());
        this.f1828e = parcel.readBundle(f.class.getClassLoader());
    }
}
