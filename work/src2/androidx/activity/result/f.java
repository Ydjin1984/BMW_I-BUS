package androidx.activity.result;

import android.annotation.SuppressLint;
import android.content.Intent;
import android.content.IntentSender;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: compiled from: IntentSenderRequest.java */
/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"BanParcelableUsage"})
public final class f implements Parcelable {
    public static final Parcelable.Creator<f> CREATOR = new a();
    private final IntentSender f138b;
    private final Intent f139c;
    private final int f140d;
    private final int f141e;

    /* JADX INFO: compiled from: IntentSenderRequest.java */
    class a implements Parcelable.Creator<f> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        public f createFromParcel(Parcel parcel) {
            return new f(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public f[] newArray(int i2) {
            return new f[i2];
        }
    }

    /* JADX INFO: compiled from: IntentSenderRequest.java */
    public static final class b {
        private IntentSender f142a;
        private Intent f143b;
        private int f144c;
        private int f145d;

        public b(IntentSender intentSender) {
            this.f142a = intentSender;
        }

        public f a() {
            return new f(this.f142a, this.f143b, this.f144c, this.f145d);
        }

        public b b(Intent intent) {
            this.f143b = intent;
            return this;
        }

        public b c(int i2, int i3) {
            this.f145d = i2;
            this.f144c = i3;
            return this;
        }
    }

    f(IntentSender intentSender, Intent intent, int i2, int i3) {
        this.f138b = intentSender;
        this.f139c = intent;
        this.f140d = i2;
        this.f141e = i3;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Intent j() {
        return this.f139c;
    }

    public int k() {
        return this.f140d;
    }

    public int l() {
        return this.f141e;
    }

    public IntentSender m() {
        return this.f138b;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeParcelable(this.f138b, i2);
        parcel.writeParcelable(this.f139c, i2);
        parcel.writeInt(this.f140d);
        parcel.writeInt(this.f141e);
    }

    f(Parcel parcel) {
        this.f138b = (IntentSender) parcel.readParcelable(IntentSender.class.getClassLoader());
        this.f139c = (Intent) parcel.readParcelable(Intent.class.getClassLoader());
        this.f140d = parcel.readInt();
        this.f141e = parcel.readInt();
    }
}
