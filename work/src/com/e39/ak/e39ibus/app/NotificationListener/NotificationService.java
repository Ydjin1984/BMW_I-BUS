package com.e39.ak.e39ibus.app.NotificationListener;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.Icon;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RemoteViews;
import android.widget.TextView;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.j2.e;
import com.e39.ak.e39ibus.app.o1;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class NotificationService extends NotificationListenerService {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f4459b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static String f4460c = "";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static int f4461d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    Context f4462e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    Bitmap f4463f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    Float f4464g = Float.valueOf(0.0f);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    String f4465h = "";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    Icon f4466i = null;
    byte[] j = new byte[1];
    ArrayList<String> k = new ArrayList<>();
    long l = 0;
    MediaSessionManager m;
    MediaController n;

    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ StatusBarNotification f4467b;

        a(StatusBarNotification statusBarNotification) {
            this.f4467b = statusBarNotification;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                try {
                    if (MainActivity.J) {
                        String packageName = this.f4467b.getPackageName();
                        if (packageName.equals("com.amazon.mp3")) {
                            Bundle bundle = this.f4467b.getNotification().extras;
                            if (bundle.getString("android.title") != null && bundle.get("android.text") != null) {
                                Intent intent = new Intent("com.amazon.mp3.metachanged");
                                intent.putExtra("com.amazon.mp3.artist", bundle.getString("android.text"));
                                intent.putExtra("com.amazon.mp3.track", bundle.getString("android.title"));
                                NotificationService.this.f4462e.sendBroadcast(intent);
                            }
                        }
                        if ((packageName.equals("com.google.android.apps.maps") || packageName.equals("com.generalmagic.magicearth") || packageName.contains("com.sygic") || packageName.equals("com.here.app.maps")) && PreferenceManager.getDefaultSharedPreferences(NotificationService.this.getApplicationContext()).getBoolean(NotificationService.this.getApplicationContext().getResources().getString(R.string.Key_NavigationIKEInfo), false)) {
                            if (e.e0 && o1.e1) {
                                return;
                            }
                            String strA = "";
                            Bundle bundle2 = this.f4467b.getNotification().extras;
                            byte b2 = -1;
                            switch (packageName.hashCode()) {
                                case -967585181:
                                    if (packageName.equals("com.sygic.aura")) {
                                        b2 = 2;
                                    }
                                    break;
                                case 40719148:
                                    if (packageName.equals("com.google.android.apps.maps")) {
                                        b2 = 0;
                                    }
                                    break;
                                case 76795791:
                                    if (packageName.equals("com.sygic.incar")) {
                                        b2 = 3;
                                    }
                                    break;
                                case 1047674137:
                                    if (packageName.equals("com.generalmagic.magicearth")) {
                                        b2 = 1;
                                    }
                                    break;
                                case 1552582869:
                                    if (packageName.equals("com.here.app.maps")) {
                                        b2 = 4;
                                    }
                                    break;
                            }
                            if (b2 != 0) {
                                if (b2 != 1) {
                                    if (b2 == 2 || b2 == 3) {
                                        try {
                                            strA = NotificationService.this.d(this.f4467b);
                                            if (!strA.isEmpty()) {
                                                strA = NotificationService.this.c(strA);
                                            }
                                        } catch (Exception e2) {
                                            e2.printStackTrace();
                                        }
                                    } else if (b2 == 4 && bundle2.getString("android.text") != null && bundle2.getString("android.title") != null) {
                                        strA = NotificationService.this.c(bundle2.getString("android.title"));
                                        if (!strA.equals("")) {
                                            strA = bundle2.getString("android.text");
                                        }
                                    }
                                } else if (bundle2.getString("android.text") != null) {
                                    strA = bundle2.getString("android.text");
                                }
                            } else if (bundle2.getString("android.title") == null) {
                                strA = NotificationService.this.d(this.f4467b);
                                if (!strA.isEmpty()) {
                                    strA = NotificationService.this.c(strA);
                                }
                            } else if (Build.VERSION.SDK_INT < 20) {
                                "";
                                if (this.f4467b.getNotification().tickerText != null) {
                                    this.f4467b.getNotification().tickerText.toString();
                                }
                                "";
                                if (bundle2.getString("android.title") != null) {
                                    strA = bundle2.getString("android.title").replace("–", "").replace(" ", "");
                                }
                                strA = NotificationService.this.c(strA);
                            } else if (this.f4467b.getNotification().getGroup() == null) {
                                "";
                                if (this.f4467b.getNotification().tickerText != null) {
                                    this.f4467b.getNotification().tickerText.toString();
                                }
                                "";
                                if (bundle2.getString("android.title") != null) {
                                    strA = bundle2.getString("android.title").replace("–", "").replace(" ", "");
                                }
                                strA = NotificationService.this.c(strA);
                            } else if (this.f4467b.getNotification().getGroup().equals("navigation_status_notification_group")) {
                                if (bundle2.getString("android.title") != null) {
                                    strA = bundle2.getString("android.title").replace("–", "").replace(" ", "");
                                }
                                strA = NotificationService.this.c(strA);
                            }
                            if (strA.equals("")) {
                                return;
                            }
                            Log.i("Package", packageName);
                            Log.i("Title", strA);
                            NotificationService.f4459b = true;
                            if (strA.length() <= 20) {
                                o1.b(strA);
                            } else if (packageName.equals("com.google.android.apps.maps") || packageName.equals("com.here.app.maps") || packageName.contains("com.sygic")) {
                                o1.b(strA.substring(0, 20));
                            } else if (!NotificationService.f4460c.equals(strA)) {
                                NotificationService.a(strA);
                            }
                            NotificationService.f4460c = strA;
                        }
                    }
                } catch (Error e3) {
                    e = e3;
                    e.printStackTrace();
                }
            } catch (Exception e4) {
                e = e4;
                e.printStackTrace();
            }
        }
    }

    class b extends MediaController.Callback {
        b() {
        }

        @Override // android.media.session.MediaController.Callback
        public void onAudioInfoChanged(MediaController.PlaybackInfo playbackInfo) {
            super.onAudioInfoChanged(playbackInfo);
        }

        @Override // android.media.session.MediaController.Callback
        public void onExtrasChanged(Bundle bundle) {
            super.onExtrasChanged(bundle);
        }

        @Override // android.media.session.MediaController.Callback
        public void onMetadataChanged(MediaMetadata mediaMetadata) {
            super.onMetadataChanged(mediaMetadata);
            if (mediaMetadata != null) {
                try {
                    if (mediaMetadata.containsKey("android.media.metadata.ARTIST") && mediaMetadata.containsKey("android.media.metadata.TITLE")) {
                        Intent intent = new Intent("com.android.music.playstatechanged");
                        intent.putExtra("track", mediaMetadata.getString("android.media.metadata.TITLE"));
                        intent.putExtra("artist", mediaMetadata.getString("android.media.metadata.ARTIST"));
                        intent.putExtra("playing", true);
                        NotificationService.this.f4462e.sendBroadcast(intent);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        @Override // android.media.session.MediaController.Callback
        public void onPlaybackStateChanged(PlaybackState playbackState) {
            super.onPlaybackStateChanged(playbackState);
        }

        @Override // android.media.session.MediaController.Callback
        public void onQueueChanged(List<MediaSession.QueueItem> list) {
            super.onQueueChanged(list);
        }

        @Override // android.media.session.MediaController.Callback
        public void onQueueTitleChanged(CharSequence charSequence) {
            super.onQueueTitleChanged(charSequence);
        }

        @Override // android.media.session.MediaController.Callback
        public void onSessionDestroyed() {
            super.onSessionDestroyed();
        }

        @Override // android.media.session.MediaController.Callback
        public void onSessionEvent(String str, Bundle bundle) {
            super.onSessionEvent(str, bundle);
        }
    }

    static void a(String str) {
        int i2 = f4461d;
        for (int i3 = 0; i3 < str.length() - 19 && f4461d == i2; i3++) {
            o1.b(str.substring(i3, i3 + 20));
            if (i3 == 0) {
                try {
                    Thread.sleep(o1.T + 500);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
            } else {
                try {
                    Thread.sleep(o1.T);
                } catch (InterruptedException e3) {
                    e3.printStackTrace();
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String c(String str) {
        String[] strArrSplit = str.split(" ");
        String strA = "km";
        String strA2 = "";
        float f2 = 0.0f;
        float f3 = 0.0f;
        for (int i2 = 0; i2 < strArrSplit.length; i2++) {
            if (strArrSplit[i2].length() > 0) {
                strA2 = strA2 + strArrSplit[i2] + " ";
            }
            if (i2 == 0) {
                String strReplace = strArrSplit[i2].replaceAll("[^\\\\d,.]", "").replace(",", ".");
                if (strReplace.length() > 0) {
                    try {
                        f2 = Float.parseFloat(strReplace);
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                    String str2 = strArrSplit[i2];
                    if (str2.contains("m")) {
                        strA = "m";
                        f3 = f2;
                    }
                    if (str2.contains("km")) {
                        strA = "km";
                        f3 = f2 * 1000.0f;
                    }
                    if (str2.contains("ft")) {
                        strA = "ft";
                        f3 = f2;
                    }
                    if (str2.contains("mi")) {
                        strA = "mi";
                        f3 = f2 * 5280.0f;
                    }
                    if (str2.contains("yd")) {
                        strA = "yd";
                        f3 = 3.0f * f2;
                    }
                }
            }
        }
        if (strA.equals("m") || strA.equals("km")) {
            int i3 = o1.S;
            if (i3 >= 50) {
                float f4 = (i3 * i3) / 13.0f;
                if ((!strA.equals("m") || f2 > f4) && (!strA.equals("km") || f2 > f4 / 1000.0f)) {
                    strA2 = "";
                }
            } else if ((!strA.equals("m") || f2 > 250.0f) && (!strA.equals("km") || f2 > 0.25d)) {
                strA2 = "";
            }
        } else {
            int i4 = o1.S;
            if (i4 >= 40) {
                float f5 = (i4 * i4) / 8000.0f;
                if ((!strA.equals("ft") || f2 > 5280.0f * f5) && ((!strA.equals("mi") || f2 > f5) && (!strA.equals("yd") || f2 > f5 * 3.0f))) {
                    strA2 = "";
                }
            } else if ((!strA.equals("ft") || f2 > 1000.0f) && ((!strA.equals("mi") || f2 > 0.2d) && (!strA.equals("yd") || f2 > 300.0f))) {
                strA2 = "";
            }
        }
        Log.i("navInfo", "model " + o1.q0 + " dist " + f3 + " title " + strA2);
        if (f3 == this.f4464g.floatValue() && System.currentTimeMillis() > this.l + 2000) {
            return "";
        }
        this.l = System.currentTimeMillis();
        if (f3 > this.f4464g.floatValue() && strA2.isEmpty()) {
            this.f4464g = Float.valueOf(f3);
            if (!o1.q0.equals("E46")) {
                return str;
            }
            i((int) f3);
            return "";
        }
        if (strA2.isEmpty() || !o1.q0.equals("E46")) {
            this.f4464g = Float.valueOf(f3);
            return strA2;
        }
        this.f4464g = Float.valueOf(f3);
        i((int) f3);
        return "";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public /* synthetic */ void g(ComponentName componentName, List list) {
        try {
            MediaController mediaControllerH = h(this.m.getActiveSessions(componentName));
            this.n = mediaControllerH;
            if (mediaControllerH != null) {
                mediaControllerH.getMetadata();
                this.n.registerCallback(new b());
            }
        } catch (Exception unused) {
        }
    }

    public String d(StatusBarNotification statusBarNotification) {
        try {
            RemoteViews remoteViews = statusBarNotification.getNotification().bigContentView;
            if (remoteViews == null) {
                remoteViews = statusBarNotification.getNotification().contentView;
            }
            if (remoteViews != null) {
                ViewGroup viewGroup = (ViewGroup) LayoutInflater.from(createPackageContext(statusBarNotification.getPackageName(), 3)).inflate(remoteViews.getLayoutId(), (ViewGroup) null, false);
                remoteViews.reapply(getApplicationContext(), viewGroup);
                return e(viewGroup);
            }
        } catch (Error | Exception e2) {
            e2.printStackTrace();
        }
        return "";
    }

    public String e(ViewGroup viewGroup) {
        String strA = "";
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if (childAt instanceof ViewGroup) {
                strA = strA + e((ViewGroup) childAt);
            } else if (!(childAt instanceof TextView)) {
                continue;
            } else {
                if (childAt.toString().contains("stopNavigation")) {
                    break;
                }
                strA = strA + ((TextView) childAt).getText().toString() + " ";
            }
        }
        return strA;
    }

    public MediaController h(List<MediaController> list) {
        for (int i2 = 0; i2 < list.size(); i2++) {
            MediaController mediaController = list.get(i2);
            if (mediaController != null && mediaController.getPlaybackState() != null && mediaController.getPlaybackState().getState() == 3) {
                return mediaController;
            }
        }
        if (list.size() > 0) {
            return list.get(0);
        }
        return null;
    }

    public void i(int i2) {
        int[] iArr = {59, 5, 128, 68, 0, 0, 0};
        if (i2 < 1000) {
            if (i2 < 100) {
                iArr[4] = 1;
                iArr[5] = Integer.parseInt(String.valueOf(i2), 16);
            } else {
                iArr[4] = 9;
                iArr[5] = Integer.parseInt(String.valueOf(i2 / 10), 16);
            }
            UsbService.w(o1.l0(iArr), false);
        }
    }

    void j() {
        if (Build.VERSION.SDK_INT >= 21) {
            this.m = (MediaSessionManager) this.f4462e.getSystemService("media_session");
            final ComponentName componentName = new ComponentName("com.e39.ak.e39ibus.app", "com.e39.ak.e39ibus.app.NotificationListener.NotificationService");
            this.m.addOnActiveSessionsChangedListener(new MediaSessionManager.OnActiveSessionsChangedListener() { // from class: com.e39.ak.e39ibus.app.NotificationListener.a
                @Override // android.media.session.MediaSessionManager.OnActiveSessionsChangedListener
                public final void onActiveSessionsChanged(List list) {
                    this.f4470a.g(componentName, list);
                }
            }, componentName);
        }
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        Context applicationContext = getApplicationContext();
        this.f4462e = applicationContext;
        if (PreferenceManager.getDefaultSharedPreferences(applicationContext).getBoolean(this.f4462e.getString(R.string.Key_MediaSession), false)) {
            try {
                j();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    @Override // android.service.notification.NotificationListenerService
    public void onNotificationPosted(StatusBarNotification statusBarNotification) {
        new Thread(new a(statusBarNotification)).start();
    }

    @Override // android.service.notification.NotificationListenerService
    public void onNotificationRemoved(StatusBarNotification statusBarNotification) {
    }
}
