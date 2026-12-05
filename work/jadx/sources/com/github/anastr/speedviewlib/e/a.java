package com.github.anastr.speedviewlib.e;

import android.os.Parcel;
import android.os.Parcelable;
import e.l;
import e.t.d.g;
import e.t.d.i;
import java.io.Serializable;

/* JADX INFO: compiled from: Section.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a implements Parcelable {
    public static final C0168a CREATOR = new C0168a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private com.github.anastr.speedviewlib.a f6365b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f6366c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private float f6367d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f6368e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f6369f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f6370g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private b f6371h;

    /* JADX INFO: renamed from: com.github.anastr.speedviewlib.e.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Section.kt */
    public static final class C0168a implements Parcelable.Creator<a> {
        private C0168a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public a createFromParcel(Parcel parcel) {
            i.g(parcel, "parcel");
            return new a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public a[] newArray(int i2) {
            return new a[i2];
        }

        public /* synthetic */ C0168a(g gVar) {
            this();
        }
    }

    public a(float f2, float f3, int i2, float f4, b bVar) {
        i.g(bVar, "style");
        this.f6366c = f4;
        this.f6368e = f2;
        this.f6369f = f3;
        this.f6370g = i2;
        this.f6371h = bVar;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public final void j() {
        this.f6365b = null;
    }

    public final float k() {
        return this.f6369f;
    }

    public final float l() {
        return this.f6368e;
    }

    public final a m(com.github.anastr.speedviewlib.a aVar) {
        i.g(aVar, "gauge");
        this.f6365b = aVar;
        return this;
    }

    public final void n(float f2) {
        this.f6367d = f2;
        com.github.anastr.speedviewlib.a aVar = this.f6365b;
        if (aVar != null) {
            aVar.v();
        }
    }

    public final void o(float f2) {
        this.f6366c = f2;
        com.github.anastr.speedviewlib.a aVar = this.f6365b;
        if (aVar != null) {
            aVar.v();
        }
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        i.g(parcel, "parcel");
        parcel.writeFloat(l());
        parcel.writeFloat(k());
        parcel.writeInt(this.f6370g);
        parcel.writeFloat(this.f6366c);
        parcel.writeSerializable(Integer.valueOf(this.f6371h.ordinal()));
        parcel.writeFloat(this.f6367d);
    }

    public /* synthetic */ a(float f2, float f3, int i2, float f4, b bVar, int i3, g gVar) {
        this(f2, f3, i2, (i3 & 8) != 0 ? 0.0f : f4, (i3 & 16) != 0 ? b.BUTT : bVar);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public a(Parcel parcel) {
        i.g(parcel, "parcel");
        float f2 = parcel.readFloat();
        float f3 = parcel.readFloat();
        int i2 = parcel.readInt();
        float f4 = parcel.readFloat();
        Serializable serializable = parcel.readSerializable();
        if (serializable != null) {
            this(f2, f3, i2, f4, (b) serializable);
            n(parcel.readFloat());
            return;
        }
        throw new l("null cannot be cast to non-null type com.github.anastr.speedviewlib.components.Style");
    }
}
