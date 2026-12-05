package android.support.v4.media;

import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.media.session.MediaSessionCompat;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class MediaDescriptionCompat implements Parcelable {
    public static final Parcelable.Creator<MediaDescriptionCompat> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f12b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final CharSequence f13c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final CharSequence f14d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final CharSequence f15e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Bitmap f16f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Uri f17g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Bundle f18h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Uri f19i;
    private Object j;

    static class a implements Parcelable.Creator<MediaDescriptionCompat> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public MediaDescriptionCompat createFromParcel(Parcel parcel) {
            return Build.VERSION.SDK_INT < 21 ? new MediaDescriptionCompat(parcel) : MediaDescriptionCompat.j(android.support.v4.media.b.a(parcel));
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public MediaDescriptionCompat[] newArray(int i2) {
            return new MediaDescriptionCompat[i2];
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f20a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private CharSequence f21b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private CharSequence f22c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private CharSequence f23d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private Bitmap f24e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private Uri f25f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private Bundle f26g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private Uri f27h;

        public MediaDescriptionCompat a() {
            return new MediaDescriptionCompat(this.f20a, this.f21b, this.f22c, this.f23d, this.f24e, this.f25f, this.f26g, this.f27h);
        }

        public b b(CharSequence charSequence) {
            this.f23d = charSequence;
            return this;
        }

        public b c(Bundle bundle) {
            this.f26g = bundle;
            return this;
        }

        public b d(Bitmap bitmap) {
            this.f24e = bitmap;
            return this;
        }

        public b e(Uri uri) {
            this.f25f = uri;
            return this;
        }

        public b f(String str) {
            this.f20a = str;
            return this;
        }

        public b g(Uri uri) {
            this.f27h = uri;
            return this;
        }

        public b h(CharSequence charSequence) {
            this.f22c = charSequence;
            return this;
        }

        public b i(CharSequence charSequence) {
            this.f21b = charSequence;
            return this;
        }
    }

    MediaDescriptionCompat(String str, CharSequence charSequence, CharSequence charSequence2, CharSequence charSequence3, Bitmap bitmap, Uri uri, Bundle bundle, Uri uri2) {
        this.f12b = str;
        this.f13c = charSequence;
        this.f14d = charSequence2;
        this.f15e = charSequence3;
        this.f16f = bitmap;
        this.f17g = uri;
        this.f18h = bundle;
        this.f19i = uri2;
    }

    public static MediaDescriptionCompat j(Object obj) {
        int i2;
        Uri uri;
        Bundle bundle = null;
        if (obj == null || (i2 = Build.VERSION.SDK_INT) < 21) {
            return null;
        }
        b bVar = new b();
        bVar.f(android.support.v4.media.b.f(obj));
        bVar.i(android.support.v4.media.b.h(obj));
        bVar.h(android.support.v4.media.b.g(obj));
        bVar.b(android.support.v4.media.b.b(obj));
        bVar.d(android.support.v4.media.b.d(obj));
        bVar.e(android.support.v4.media.b.e(obj));
        Bundle bundleC = android.support.v4.media.b.c(obj);
        if (bundleC != null) {
            MediaSessionCompat.a(bundleC);
            uri = (Uri) bundleC.getParcelable("android.support.v4.media.description.MEDIA_URI");
        } else {
            uri = null;
        }
        if (uri == null) {
            bundle = bundleC;
        } else if (!bundleC.containsKey("android.support.v4.media.description.NULL_BUNDLE_FLAG") || bundleC.size() != 2) {
            bundleC.remove("android.support.v4.media.description.MEDIA_URI");
            bundleC.remove("android.support.v4.media.description.NULL_BUNDLE_FLAG");
            bundle = bundleC;
        }
        bVar.c(bundle);
        if (uri != null) {
            bVar.g(uri);
        } else if (i2 >= 23) {
            bVar.g(c.a(obj));
        }
        MediaDescriptionCompat mediaDescriptionCompatA = bVar.a();
        mediaDescriptionCompatA.j = obj;
        return mediaDescriptionCompatA;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Object k() {
        int i2;
        Object obj = this.j;
        if (obj != null || (i2 = Build.VERSION.SDK_INT) < 21) {
            return obj;
        }
        Object objB = android.support.v4.media.b.a.b();
        android.support.v4.media.b.a.g(objB, this.f12b);
        android.support.v4.media.b.a.i(objB, this.f13c);
        android.support.v4.media.b.a.h(objB, this.f14d);
        android.support.v4.media.b.a.c(objB, this.f15e);
        android.support.v4.media.b.a.e(objB, this.f16f);
        android.support.v4.media.b.a.f(objB, this.f17g);
        Bundle bundle = this.f18h;
        if (i2 < 23 && this.f19i != null) {
            if (bundle == null) {
                bundle = new Bundle();
                bundle.putBoolean("android.support.v4.media.description.NULL_BUNDLE_FLAG", true);
            }
            bundle.putParcelable("android.support.v4.media.description.MEDIA_URI", this.f19i);
        }
        android.support.v4.media.b.a.d(objB, bundle);
        if (i2 >= 23) {
            c.a.a(objB, this.f19i);
        }
        Object objA = android.support.v4.media.b.a.a(objB);
        this.j = objA;
        return objA;
    }

    public String toString() {
        return ((Object) this.f13c) + ", " + ((Object) this.f14d) + ", " + ((Object) this.f15e);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        if (Build.VERSION.SDK_INT >= 21) {
            android.support.v4.media.b.i(k(), parcel, i2);
            return;
        }
        parcel.writeString(this.f12b);
        TextUtils.writeToParcel(this.f13c, parcel, i2);
        TextUtils.writeToParcel(this.f14d, parcel, i2);
        TextUtils.writeToParcel(this.f15e, parcel, i2);
        parcel.writeParcelable(this.f16f, i2);
        parcel.writeParcelable(this.f17g, i2);
        parcel.writeBundle(this.f18h);
        parcel.writeParcelable(this.f19i, i2);
    }

    MediaDescriptionCompat(Parcel parcel) {
        this.f12b = parcel.readString();
        this.f13c = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.f14d = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.f15e = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        ClassLoader classLoader = MediaDescriptionCompat.class.getClassLoader();
        this.f16f = (Bitmap) parcel.readParcelable(classLoader);
        this.f17g = (Uri) parcel.readParcelable(classLoader);
        this.f18h = parcel.readBundle(classLoader);
        this.f19i = (Uri) parcel.readParcelable(classLoader);
    }
}
