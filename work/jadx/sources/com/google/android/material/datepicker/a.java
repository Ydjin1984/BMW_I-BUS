package com.google.android.material.datepicker;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;

/* JADX INFO: compiled from: CalendarConstraints.java */
/* JADX INFO: loaded from: classes.dex */
public final class a implements Parcelable {
    public static final Parcelable.Creator<a> CREATOR = new C0173a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final l f6633b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final l f6634c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final c f6635d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private l f6636e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final int f6637f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f6638g;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CalendarConstraints.java */
    static class C0173a implements Parcelable.Creator<a> {
        C0173a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public a createFromParcel(Parcel parcel) {
            return new a((l) parcel.readParcelable(l.class.getClassLoader()), (l) parcel.readParcelable(l.class.getClassLoader()), (c) parcel.readParcelable(c.class.getClassLoader()), (l) parcel.readParcelable(l.class.getClassLoader()), null);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public a[] newArray(int i2) {
            return new a[i2];
        }
    }

    /* JADX INFO: compiled from: CalendarConstraints.java */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final long f6639a = s.a(l.k(1900, 0).f6693g);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final long f6640b = s.a(l.k(2100, 11).f6693g);

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private long f6641c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private long f6642d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private Long f6643e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private c f6644f;

        b(a aVar) {
            this.f6641c = f6639a;
            this.f6642d = f6640b;
            this.f6644f = f.j(Long.MIN_VALUE);
            this.f6641c = aVar.f6633b.f6693g;
            this.f6642d = aVar.f6634c.f6693g;
            this.f6643e = Long.valueOf(aVar.f6636e.f6693g);
            this.f6644f = aVar.f6635d;
        }

        public a a() {
            Bundle bundle = new Bundle();
            bundle.putParcelable("DEEP_COPY_VALIDATOR_KEY", this.f6644f);
            l lVarL = l.l(this.f6641c);
            l lVarL2 = l.l(this.f6642d);
            c cVar = (c) bundle.getParcelable("DEEP_COPY_VALIDATOR_KEY");
            Long l = this.f6643e;
            return new a(lVarL, lVarL2, cVar, l == null ? null : l.l(l.longValue()), null);
        }

        public b b(long j) {
            this.f6643e = Long.valueOf(j);
            return this;
        }
    }

    /* JADX INFO: compiled from: CalendarConstraints.java */
    public interface c extends Parcelable {
        boolean e(long j);
    }

    /* synthetic */ a(l lVar, l lVar2, c cVar, l lVar3, C0173a c0173a) {
        this(lVar, lVar2, cVar, lVar3);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f6633b.equals(aVar.f6633b) && this.f6634c.equals(aVar.f6634c) && b.g.k.c.a(this.f6636e, aVar.f6636e) && this.f6635d.equals(aVar.f6635d);
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{this.f6633b, this.f6634c, this.f6636e, this.f6635d});
    }

    l n(l lVar) {
        if (lVar.compareTo(this.f6633b) < 0) {
            return this.f6633b;
        }
        return lVar.compareTo(this.f6634c) > 0 ? this.f6634c : lVar;
    }

    public c o() {
        return this.f6635d;
    }

    l p() {
        return this.f6634c;
    }

    int q() {
        return this.f6638g;
    }

    l r() {
        return this.f6636e;
    }

    l s() {
        return this.f6633b;
    }

    int t() {
        return this.f6637f;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeParcelable(this.f6633b, 0);
        parcel.writeParcelable(this.f6634c, 0);
        parcel.writeParcelable(this.f6636e, 0);
        parcel.writeParcelable(this.f6635d, 0);
    }

    private a(l lVar, l lVar2, c cVar, l lVar3) {
        this.f6633b = lVar;
        this.f6634c = lVar2;
        this.f6636e = lVar3;
        this.f6635d = cVar;
        if (lVar3 != null && lVar.compareTo(lVar3) > 0) {
            throw new IllegalArgumentException("start Month cannot be after current Month");
        }
        if (lVar3 != null && lVar3.compareTo(lVar2) > 0) {
            throw new IllegalArgumentException("current Month cannot be after end Month");
        }
        this.f6638g = lVar.t(lVar2) + 1;
        this.f6637f = (lVar2.f6690d - lVar.f6690d) + 1;
    }
}
