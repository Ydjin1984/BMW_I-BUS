package android.support.v4.media.session;

import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.support.v4.media.MediaMetadataCompat;
import java.lang.ref.WeakReference;
import java.util.List;

/* JADX INFO: compiled from: MediaControllerCompat.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class c implements IBinder.DeathRecipient {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final Object f67a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    a f68b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    android.support.v4.media.session.a f69c;

    /* JADX INFO: compiled from: MediaControllerCompat.java */
    private class a extends Handler {
    }

    /* JADX INFO: compiled from: MediaControllerCompat.java */
    private static class b implements e.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference<c> f70a;

        b(c cVar) {
            this.f70a = new WeakReference<>(cVar);
        }

        @Override // android.support.v4.media.session.e.a
        public void a(List<?> list) {
            c cVar = this.f70a.get();
            if (cVar != null) {
                cVar.e(MediaSessionCompat.QueueItem.k(list));
            }
        }

        @Override // android.support.v4.media.session.e.a
        public void b(CharSequence charSequence) {
            c cVar = this.f70a.get();
            if (cVar != null) {
                cVar.f(charSequence);
            }
        }

        @Override // android.support.v4.media.session.e.a
        public void c() {
            c cVar = this.f70a.get();
            if (cVar != null) {
                cVar.g();
            }
        }

        @Override // android.support.v4.media.session.e.a
        public void d(Bundle bundle) {
            c cVar = this.f70a.get();
            if (cVar != null) {
                cVar.b(bundle);
            }
        }

        @Override // android.support.v4.media.session.e.a
        public void e(Object obj) {
            c cVar = this.f70a.get();
            if (cVar == null || cVar.f69c != null) {
                return;
            }
            cVar.d(PlaybackStateCompat.j(obj));
        }

        @Override // android.support.v4.media.session.e.a
        public void f(Object obj) {
            c cVar = this.f70a.get();
            if (cVar != null) {
                cVar.c(MediaMetadataCompat.j(obj));
            }
        }

        @Override // android.support.v4.media.session.e.a
        public void g(int i2, int i3, int i4, int i5, int i6) {
            c cVar = this.f70a.get();
            if (cVar != null) {
                cVar.a(new d(i2, i3, i4, i5, i6));
            }
        }

        @Override // android.support.v4.media.session.e.a
        public void h(String str, Bundle bundle) {
            c cVar = this.f70a.get();
            if (cVar != null) {
                if (cVar.f69c == null || Build.VERSION.SDK_INT >= 23) {
                    cVar.h(str, bundle);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: android.support.v4.media.session.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: MediaControllerCompat.java */
    static class BinderC0005c extends android.support.v4.media.session.a.AbstractBinderC0003a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference<c> f71a;

        BinderC0005c(c cVar) {
            this.f71a = new WeakReference<>(cVar);
        }

        public void a(List<MediaSessionCompat.QueueItem> list) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(5, list, null);
            }
        }

        public void b(CharSequence charSequence) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(6, charSequence, null);
            }
        }

        public void c() {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(8, null, null);
            }
        }

        public void d(Bundle bundle) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(7, bundle, null);
            }
        }

        @Override // android.support.v4.media.session.a
        public void f(boolean z) {
        }

        public void j(MediaMetadataCompat mediaMetadataCompat) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(3, mediaMetadataCompat, null);
            }
        }

        @Override // android.support.v4.media.session.a
        public void l(int i2) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(9, Integer.valueOf(i2), null);
            }
        }

        @Override // android.support.v4.media.session.a
        public void n(boolean z) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(11, Boolean.valueOf(z), null);
            }
        }

        @Override // android.support.v4.media.session.a
        public void p(int i2) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(12, Integer.valueOf(i2), null);
            }
        }

        @Override // android.support.v4.media.session.a
        public void q() {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(13, null, null);
            }
        }

        @Override // android.support.v4.media.session.a
        public void r(PlaybackStateCompat playbackStateCompat) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(2, playbackStateCompat, null);
            }
        }

        @Override // android.support.v4.media.session.a
        public void s(String str, Bundle bundle) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(1, str, bundle);
            }
        }

        public void v(ParcelableVolumeInfo parcelableVolumeInfo) {
            c cVar = this.f71a.get();
            if (cVar != null) {
                cVar.i(4, parcelableVolumeInfo != null ? new d(parcelableVolumeInfo.f48b, parcelableVolumeInfo.f49c, parcelableVolumeInfo.f50d, parcelableVolumeInfo.f51e, parcelableVolumeInfo.f52f) : null, null);
            }
        }
    }

    public c() {
        if (Build.VERSION.SDK_INT >= 21) {
            this.f67a = e.a(new b(this));
            return;
        }
        BinderC0005c binderC0005c = new BinderC0005c(this);
        this.f69c = binderC0005c;
        this.f67a = binderC0005c;
    }

    public void a(d dVar) {
    }

    public void b(Bundle bundle) {
    }

    @Override // android.os.IBinder.DeathRecipient
    public void binderDied() {
        i(8, null, null);
    }

    public void c(MediaMetadataCompat mediaMetadataCompat) {
    }

    public void d(PlaybackStateCompat playbackStateCompat) {
    }

    public void e(List<MediaSessionCompat.QueueItem> list) {
    }

    public void f(CharSequence charSequence) {
    }

    public void g() {
    }

    public void h(String str, Bundle bundle) {
    }

    void i(int i2, Object obj, Bundle bundle) {
        if (this.f68b != null) {
            throw null;
        }
    }
}
