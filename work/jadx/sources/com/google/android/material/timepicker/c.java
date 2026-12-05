package com.google.android.material.timepicker;

import android.content.res.Resources;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;

/* JADX INFO: compiled from: TimeModel.java */
/* JADX INFO: loaded from: classes.dex */
class c implements Parcelable {
    public static final Parcelable.Creator<c> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.google.android.material.timepicker.a f7048b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.google.android.material.timepicker.a f7049c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final int f7050d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    int f7051e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f7052f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f7053g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f7054h;

    /* JADX INFO: compiled from: TimeModel.java */
    static class a implements Parcelable.Creator<c> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public c createFromParcel(Parcel parcel) {
            return new c(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public c[] newArray(int i2) {
            return new c[i2];
        }
    }

    public c() {
        this(0);
    }

    public static String j(Resources resources, CharSequence charSequence) {
        return k(resources, charSequence, "%02d");
    }

    public static String k(Resources resources, CharSequence charSequence, String str) {
        return String.format(resources.getConfiguration().locale, str, Integer.valueOf(Integer.parseInt(String.valueOf(charSequence))));
    }

    private static int l(int i2) {
        return i2 >= 12 ? 1 : 0;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f7051e == cVar.f7051e && this.f7052f == cVar.f7052f && this.f7050d == cVar.f7050d && this.f7053g == cVar.f7053g;
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f7050d), Integer.valueOf(this.f7051e), Integer.valueOf(this.f7052f), Integer.valueOf(this.f7053g)});
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeInt(this.f7051e);
        parcel.writeInt(this.f7052f);
        parcel.writeInt(this.f7053g);
        parcel.writeInt(this.f7050d);
    }

    public c(int i2) {
        this(0, 0, 10, i2);
    }

    public c(int i2, int i3, int i4, int i5) {
        this.f7051e = i2;
        this.f7052f = i3;
        this.f7053g = i4;
        this.f7050d = i5;
        this.f7054h = l(i2);
        this.f7048b = new com.google.android.material.timepicker.a(59);
        this.f7049c = new com.google.android.material.timepicker.a(i5 == 1 ? 24 : 12);
    }

    protected c(Parcel parcel) {
        this(parcel.readInt(), parcel.readInt(), parcel.readInt(), parcel.readInt());
    }
}
