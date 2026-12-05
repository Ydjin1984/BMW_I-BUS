package a.a.a.a;

import android.annotation.SuppressLint;
import android.os.Bundle;
import android.os.Handler;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: compiled from: ResultReceiver.java */
/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"BanParcelableUsage"})
public class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final boolean f1b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final Handler f2c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    a.a.a.a.a f3d;

    /* JADX INFO: compiled from: ResultReceiver.java */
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

    /* JADX INFO: renamed from: a.a.a.a.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ResultReceiver.java */
    class BinderC0002b extends a.a.a.a.a.AbstractBinderC0000a {
        BinderC0002b() {
        }

        @Override // a.a.a.a.a
        public void u(int i2, Bundle bundle) {
            b bVar = b.this;
            Handler handler = bVar.f2c;
            if (handler != null) {
                handler.post(bVar.new c(i2, bundle));
            } else {
                bVar.j(i2, bundle);
            }
        }
    }

    /* JADX INFO: compiled from: ResultReceiver.java */
    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final int f5b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final Bundle f6c;

        c(int i2, Bundle bundle) {
            this.f5b = i2;
            this.f6c = bundle;
        }

        @Override // java.lang.Runnable
        public void run() {
            b.this.j(this.f5b, this.f6c);
        }
    }

    b(Parcel parcel) {
        this.f3d = a.a.a.a.a.AbstractBinderC0000a.w(parcel.readStrongBinder());
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    protected void j(int i2, Bundle bundle) {
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        synchronized (this) {
            if (this.f3d == null) {
                this.f3d = new BinderC0002b();
            }
            parcel.writeStrongBinder(this.f3d.asBinder());
        }
    }
}
