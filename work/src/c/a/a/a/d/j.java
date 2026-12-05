package c.a.a.a.d;

import android.os.Parcel;
import android.os.ParcelFormatException;
import android.os.Parcelable;

/* JADX INFO: compiled from: Entry.java */
/* JADX INFO: loaded from: classes.dex */
public class j extends g implements Parcelable {
    public static final Parcelable.Creator<j> CREATOR = new a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f3779e;

    /* JADX INFO: compiled from: Entry.java */
    static class a implements Parcelable.Creator<j> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public j createFromParcel(Parcel parcel) {
            return new j(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public j[] newArray(int i2) {
            return new j[i2];
        }
    }

    public j() {
        this.f3779e = 0.0f;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float o() {
        return this.f3779e;
    }

    public String toString() {
        return "Entry, x: " + this.f3779e + " y: " + l();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeFloat(this.f3779e);
        parcel.writeFloat(l());
        if (j() == null) {
            parcel.writeInt(0);
        } else {
            if (!(j() instanceof Parcelable)) {
                throw new ParcelFormatException("Cannot parcel an Entry with non-parcelable data");
            }
            parcel.writeInt(1);
            parcel.writeParcelable((Parcelable) j(), i2);
        }
    }

    public j(float f2, float f3) {
        super(f3);
        this.f3779e = 0.0f;
        this.f3779e = f2;
    }

    protected j(Parcel parcel) {
        this.f3779e = 0.0f;
        this.f3779e = parcel.readFloat();
        n(parcel.readFloat());
        if (parcel.readInt() == 1) {
            m(parcel.readParcelable(Object.class.getClassLoader()));
        }
    }
}
