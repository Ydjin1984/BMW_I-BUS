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
    public static String f4460c = d.a.a.a.a(3269055250952290597L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static int f4461d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    Context f4462e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    Bitmap f4463f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    Float f4464g = Float.valueOf(0.0f);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    String f4465h = d.a.a.a.a(3269057587414499621L);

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
                        if (packageName.equals(d.a.a.a.a(3269052274539954469L))) {
                            Bundle bundle = this.f4467b.getNotification().extras;
                            if (bundle.getString(d.a.a.a.a(3269052227295314213L)) != null && bundle.get(d.a.a.a.a(3269052149985902885L)) != null) {
                                Intent intent = new Intent(d.a.a.a.a(3269052111331197221L));
                                intent.putExtra(d.a.a.a.a(3269050878675583269L), bundle.getString(d.a.a.a.a(3269050801366171941L)));
                                intent.putExtra(d.a.a.a.a(3269050728351727909L), bundle.getString(d.a.a.a.a(3269050638157414693L)));
                                NotificationService.this.f4462e.sendBroadcast(intent);
                            }
                        }
                        if ((packageName.equals(d.a.a.a.a(3269050595207741733L)) || packageName.equals(d.a.a.a.a(3269050453473820965L)) || packageName.contains(d.a.a.a.a(3269051432726364453L)) || packageName.equals(d.a.a.a.a(3269051406956560677L))) && PreferenceManager.getDefaultSharedPreferences(NotificationService.this.getApplicationContext()).getBoolean(NotificationService.this.getApplicationContext().getResources().getString(R.string.Key_NavigationIKEInfo), false)) {
                            if (e.e0 && o1.e1) {
                                return;
                            }
                            String strA = d.a.a.a.a(3269051312467280165L);
                            Bundle bundle2 = this.f4467b.getNotification().extras;
                            byte b2 = -1;
                            switch (packageName.hashCode()) {
                                case -967585181:
                                    if (packageName.equals(d.a.a.a.a(3269051080539046181L))) {
                                        b2 = 2;
                                    }
                                    break;
                                case 40719148:
                                    if (packageName.equals(d.a.a.a.a(3269051308172312869L))) {
                                        b2 = 0;
                                    }
                                    break;
                                case 76795791:
                                    if (packageName.equals(d.a.a.a.a(3269050998934667557L))) {
                                        b2 = 3;
                                    }
                                    break;
                                case 1047674137:
                                    if (packageName.equals(d.a.a.a.a(3269051200798130469L))) {
                                        b2 = 1;
                                    }
                                    break;
                                case 1552582869:
                                    if (packageName.equals(d.a.a.a.a(3269050930215190821L))) {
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
                                    } else if (b2 == 4 && bundle2.getString(d.a.a.a.a(3269058880199655717L)) != null && bundle2.getString(d.a.a.a.a(3269058824365080869L)) != null) {
                                        strA = NotificationService.this.c(bundle2.getString(d.a.a.a.a(3269058747055669541L)));
                                        if (!strA.equals(d.a.a.a.a(3269058704105996581L))) {
                                            strA = bundle2.getString(d.a.a.a.a(3269058682631160101L));
                                        }
                                    }
                                } else if (bundle2.getString(d.a.a.a.a(3269058974688936229L)) != null) {
                                    strA = bundle2.getString(d.a.a.a.a(3269058918854361381L));
                                }
                            } else if (bundle2.getString(d.a.a.a.a(3269058566667043109L)) == null) {
                                strA = NotificationService.this.d(this.f4467b);
                                if (!strA.isEmpty()) {
                                    strA = NotificationService.this.c(strA);
                                }
                            } else if (Build.VERSION.SDK_INT < 20) {
                                d.a.a.a.a(3269059129307758885L);
                                if (this.f4467b.getNotification().tickerText != null) {
                                    this.f4467b.getNotification().tickerText.toString();
                                }
                                d.a.a.a.a(3269059125012791589L);
                                if (bundle2.getString(d.a.a.a.a(3269059137897693477L)) != null) {
                                    strA = bundle2.getString(d.a.a.a.a(3269059060588282149L)).replace(d.a.a.a.a(3269059017638609189L), d.a.a.a.a(3269058991868805413L)).replace(d.a.a.a.a(3269058987573838117L), d.a.a.a.a(3269058996163772709L));
                                }
                                strA = NotificationService.this.c(strA);
                            } else if (this.f4467b.getNotification().getGroup() == null) {
                                d.a.a.a.a(3269058489357631781L);
                                if (this.f4467b.getNotification().tickerText != null) {
                                    this.f4467b.getNotification().tickerText.toString();
                                }
                                d.a.a.a.a(3269058502242533669L);
                                if (bundle2.getString(d.a.a.a.a(3269058497947566373L)) != null) {
                                    strA = bundle2.getString(d.a.a.a.a(3269058420638155045L)).replace(d.a.a.a.a(3269058377688482085L), d.a.a.a.a(3269058351918678309L)).replace(d.a.a.a.a(3269058364803580197L), d.a.a.a.a(3269058339033776421L));
                                }
                                strA = NotificationService.this.c(strA);
                            } else if (this.f4467b.getNotification().getGroup().equals(d.a.a.a.a(3269058334738809125L))) {
                                if (bundle2.getString(d.a.a.a.a(3269058193004888357L)) != null) {
                                    strA = bundle2.getString(d.a.a.a.a(3269058115695477029L)).replace(d.a.a.a.a(3269059172257431845L), d.a.a.a.a(3269059146487628069L)).replace(d.a.a.a.a(3269059142192660773L), d.a.a.a.a(3269059150782595365L));
                                }
                                strA = NotificationService.this.c(strA);
                            }
                            if (strA.equals(d.a.a.a.a(3269058626796585253L))) {
                                return;
                            }
                            Log.i(d.a.a.a.a(3269058639681487141L), packageName);
                            Log.i(d.a.a.a.a(3269057505810120997L), strA);
                            NotificationService.f4459b = true;
                            if (strA.length() <= 20) {
                                o1.b(strA);
                            } else if (packageName.equals(d.a.a.a.a(3269057462860448037L)) || packageName.equals(d.a.a.a.a(3269057338306396453L)) || packageName.contains(d.a.a.a.a(3269057278176854309L))) {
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
                    if (mediaMetadata.containsKey(d.a.a.a.a(3269057218047312165L)) && mediaMetadata.containsKey(d.a.a.a.a(3269057106378162469L))) {
                        Intent intent = new Intent(d.a.a.a.a(3269058064155869477L));
                        intent.putExtra(d.a.a.a.a(3269057931011883301L), mediaMetadata.getString(d.a.a.a.a(3269057888062210341L)));
                        intent.putExtra(d.a.a.a.a(3269057780688027941L), mediaMetadata.getString(d.a.a.a.a(3269057733443387685L)));
                        intent.putExtra(d.a.a.a.a(3269057621774237989L), true);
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
        String[] strArrSplit = str.split(d.a.a.a.a(3269056960349274405L));
        String strA = d.a.a.a.a(3269056968939208997L);
        String strA2 = d.a.a.a.a(3269056956054307109L);
        float f2 = 0.0f;
        float f3 = 0.0f;
        for (int i2 = 0; i2 < strArrSplit.length; i2++) {
            if (strArrSplit[i2].length() > 0) {
                strA2 = strA2 + strArrSplit[i2] + d.a.a.a.a(3269056951759339813L);
            }
            if (i2 == 0) {
                String strReplace = strArrSplit[i2].replaceAll(d.a.a.a.a(3269056925989536037L), d.a.a.a.a(3269056891629797669L)).replace(d.a.a.a.a(3269056904514699557L), d.a.a.a.a(3269056878744895781L));
                if (strReplace.length() > 0) {
                    try {
                        f2 = Float.parseFloat(strReplace);
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                    String str2 = strArrSplit[i2];
                    if (str2.contains(d.a.a.a.a(3269056887334830373L))) {
                        strA = d.a.a.a.a(3269056861565026597L);
                        f3 = f2;
                    }
                    if (str2.contains(d.a.a.a.a(3269056870154961189L))) {
                        strA = d.a.a.a.a(3269056840090190117L);
                        f3 = f2 * 1000.0f;
                    }
                    if (str2.contains(d.a.a.a.a(3269056827205288229L))) {
                        strA = d.a.a.a.a(3269056831500255525L);
                        f3 = f2;
                    }
                    if (str2.contains(d.a.a.a.a(3269056818615353637L))) {
                        strA = d.a.a.a.a(3269056788550582565L);
                        f3 = f2 * 5280.0f;
                    }
                    if (str2.contains(d.a.a.a.a(3269056775665680677L))) {
                        strA = d.a.a.a.a(3269056779960647973L);
                        f3 = 3.0f * f2;
                    }
                }
            }
        }
        if (strA.equals(d.a.a.a.a(3269056767075746085L)) || strA.equals(d.a.a.a.a(3269056741305942309L))) {
            int i3 = o1.S;
            if (i3 >= 50) {
                float f4 = (i3 * i3) / 13.0f;
                if ((!strA.equals(d.a.a.a.a(3269056702651236645L)) || f2 > f4) && (!strA.equals(d.a.a.a.a(3269056711241171237L)) || f2 > f4 / 1000.0f)) {
                    strA2 = d.a.a.a.a(3269056698356269349L);
                }
            } else if ((!strA.equals(d.a.a.a.a(3269056745600909605L)) || f2 > 250.0f) && (!strA.equals(d.a.a.a.a(3269056719831105829L)) || f2 > 0.25d)) {
                strA2 = d.a.a.a.a(3269056706946203941L);
            }
        } else {
            int i4 = o1.S;
            if (i4 >= 40) {
                float f5 = (i4 * i4) / 8000.0f;
                if ((!strA.equals(d.a.a.a.a(3269056633931759909L)) || f2 > 5280.0f * f5) && ((!strA.equals(d.a.a.a.a(3269056621046858021L)) || f2 > f5) && (!strA.equals(d.a.a.a.a(3269056625341825317L)) || f2 > f5 * 3.0f))) {
                    strA2 = d.a.a.a.a(3269056612456923429L);
                }
            } else if ((!strA.equals(d.a.a.a.a(3269056694061302053L)) || f2 > 1000.0f) && ((!strA.equals(d.a.a.a.a(3269056681176400165L)) || f2 > 0.2d) && (!strA.equals(d.a.a.a.a(3269056651111629093L)) || f2 > 300.0f))) {
                strA2 = d.a.a.a.a(3269056638226727205L);
            }
        }
        Log.i(d.a.a.a.a(3269056608161956133L), d.a.a.a.a(3269056573802217765L) + o1.q0 + d.a.a.a.a(3269056543737446693L) + f3 + d.a.a.a.a(3269056496492806437L) + strA2);
        if (f3 == this.f4464g.floatValue() && System.currentTimeMillis() > this.l + 2000) {
            return d.a.a.a.a(3269056462133068069L);
        }
        this.l = System.currentTimeMillis();
        if (f3 > this.f4464g.floatValue() && strA2.isEmpty()) {
            this.f4464g = Float.valueOf(f3);
            if (!o1.q0.equals(d.a.a.a.a(3269056475017969957L))) {
                return str;
            }
            i((int) f3);
            return d.a.a.a.a(3269056457838100773L);
        }
        if (strA2.isEmpty() || !o1.q0.equals(d.a.a.a.a(3269056453543133477L))) {
            this.f4464g = Float.valueOf(f3);
            return strA2;
        }
        this.f4464g = Float.valueOf(f3);
        i((int) f3);
        return d.a.a.a.a(3269056436363264293L);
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
        return d.a.a.a.a(3269055315376800037L);
    }

    public String e(ViewGroup viewGroup) {
        String strA = d.a.a.a.a(3269055311081832741L);
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if (childAt instanceof ViewGroup) {
                strA = strA + e((ViewGroup) childAt);
            } else if (!(childAt instanceof TextView)) {
                continue;
            } else {
                if (childAt.toString().contains(d.a.a.a.a(3269055323966734629L))) {
                    break;
                }
                strA = strA + ((TextView) childAt).getText().toString() + d.a.a.a.a(3269055242362356005L);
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
            this.m = (MediaSessionManager) this.f4462e.getSystemService(d.a.a.a.a(3269057565939663141L));
            final ComponentName componentName = new ComponentName(d.a.a.a.a(3269056423478362405L), d.a.a.a.a(3269056307514245413L));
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
