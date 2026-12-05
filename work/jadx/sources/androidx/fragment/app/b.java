package androidx.fragment.app;

import android.annotation.SuppressLint;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import java.util.ArrayList;

/* JADX INFO: compiled from: BackStackState.java */
/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"BanParcelableUsage"})
final class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final int[] f1432b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final ArrayList<String> f1433c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final int[] f1434d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final int[] f1435e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final int f1436f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final String f1437g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final int f1438h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final int f1439i;
    final CharSequence j;
    final int k;
    final CharSequence l;
    final ArrayList<String> m;
    final ArrayList<String> n;
    final boolean o;

    /* JADX INFO: compiled from: BackStackState.java */
    class a implements Parcelable.Creator<b> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public b createFromParcel(Parcel parcel) {
            return new b(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public b[] newArray(int i2) {
            return new b[i2];
        }
    }

    public b(androidx.fragment.app.a aVar) {
        int size = aVar.f1635c.size();
        this.f1432b = new int[size * 5];
        if (!aVar.f1641i) {
            throw new IllegalStateException("Not on back stack");
        }
        this.f1433c = new ArrayList<>(size);
        this.f1434d = new int[size];
        this.f1435e = new int[size];
        int i2 = 0;
        int i3 = 0;
        while (i2 < size) {
            x.a aVar2 = aVar.f1635c.get(i2);
            int i4 = i3 + 1;
            this.f1432b[i3] = aVar2.f1642a;
            ArrayList<String> arrayList = this.f1433c;
            Fragment fragment = aVar2.f1643b;
            arrayList.add(fragment != null ? fragment.f1399h : null);
            int[] iArr = this.f1432b;
            int i5 = i4 + 1;
            iArr[i4] = aVar2.f1644c;
            int i6 = i5 + 1;
            iArr[i5] = aVar2.f1645d;
            int i7 = i6 + 1;
            iArr[i6] = aVar2.f1646e;
            iArr[i7] = aVar2.f1647f;
            this.f1434d[i2] = aVar2.f1648g.ordinal();
            this.f1435e[i2] = aVar2.f1649h.ordinal();
            i2++;
            i3 = i7 + 1;
        }
        this.f1436f = aVar.f1640h;
        this.f1437g = aVar.k;
        this.f1438h = aVar.v;
        this.f1439i = aVar.l;
        this.j = aVar.m;
        this.k = aVar.n;
        this.l = aVar.o;
        this.m = aVar.p;
        this.n = aVar.q;
        this.o = aVar.r;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public androidx.fragment.app.a j(n nVar) {
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(nVar);
        int i2 = 0;
        int i3 = 0;
        while (i2 < this.f1432b.length) {
            x.a aVar2 = new x.a();
            int i4 = i2 + 1;
            aVar2.f1642a = this.f1432b[i2];
            if (n.E0(2)) {
                Log.v("FragmentManager", "Instantiate " + aVar + " op #" + i3 + " base fragment #" + this.f1432b[i4]);
            }
            String str = this.f1433c.get(i3);
            if (str != null) {
                aVar2.f1643b = nVar.f0(str);
            } else {
                aVar2.f1643b = null;
            }
            aVar2.f1648g = androidx.lifecycle.g.c.values()[this.f1434d[i3]];
            aVar2.f1649h = androidx.lifecycle.g.c.values()[this.f1435e[i3]];
            int[] iArr = this.f1432b;
            int i5 = i4 + 1;
            int i6 = iArr[i4];
            aVar2.f1644c = i6;
            int i7 = i5 + 1;
            int i8 = iArr[i5];
            aVar2.f1645d = i8;
            int i9 = i7 + 1;
            int i10 = iArr[i7];
            aVar2.f1646e = i10;
            int i11 = iArr[i9];
            aVar2.f1647f = i11;
            aVar.f1636d = i6;
            aVar.f1637e = i8;
            aVar.f1638f = i10;
            aVar.f1639g = i11;
            aVar.e(aVar2);
            i3++;
            i2 = i9 + 1;
        }
        aVar.f1640h = this.f1436f;
        aVar.k = this.f1437g;
        aVar.v = this.f1438h;
        aVar.f1641i = true;
        aVar.l = this.f1439i;
        aVar.m = this.j;
        aVar.n = this.k;
        aVar.o = this.l;
        aVar.p = this.m;
        aVar.q = this.n;
        aVar.r = this.o;
        aVar.w(1);
        return aVar;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeIntArray(this.f1432b);
        parcel.writeStringList(this.f1433c);
        parcel.writeIntArray(this.f1434d);
        parcel.writeIntArray(this.f1435e);
        parcel.writeInt(this.f1436f);
        parcel.writeString(this.f1437g);
        parcel.writeInt(this.f1438h);
        parcel.writeInt(this.f1439i);
        TextUtils.writeToParcel(this.j, parcel, 0);
        parcel.writeInt(this.k);
        TextUtils.writeToParcel(this.l, parcel, 0);
        parcel.writeStringList(this.m);
        parcel.writeStringList(this.n);
        parcel.writeInt(this.o ? 1 : 0);
    }

    public b(Parcel parcel) {
        this.f1432b = parcel.createIntArray();
        this.f1433c = parcel.createStringArrayList();
        this.f1434d = parcel.createIntArray();
        this.f1435e = parcel.createIntArray();
        this.f1436f = parcel.readInt();
        this.f1437g = parcel.readString();
        this.f1438h = parcel.readInt();
        this.f1439i = parcel.readInt();
        this.j = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.k = parcel.readInt();
        this.l = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.m = parcel.createStringArrayList();
        this.n = parcel.createStringArrayList();
        this.o = parcel.readInt() != 0;
    }
}
