package androidx.core.app;

import android.app.PendingIntent;
import androidx.core.graphics.drawable.IconCompat;

/* JADX INFO: loaded from: classes.dex */
public class RemoteActionCompatParcelizer {
    public static RemoteActionCompat read(androidx.versionedparcelable.a aVar) {
        RemoteActionCompat remoteActionCompat = new RemoteActionCompat();
        remoteActionCompat.f1063a = (IconCompat) aVar.v(remoteActionCompat.f1063a, 1);
        remoteActionCompat.f1064b = aVar.l(remoteActionCompat.f1064b, 2);
        remoteActionCompat.f1065c = aVar.l(remoteActionCompat.f1065c, 3);
        remoteActionCompat.f1066d = (PendingIntent) aVar.r(remoteActionCompat.f1066d, 4);
        remoteActionCompat.f1067e = aVar.h(remoteActionCompat.f1067e, 5);
        remoteActionCompat.f1068f = aVar.h(remoteActionCompat.f1068f, 6);
        return remoteActionCompat;
    }

    public static void write(RemoteActionCompat remoteActionCompat, androidx.versionedparcelable.a aVar) {
        aVar.x(false, false);
        aVar.M(remoteActionCompat.f1063a, 1);
        aVar.D(remoteActionCompat.f1064b, 2);
        aVar.D(remoteActionCompat.f1065c, 3);
        aVar.H(remoteActionCompat.f1066d, 4);
        aVar.z(remoteActionCompat.f1067e, 5);
        aVar.z(remoteActionCompat.f1068f, 6);
    }
}
