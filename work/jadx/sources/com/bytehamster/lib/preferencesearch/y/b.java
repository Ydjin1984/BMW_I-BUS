package com.bytehamster.lib.preferencesearch.y;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: compiled from: RevealAnimationSetting.java */
/* JADX INFO: loaded from: classes.dex */
public class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f4329b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f4330c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f4331d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f4332e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f4333f;

    /* JADX INFO: compiled from: RevealAnimationSetting.java */
    static class a implements Parcelable.Creator<b> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public b createFromParcel(Parcel parcel) {
            return new b(parcel, null);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public b[] newArray(int i2) {
            return new b[i2];
        }
    }

    /* synthetic */ b(Parcel parcel, a aVar) {
        this(parcel);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int j() {
        return this.f4329b;
    }

    public int k() {
        return this.f4330c;
    }

    public int l() {
        return this.f4333f;
    }

    public int m() {
        return this.f4332e;
    }

    public int n() {
        return this.f4331d;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeInt(this.f4329b);
        parcel.writeInt(this.f4330c);
        parcel.writeInt(this.f4331d);
        parcel.writeInt(this.f4332e);
        parcel.writeInt(this.f4333f);
    }

    private b(Parcel parcel) {
        this.f4329b = parcel.readInt();
        this.f4330c = parcel.readInt();
        this.f4331d = parcel.readInt();
        this.f4332e = parcel.readInt();
        this.f4333f = parcel.readInt();
    }
}
