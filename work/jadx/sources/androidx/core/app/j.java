package androidx.core.app;

import android.app.Notification;
import android.app.RemoteInput;
import android.content.Context;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.SparseArray;
import android.widget.RemoteViews;
import androidx.core.graphics.drawable.IconCompat;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: NotificationCompatBuilder.java */
/* JADX INFO: loaded from: classes.dex */
class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f1115a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Notification.Builder f1116b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final i.c f1117c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private RemoteViews f1118d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private RemoteViews f1119e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final List<Bundle> f1120f = new ArrayList();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Bundle f1121g = new Bundle();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f1122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private RemoteViews f1123i;

    j(i.c cVar) {
        int i2;
        Icon icon;
        List<String> listD;
        this.f1117c = cVar;
        this.f1115a = cVar.f1106a;
        int i3 = Build.VERSION.SDK_INT;
        if (i3 >= 26) {
            this.f1116b = new Notification.Builder(cVar.f1106a, cVar.K);
        } else {
            this.f1116b = new Notification.Builder(cVar.f1106a);
        }
        Notification notification = cVar.T;
        this.f1116b.setWhen(notification.when).setSmallIcon(notification.icon, notification.iconLevel).setContent(notification.contentView).setTicker(notification.tickerText, cVar.f1114i).setVibrate(notification.vibrate).setLights(notification.ledARGB, notification.ledOnMS, notification.ledOffMS).setOngoing((notification.flags & 2) != 0).setOnlyAlertOnce((notification.flags & 8) != 0).setAutoCancel((notification.flags & 16) != 0).setDefaults(notification.defaults).setContentTitle(cVar.f1110e).setContentText(cVar.f1111f).setContentInfo(cVar.k).setContentIntent(cVar.f1112g).setDeleteIntent(notification.deleteIntent).setFullScreenIntent(cVar.f1113h, (notification.flags & 128) != 0).setLargeIcon(cVar.j).setNumber(cVar.l).setProgress(cVar.t, cVar.u, cVar.v);
        if (i3 < 21) {
            this.f1116b.setSound(notification.sound, notification.audioStreamType);
        }
        if (i3 >= 16) {
            this.f1116b.setSubText(cVar.q).setUsesChronometer(cVar.o).setPriority(cVar.m);
            Iterator<i.a> it = cVar.f1107b.iterator();
            while (it.hasNext()) {
                a(it.next());
            }
            Bundle bundle = cVar.D;
            if (bundle != null) {
                this.f1121g.putAll(bundle);
            }
            if (Build.VERSION.SDK_INT < 20) {
                if (cVar.z) {
                    this.f1121g.putBoolean("android.support.localOnly", true);
                }
                String str = cVar.w;
                if (str != null) {
                    this.f1121g.putString("android.support.groupKey", str);
                    if (cVar.x) {
                        this.f1121g.putBoolean("android.support.isGroupSummary", true);
                    } else {
                        this.f1121g.putBoolean("android.support.useSideChannel", true);
                    }
                }
                String str2 = cVar.y;
                if (str2 != null) {
                    this.f1121g.putString("android.support.sortKey", str2);
                }
            }
            this.f1118d = cVar.H;
            this.f1119e = cVar.I;
        }
        int i4 = Build.VERSION.SDK_INT;
        if (i4 >= 17) {
            this.f1116b.setShowWhen(cVar.n);
        }
        if (i4 >= 19 && i4 < 21 && (listD = d(e(cVar.f1108c), cVar.W)) != null && !listD.isEmpty()) {
            this.f1121g.putStringArray("android.people", (String[]) listD.toArray(new String[listD.size()]));
        }
        if (i4 >= 20) {
            this.f1116b.setLocalOnly(cVar.z).setGroup(cVar.w).setGroupSummary(cVar.x).setSortKey(cVar.y);
            this.f1122h = cVar.P;
        }
        if (i4 >= 21) {
            this.f1116b.setCategory(cVar.C).setColor(cVar.E).setVisibility(cVar.F).setPublicVersion(cVar.G).setSound(notification.sound, notification.audioAttributes);
            List listD2 = i4 < 28 ? d(e(cVar.f1108c), cVar.W) : cVar.W;
            if (listD2 != null && !listD2.isEmpty()) {
                Iterator it2 = listD2.iterator();
                while (it2.hasNext()) {
                    this.f1116b.addPerson((String) it2.next());
                }
            }
            this.f1123i = cVar.J;
            if (cVar.f1109d.size() > 0) {
                Bundle bundle2 = cVar.b().getBundle("android.car.EXTENSIONS");
                bundle2 = bundle2 == null ? new Bundle() : bundle2;
                Bundle bundle3 = new Bundle(bundle2);
                Bundle bundle4 = new Bundle();
                for (int i5 = 0; i5 < cVar.f1109d.size(); i5++) {
                    bundle4.putBundle(Integer.toString(i5), k.b(cVar.f1109d.get(i5)));
                }
                bundle2.putBundle("invisible_actions", bundle4);
                bundle3.putBundle("invisible_actions", bundle4);
                cVar.b().putBundle("android.car.EXTENSIONS", bundle2);
                this.f1121g.putBundle("android.car.EXTENSIONS", bundle3);
            }
        }
        int i6 = Build.VERSION.SDK_INT;
        if (i6 >= 23 && (icon = cVar.V) != null) {
            this.f1116b.setSmallIcon(icon);
        }
        if (i6 >= 24) {
            this.f1116b.setExtras(cVar.D).setRemoteInputHistory(cVar.s);
            RemoteViews remoteViews = cVar.H;
            if (remoteViews != null) {
                this.f1116b.setCustomContentView(remoteViews);
            }
            RemoteViews remoteViews2 = cVar.I;
            if (remoteViews2 != null) {
                this.f1116b.setCustomBigContentView(remoteViews2);
            }
            RemoteViews remoteViews3 = cVar.J;
            if (remoteViews3 != null) {
                this.f1116b.setCustomHeadsUpContentView(remoteViews3);
            }
        }
        if (i6 >= 26) {
            this.f1116b.setBadgeIconType(cVar.L).setSettingsText(cVar.r).setShortcutId(cVar.M).setTimeoutAfter(cVar.O).setGroupAlertBehavior(cVar.P);
            if (cVar.B) {
                this.f1116b.setColorized(cVar.A);
            }
            if (!TextUtils.isEmpty(cVar.K)) {
                this.f1116b.setSound(null).setDefaults(0).setLights(0, 0, 0).setVibrate(null);
            }
        }
        if (i6 >= 28) {
            Iterator<l> it3 = cVar.f1108c.iterator();
            while (it3.hasNext()) {
                this.f1116b.addPerson(it3.next().h());
            }
        }
        int i7 = Build.VERSION.SDK_INT;
        if (i7 >= 29) {
            this.f1116b.setAllowSystemGeneratedContextualActions(cVar.R);
            this.f1116b.setBubbleMetadata(i.b.a(cVar.S));
            if (cVar.N != null) {
                throw null;
            }
        }
        if (i7 >= 31 && (i2 = cVar.Q) != 0) {
            this.f1116b.setForegroundServiceBehavior(i2);
        }
        if (cVar.U) {
            if (this.f1117c.x) {
                this.f1122h = 2;
            } else {
                this.f1122h = 1;
            }
            this.f1116b.setVibrate(null);
            this.f1116b.setSound(null);
            int i8 = notification.defaults & (-2);
            notification.defaults = i8;
            int i9 = i8 & (-3);
            notification.defaults = i9;
            this.f1116b.setDefaults(i9);
            if (i7 >= 26) {
                if (TextUtils.isEmpty(this.f1117c.w)) {
                    this.f1116b.setGroup("silent");
                }
                this.f1116b.setGroupAlertBehavior(this.f1122h);
            }
        }
    }

    private void a(i.a aVar) {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 < 20) {
            if (i2 >= 16) {
                this.f1120f.add(k.f(this.f1116b, aVar));
                return;
            }
            return;
        }
        IconCompat iconCompatE = aVar.e();
        Notification.Action.Builder builder = i2 >= 23 ? new Notification.Action.Builder(iconCompatE != null ? iconCompatE.n() : null, aVar.i(), aVar.a()) : new Notification.Action.Builder(iconCompatE != null ? iconCompatE.h() : 0, aVar.i(), aVar.a());
        if (aVar.f() != null) {
            for (RemoteInput remoteInput : m.b(aVar.f())) {
                builder.addRemoteInput(remoteInput);
            }
        }
        Bundle bundle = aVar.d() != null ? new Bundle(aVar.d()) : new Bundle();
        bundle.putBoolean("android.support.allowGeneratedReplies", aVar.b());
        int i3 = Build.VERSION.SDK_INT;
        if (i3 >= 24) {
            builder.setAllowGeneratedReplies(aVar.b());
        }
        bundle.putInt("android.support.action.semanticAction", aVar.g());
        if (i3 >= 28) {
            builder.setSemanticAction(aVar.g());
        }
        if (i3 >= 29) {
            builder.setContextual(aVar.k());
        }
        if (i3 >= 31) {
            builder.setAuthenticationRequired(aVar.j());
        }
        bundle.putBoolean("android.support.action.showsUserInterface", aVar.h());
        builder.addExtras(bundle);
        this.f1116b.addAction(builder.build());
    }

    private static List<String> d(List<String> list, List<String> list2) {
        if (list == null) {
            return list2;
        }
        if (list2 == null) {
            return list;
        }
        b.d.b bVar = new b.d.b(list.size() + list2.size());
        bVar.addAll(list);
        bVar.addAll(list2);
        return new ArrayList(bVar);
    }

    private static List<String> e(List<l> list) {
        if (list == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list.size());
        Iterator<l> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().g());
        }
        return arrayList;
    }

    private void f(Notification notification) {
        notification.sound = null;
        notification.vibrate = null;
        int i2 = notification.defaults & (-2);
        notification.defaults = i2;
        notification.defaults = i2 & (-3);
    }

    public Notification b() {
        i.d dVar = this.f1117c.p;
        if (dVar != null || dVar != null) {
            throw null;
        }
        Notification notificationC = c();
        i.c cVar = this.f1117c;
        RemoteViews remoteViews = cVar.H;
        if (remoteViews != null) {
            notificationC.contentView = remoteViews;
        }
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 16 && dVar != null) {
            throw null;
        }
        if (i2 >= 21 && dVar != null) {
            i.d dVar2 = cVar.p;
            throw null;
        }
        if (i2 < 16 || dVar == null || i.a(notificationC) == null) {
            return notificationC;
        }
        throw null;
    }

    protected Notification c() {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 26) {
            return this.f1116b.build();
        }
        if (i2 >= 24) {
            Notification notificationBuild = this.f1116b.build();
            if (this.f1122h != 0) {
                if (notificationBuild.getGroup() != null && (notificationBuild.flags & 512) != 0 && this.f1122h == 2) {
                    f(notificationBuild);
                }
                if (notificationBuild.getGroup() != null && (notificationBuild.flags & 512) == 0 && this.f1122h == 1) {
                    f(notificationBuild);
                }
            }
            return notificationBuild;
        }
        if (i2 >= 21) {
            this.f1116b.setExtras(this.f1121g);
            Notification notificationBuild2 = this.f1116b.build();
            RemoteViews remoteViews = this.f1118d;
            if (remoteViews != null) {
                notificationBuild2.contentView = remoteViews;
            }
            RemoteViews remoteViews2 = this.f1119e;
            if (remoteViews2 != null) {
                notificationBuild2.bigContentView = remoteViews2;
            }
            RemoteViews remoteViews3 = this.f1123i;
            if (remoteViews3 != null) {
                notificationBuild2.headsUpContentView = remoteViews3;
            }
            if (this.f1122h != 0) {
                if (notificationBuild2.getGroup() != null && (notificationBuild2.flags & 512) != 0 && this.f1122h == 2) {
                    f(notificationBuild2);
                }
                if (notificationBuild2.getGroup() != null && (notificationBuild2.flags & 512) == 0 && this.f1122h == 1) {
                    f(notificationBuild2);
                }
            }
            return notificationBuild2;
        }
        if (i2 >= 20) {
            this.f1116b.setExtras(this.f1121g);
            Notification notificationBuild3 = this.f1116b.build();
            RemoteViews remoteViews4 = this.f1118d;
            if (remoteViews4 != null) {
                notificationBuild3.contentView = remoteViews4;
            }
            RemoteViews remoteViews5 = this.f1119e;
            if (remoteViews5 != null) {
                notificationBuild3.bigContentView = remoteViews5;
            }
            if (this.f1122h != 0) {
                if (notificationBuild3.getGroup() != null && (notificationBuild3.flags & 512) != 0 && this.f1122h == 2) {
                    f(notificationBuild3);
                }
                if (notificationBuild3.getGroup() != null && (notificationBuild3.flags & 512) == 0 && this.f1122h == 1) {
                    f(notificationBuild3);
                }
            }
            return notificationBuild3;
        }
        if (i2 >= 19) {
            SparseArray<Bundle> sparseArrayA = k.a(this.f1120f);
            if (sparseArrayA != null) {
                this.f1121g.putSparseParcelableArray("android.support.actionExtras", sparseArrayA);
            }
            this.f1116b.setExtras(this.f1121g);
            Notification notificationBuild4 = this.f1116b.build();
            RemoteViews remoteViews6 = this.f1118d;
            if (remoteViews6 != null) {
                notificationBuild4.contentView = remoteViews6;
            }
            RemoteViews remoteViews7 = this.f1119e;
            if (remoteViews7 != null) {
                notificationBuild4.bigContentView = remoteViews7;
            }
            return notificationBuild4;
        }
        if (i2 < 16) {
            return this.f1116b.getNotification();
        }
        Notification notificationBuild5 = this.f1116b.build();
        Bundle bundleA = i.a(notificationBuild5);
        Bundle bundle = new Bundle(this.f1121g);
        for (String str : this.f1121g.keySet()) {
            if (bundleA.containsKey(str)) {
                bundle.remove(str);
            }
        }
        bundleA.putAll(bundle);
        SparseArray<Bundle> sparseArrayA2 = k.a(this.f1120f);
        if (sparseArrayA2 != null) {
            i.a(notificationBuild5).putSparseParcelableArray("android.support.actionExtras", sparseArrayA2);
        }
        RemoteViews remoteViews8 = this.f1118d;
        if (remoteViews8 != null) {
            notificationBuild5.contentView = remoteViews8;
        }
        RemoteViews remoteViews9 = this.f1119e;
        if (remoteViews9 != null) {
            notificationBuild5.bigContentView = remoteViews9;
        }
        return notificationBuild5;
    }
}
