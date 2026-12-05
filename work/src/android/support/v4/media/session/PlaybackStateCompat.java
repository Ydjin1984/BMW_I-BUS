package android.support.v4.media.session;

import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class PlaybackStateCompat implements Parcelable {
    public static final Parcelable.Creator<PlaybackStateCompat> CREATOR = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final int f53b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final long f54c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final long f55d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final float f56e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final long f57f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final int f58g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final CharSequence f59h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final long f60i;
    List<CustomAction> j;
    final long k;
    final Bundle l;
    private Object m;

    static class a implements Parcelable.Creator<PlaybackStateCompat> {
        a() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public PlaybackStateCompat createFromParcel(Parcel parcel) {
            return new PlaybackStateCompat(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public PlaybackStateCompat[] newArray(int i2) {
            return new PlaybackStateCompat[i2];
        }
    }

    PlaybackStateCompat(int i2, long j, long j2, float f2, long j3, int i3, CharSequence charSequence, long j4, List<CustomAction> list, long j5, Bundle bundle) {
        this.f53b = i2;
        this.f54c = j;
        this.f55d = j2;
        this.f56e = f2;
        this.f57f = j3;
        this.f58g = i3;
        this.f59h = charSequence;
        this.f60i = j4;
        this.j = new ArrayList(list);
        this.k = j5;
        this.l = bundle;
    }

    public static PlaybackStateCompat j(Object obj) {
        ArrayList arrayList;
        if (obj == null || Build.VERSION.SDK_INT < 21) {
            return null;
        }
        List<Object> listD = g.d(obj);
        if (listD != null) {
            ArrayList arrayList2 = new ArrayList(listD.size());
            Iterator<Object> it = listD.iterator();
            while (it.hasNext()) {
                arrayList2.add(CustomAction.j(it.next()));
            }
            arrayList = arrayList2;
        } else {
            arrayList = null;
        }
        PlaybackStateCompat playbackStateCompat = new PlaybackStateCompat(g.i(obj), g.h(obj), g.c(obj), g.g(obj), g.a(obj), 0, g.e(obj), g.f(obj), arrayList, g.b(obj), Build.VERSION.SDK_INT >= 22 ? h.a(obj) : null);
        playbackStateCompat.m = obj;
        return playbackStateCompat;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String toString() {
        return "PlaybackState {state=" + this.f53b + ", position=" + this.f54c + ", buffered position=" + this.f55d + ", speed=" + this.f56e + ", updated=" + this.f60i + ", actions=" + this.f57f + ", error code=" + this.f58g + ", error message=" + this.f59h + ", custom actions=" + this.j + ", active item id=" + this.k + "}";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i2) {
        parcel.writeInt(this.f53b);
        parcel.writeLong(this.f54c);
        parcel.writeFloat(this.f56e);
        parcel.writeLong(this.f60i);
        parcel.writeLong(this.f55d);
        parcel.writeLong(this.f57f);
        TextUtils.writeToParcel(this.f59h, parcel, i2);
        parcel.writeTypedList(this.j);
        parcel.writeLong(this.k);
        parcel.writeBundle(this.l);
        parcel.writeInt(this.f58g);
    }

    public static final class CustomAction implements Parcelable {
        public static final Parcelable.Creator<CustomAction> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f61b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final CharSequence f62c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final int f63d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final Bundle f64e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private Object f65f;

        static class a implements Parcelable.Creator<CustomAction> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public CustomAction createFromParcel(Parcel parcel) {
                return new CustomAction(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public CustomAction[] newArray(int i2) {
                return new CustomAction[i2];
            }
        }

        CustomAction(String str, CharSequence charSequence, int i2, Bundle bundle) {
            this.f61b = str;
            this.f62c = charSequence;
            this.f63d = i2;
            this.f64e = bundle;
        }

        public static CustomAction j(Object obj) {
            if (obj == null || Build.VERSION.SDK_INT < 21) {
                return null;
            }
            CustomAction customAction = new CustomAction(g.a.a(obj), g.a.d(obj), g.a.c(obj), g.a.b(obj));
            customAction.f65f = obj;
            return customAction;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String toString() {
            return "Action:mName='" + ((Object) this.f62c) + ", mIcon=" + this.f63d + ", mExtras=" + this.f64e;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            parcel.writeString(this.f61b);
            TextUtils.writeToParcel(this.f62c, parcel, i2);
            parcel.writeInt(this.f63d);
            parcel.writeBundle(this.f64e);
        }

        CustomAction(Parcel parcel) {
            this.f61b = parcel.readString();
            this.f62c = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.f63d = parcel.readInt();
            this.f64e = parcel.readBundle(MediaSessionCompat.class.getClassLoader());
        }
    }

    PlaybackStateCompat(Parcel parcel) {
        this.f53b = parcel.readInt();
        this.f54c = parcel.readLong();
        this.f56e = parcel.readFloat();
        this.f60i = parcel.readLong();
        this.f55d = parcel.readLong();
        this.f57f = parcel.readLong();
        this.f59h = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.j = parcel.createTypedArrayList(CustomAction.CREATOR);
        this.k = parcel.readLong();
        this.l = parcel.readBundle(MediaSessionCompat.class.getClassLoader());
        this.f58g = parcel.readInt();
    }
}
