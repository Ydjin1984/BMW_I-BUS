package com.e39.ak.e39ibus.app.f3;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: compiled from: ICarService.java */
/* JADX INFO: loaded from: classes.dex */
public interface d extends IInterface {

    /* JADX INFO: compiled from: ICarService.java */
    public static abstract class a extends Binder implements d {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f3.d$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: ICarService.java */
        private static class C0109a implements d {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private IBinder f5117a;

            C0109a(IBinder iBinder) {
                this.f5117a = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.f5117a;
            }

            @Override // com.e39.ak.e39ibus.app.f3.d
            public boolean e(String str) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("android.microntek.ICarService");
                    parcelObtain.writeString(str);
                    this.f5117a.transact(8, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    boolean z = parcelObtain2.readInt() != 0;
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    return z;
                } catch (Throwable unused) {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    return false;
                }
            }

            @Override // com.e39.ak.e39ibus.app.f3.d
            public int g(String str) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("android.microntek.ICarService");
                    parcelObtain.writeString(str);
                    this.f5117a.transact(17, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.e39.ak.e39ibus.app.f3.d
            public void k(c cVar) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("android.microntek.ICarService");
                    parcelObtain.writeStrongBinder(cVar != null ? cVar.asBinder() : null);
                    this.f5117a.transact(15, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.e39.ak.e39ibus.app.f3.d
            public String m(String str) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("android.microntek.ICarService");
                    parcelObtain.writeString(str);
                    this.f5117a.transact(18, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.e39.ak.e39ibus.app.f3.d
            public String o(String str) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("android.microntek.ICarService");
                    parcelObtain.writeString(str);
                    this.f5117a.transact(11, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public static d w(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("android.microntek.ICarService");
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof d)) ? new C0109a(iBinder) : (d) iInterfaceQueryLocalInterface;
        }
    }

    boolean e(String str);

    int g(String str);

    void k(c cVar);

    String m(String str);

    String o(String str);
}
