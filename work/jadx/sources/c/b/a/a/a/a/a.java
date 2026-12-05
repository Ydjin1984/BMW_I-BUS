package c.b.a.a.a.a;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Parcelable, Comparable<a> {
    public static final Parcelable.Creator<a> CREATOR = new b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f3896b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final long f3897c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f3898d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f3899e;

    private a(Parcel parcel) {
        this.f3896b = parcel.readString();
        this.f3897c = parcel.readLong();
        this.f3898d = parcel.readInt();
        this.f3899e = parcel.readString();
    }

    /* synthetic */ a(Parcel parcel, b bVar) {
        this(parcel);
    }

    private a(String str, long j, int i2, String str2) {
        this.f3896b = str;
        this.f3897c = j;
        this.f3898d = i2;
        this.f3899e = str2;
    }

    static a l(String str, long j, int i2, String str2) {
        return new a(str, j, i2, str2);
    }

    @Override // java.lang.Comparable
    public final /* synthetic */ int compareTo(a aVar) {
        return this.f3896b.compareToIgnoreCase(aVar.f3896b);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String j() {
        return this.f3899e;
    }

    final long k() {
        return this.f3897c;
    }

    final int m() {
        return this.f3898d;
    }

    public final String toString() {
        return this.f3896b;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i2) {
        parcel.writeString(this.f3896b);
        parcel.writeLong(this.f3897c);
        parcel.writeInt(this.f3898d);
        parcel.writeString(this.f3899e);
    }
}
