package com.google.android.material.datepicker;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;
import java.util.Calendar;
import java.util.GregorianCalendar;

/* JADX INFO: compiled from: Month.java */
/* JADX INFO: loaded from: classes.dex */
final class l implements Comparable<l>, Parcelable {
    public static final Parcelable.Creator<l> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Calendar f6688b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final int f6689c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final int f6690d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final int f6691e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final int f6692f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final long f6693g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f6694h;

    /* JADX INFO: compiled from: Month.java */
    static class a implements Parcelable.Creator<l> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public l createFromParcel(Parcel parcel) {
            return l.k(parcel.readInt(), parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public l[] newArray(int i2) {
            return new l[i2];
        }
    }

    private l(Calendar calendar) {
        calendar.set(5, 1);
        Calendar calendarD = s.d(calendar);
        this.f6688b = calendarD;
        this.f6689c = calendarD.get(2);
        this.f6690d = calendarD.get(1);
        this.f6691e = calendarD.getMaximum(7);
        this.f6692f = calendarD.getActualMaximum(5);
        this.f6693g = calendarD.getTimeInMillis();
    }

    static l k(int i2, int i3) {
        Calendar calendarK = s.k();
        calendarK.set(1, i2);
        calendarK.set(2, i3);
        return new l(calendarK);
    }

    static l l(long j) {
        Calendar calendarK = s.k();
        calendarK.setTimeInMillis(j);
        return new l(calendarK);
    }

    static l m() {
        return new l(s.i());
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        return this.f6689c == lVar.f6689c && this.f6690d == lVar.f6690d;
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f6689c), Integer.valueOf(this.f6690d)});
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public int compareTo(l lVar) {
        return this.f6688b.compareTo(lVar.f6688b);
    }

    int n() {
        int firstDayOfWeek = this.f6688b.get(7) - this.f6688b.getFirstDayOfWeek();
        return firstDayOfWeek < 0 ? firstDayOfWeek + this.f6691e : firstDayOfWeek;
    }

    long o(int i2) {
        Calendar calendarD = s.d(this.f6688b);
        calendarD.set(5, i2);
        return calendarD.getTimeInMillis();
    }

    int p(long j) {
        Calendar calendarD = s.d(this.f6688b);
        calendarD.setTimeInMillis(j);
        return calendarD.get(5);
    }

    String q(Context context) {
        if (this.f6694h == null) {
            this.f6694h = e.c(context, this.f6688b.getTimeInMillis());
        }
        return this.f6694h;
    }

    long r() {
        return this.f6688b.getTimeInMillis();
    }

    l s(int i2) {
        Calendar calendarD = s.d(this.f6688b);
        calendarD.add(2, i2);
        return new l(calendarD);
    }

    int t(l lVar) {
        if (this.f6688b instanceof GregorianCalendar) {
            return ((lVar.f6690d - this.f6690d) * 12) + (lVar.f6689c - this.f6689c);
        }
        throw new IllegalArgumentException("Only Gregorian calendars are supported.");
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeInt(this.f6690d);
        parcel.writeInt(this.f6689c);
    }
}
