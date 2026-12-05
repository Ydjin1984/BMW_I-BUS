package android.support.v4.media;

import android.os.Bundle;
import android.support.v4.media.session.MediaSessionCompat;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
class MediaBrowserCompat$CustomActionResultReceiver extends a.a.a.a.b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Bundle f8e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final a f9f;

    @Override // a.a.a.a.b
    protected void j(int i2, Bundle bundle) {
        if (this.f9f == null) {
            return;
        }
        MediaSessionCompat.a(bundle);
        if (i2 == -1 || i2 == 0 || i2 == 1) {
            throw null;
        }
        Log.w("MediaBrowserCompat", "Unknown result code: " + i2 + " (extras=" + this.f8e + ", resultData=" + bundle + ")");
    }
}
