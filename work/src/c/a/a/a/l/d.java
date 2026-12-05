package c.a.a.a.l;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: compiled from: MPPointF.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends e.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static e<d> f3856d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Parcelable.Creator<d> f3857e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f3858f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f3859g;

    /* JADX INFO: compiled from: MPPointF.java */
    static class a implements Parcelable.Creator<d> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public d createFromParcel(Parcel parcel) {
            d dVar = new d(0.0f, 0.0f);
            dVar.e(parcel);
            return dVar;
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public d[] newArray(int i2) {
            return new d[i2];
        }
    }

    static {
        e<d> eVarA = e.a(32, new d(0.0f, 0.0f));
        f3856d = eVarA;
        eVarA.g(0.5f);
        f3857e = new a();
    }

    public d() {
    }

    public static d b() {
        return (d) f3856d.b();
    }

    public static d c(float f2, float f3) {
        d dVar = (d) f3856d.b();
        dVar.f3858f = f2;
        dVar.f3859g = f3;
        return dVar;
    }

    public static d d(d dVar) {
        d dVar2 = (d) f3856d.b();
        dVar2.f3858f = dVar.f3858f;
        dVar2.f3859g = dVar.f3859g;
        return dVar2;
    }

    public static void f(d dVar) {
        f3856d.c(dVar);
    }

    @Override // c.a.a.a.l.e.a
    protected e.a a() {
        return new d(0.0f, 0.0f);
    }

    public void e(Parcel parcel) {
        this.f3858f = parcel.readFloat();
        this.f3859g = parcel.readFloat();
    }

    public d(float f2, float f3) {
        this.f3858f = f2;
        this.f3859g = f3;
    }
}
