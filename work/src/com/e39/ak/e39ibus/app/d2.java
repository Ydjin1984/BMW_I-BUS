package com.e39.ak.e39ibus.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.os.Looper;
import android.preference.PreferenceManager;
import android.util.Log;
import com.e39.ak.e39ibus.app.NotificationListener.NotificationService;
import java.util.Objects;

/* JADX INFO: compiled from: Musicreceiver.java */
/* JADX INFO: loaded from: classes.dex */
public class d2 extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f4964a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f4965b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static int f4966c = 0;
    e1 q;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f4967d = "com.spotify.music.metadatachanged";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f4968e = "com.spotify.music.playbackstatechanged";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f4969f = "com.amazon.mp3.metachanged";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f4970g = "com.microntek.radio.report";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f4971h = "com.microntek.VOLUME_CHANGED";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final String f4972i = "ru.hal9k.info";
    boolean j = false;
    private final String k = "com.microntek.music.report";
    private final String l = "com.microntek.bt.report";
    private final String m = "com.maxmpz.audioplayer.TRACK_CHANGED";
    private final String n = "com.android.music.playstatechanged";
    private final String o = "com.android.music.metachanged";
    boolean p = false;
    boolean r = false;

    /* JADX INFO: compiled from: Musicreceiver.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Intent f4973b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Context f4974c;

        a(Intent intent, Context context) {
            this.f4973b = intent;
            this.f4974c = context;
        }

        /* JADX WARN: Code duplicated, block: B:201:0x0a13  */
        @Override // java.lang.Runnable
        public void run() {
            Bundle bundleExtra;
            String str;
            int intExtra;
            int i2;
            Log.i("Music Broadcast", this.f4973b.getAction() + " " + this.f4973b.getExtras());
            try {
                try {
                    if (Objects.equals(this.f4973b.getAction(), "com.android.music.metachanged")) {
                        String strA = "";
                        if (this.f4973b.hasExtra("track") && o1.D5.contains("title") && !Objects.equals(this.f4973b.getStringExtra("track"), "")) {
                            strA = this.f4973b.getStringExtra("track");
                        }
                        if (this.f4973b.hasExtra("station") && o1.D5.contains("station") && !Objects.equals(this.f4973b.getStringExtra("station"), "")) {
                            strA = this.f4973b.getStringExtra("station");
                        }
                        if (strA.equals("")) {
                            return;
                        }
                        Intent intent = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                        intent.putExtra("com.e39.ak.e39ibus.app.track data", strA);
                        d2.this.b(this.f4974c, intent);
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), "com.android.music.playstatechanged")) {
                        if (!this.f4973b.getBooleanExtra("playing", false)) {
                            Intent intent2 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                            intent2.putExtra("Pause", "");
                            b.o.a.a.b(this.f4974c.getApplicationContext()).d(intent2);
                            return;
                        }
                        if (this.f4973b.hasExtra("track") && this.f4973b.hasExtra("artist")) {
                            String stringExtra = this.f4973b.getStringExtra("artist");
                            String stringExtra2 = this.f4973b.getStringExtra("track");
                            "";
                            String str2 = o1.C5 ? stringExtra2 + " - " + stringExtra : stringExtra + " - " + stringExtra2;
                            Intent intent3 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                            intent3.putExtra("com.e39.ak.e39ibus.app.track data", str2);
                            if (this.f4973b.hasExtra("duration") && this.f4973b.hasExtra("position")) {
                                intent3.putExtra("Length", (int) this.f4973b.getLongExtra("duration", 0L));
                                intent3.putExtra("Position", (int) this.f4973b.getLongExtra("position", 0L));
                            }
                            Log.i("AndroidPlayStateChange", str2);
                            d2.this.b(this.f4974c, intent3);
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), "com.maxxt.pcradio.EVENT_SONG_INFO")) {
                        if (this.f4973b.hasExtra("songInfo")) {
                            Intent intent4 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                            intent4.putExtra("com.e39.ak.e39ibus.app.track data", this.f4973b.getStringExtra("songInfo"));
                            d2.this.b(this.f4974c, intent4);
                            return;
                        }
                        return;
                    }
                    boolean z = true;
                    if (Objects.equals(this.f4973b.getAction(), "ru.hal9k.info")) {
                        if (this.f4973b.hasExtra("media.text")) {
                            d2.this.j = true;
                            if (this.f4973b.getStringExtra("media.text").contains("MHz")) {
                                Intent intent5 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                                intent5.putExtra("com.e39.ak.e39ibus.app.track data", this.f4973b.getStringExtra("media.text"));
                                Log.i("Hal9kMusic", this.f4973b.toString());
                                d2.this.b(this.f4974c, intent5);
                                return;
                            }
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), "com.spotify.music.playbackstatechanged")) {
                        if (this.f4973b.hasExtra("playing")) {
                            d2.this.p = this.f4973b.getBooleanExtra("playing", false);
                            if (!d2.this.p) {
                                Intent intent6 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                                intent6.putExtra("Pause", "");
                                b.o.a.a.b(this.f4974c.getApplicationContext()).d(intent6);
                                return;
                            }
                            if (this.f4973b.hasExtra("artist") && this.f4973b.hasExtra("track")) {
                                String stringExtra3 = this.f4973b.getStringExtra("artist");
                                String stringExtra4 = this.f4973b.getStringExtra("track");
                                "";
                                String str3 = o1.C5 ? stringExtra4 + " - " + stringExtra3 : stringExtra3 + " - " + stringExtra4;
                                Intent intent7 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                                intent7.putExtra("com.e39.ak.e39ibus.app.track data", str3);
                                if (this.f4973b.hasExtra("length") && this.f4973b.hasExtra("playbackPosition")) {
                                    int intExtra2 = this.f4973b.getIntExtra("length", 0);
                                    if (intExtra2 > 10000) {
                                        intent7.putExtra("Length", intExtra2);
                                    } else {
                                        intent7.putExtra("Length", intExtra2 * 1000);
                                    }
                                    intent7.putExtra("Position", this.f4973b.getIntExtra("playbackPosition", 0));
                                }
                                Log.i("SpotifyPlayChange", str3);
                                d2.this.b(this.f4974c, intent7);
                                return;
                            }
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), "com.amazon.mp3.metachanged")) {
                        if (this.f4973b.hasExtra("com.amazon.mp3.artist") && this.f4973b.hasExtra("com.amazon.mp3.track")) {
                            String stringExtra5 = this.f4973b.getStringExtra("com.amazon.mp3.artist");
                            String stringExtra6 = this.f4973b.getStringExtra("com.amazon.mp3.track");
                            "";
                            String str4 = o1.C5 ? stringExtra6 + " - " + stringExtra5 : stringExtra5 + " - " + stringExtra6;
                            Intent intent8 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                            intent8.putExtra("com.e39.ak.e39ibus.app.track data", str4);
                            d2.this.b(this.f4974c, intent8);
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), "com.maxmpz.audioplayer.TRACK_CHANGED")) {
                        try {
                            if (!this.f4973b.hasExtra("track") || (bundleExtra = this.f4973b.getBundleExtra("track")) == null) {
                                return;
                            }
                            "";
                            String strA2 = "";
                            String strA3 = "";
                            for (String str5 : bundleExtra.keySet()) {
                                Object obj = bundleExtra.get(str5);
                                if (obj != null) {
                                    if (Objects.equals(str5, "artist")) {
                                        strA2 = obj.toString();
                                    }
                                    if (Objects.equals(str5, "title")) {
                                        strA3 = obj.toString();
                                    }
                                }
                            }
                            String str6 = o1.C5 ? strA3 + " - " + strA2 : strA2 + " - " + strA3;
                            Intent intent9 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                            intent9.putExtra("com.e39.ak.e39ibus.app.track data", str6);
                            d2.this.b(this.f4974c, intent9);
                            return;
                        } catch (Error | Exception e2) {
                            e2.printStackTrace();
                            return;
                        }
                    }
                    int i3 = 3;
                    if (Objects.equals(this.f4973b.getAction(), "com.microntek.radio.report")) {
                        if (!this.f4973b.hasExtra("freq") || d2.this.j || (intExtra = this.f4973b.getIntExtra("freq", 0)) == 0) {
                            return;
                        }
                        if (intExtra <= 300000000) {
                            z = false;
                        } else {
                            if (intExtra <= 600000000) {
                                i2 = 268435456;
                            } else if (intExtra > 1342177280) {
                                intExtra = intExtra > 1610612736 ? intExtra - 1610612736 : intExtra - 1342177280;
                            } else {
                                i2 = 536870912;
                            }
                            intExtra -= i2;
                            z = false;
                        }
                        String strValueOf = String.valueOf(intExtra);
                        if (z) {
                            String str7 = String.valueOf(intExtra / 1000) + " kHz";
                            if (!Objects.equals(o1.E5, str7)) {
                                Intent intent10 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                                intent10.putExtra("com.e39.ak.e39ibus.app.track data", str7);
                                d2.this.b(this.f4974c, intent10);
                            }
                            o1.E5 = str7;
                            return;
                        }
                        if (intExtra < 100000000) {
                            i3 = 2;
                        }
                        String str8 = strValueOf.substring(0, strValueOf.length() - 6) + "." + strValueOf.substring(i3, strValueOf.length() - 4) + " " + this.f4974c.getString(R.string.Radio_frequency);
                        if (!Objects.equals(o1.E5, str8)) {
                            Intent intent11 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                            intent11.putExtra("com.e39.ak.e39ibus.app.track data", str8);
                            d2.this.b(this.f4974c, intent11);
                        }
                        o1.E5 = str8;
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), "com.microntek.music.report")) {
                        if (this.f4973b.hasExtra("type") && this.f4973b.hasExtra("value") && Objects.equals(this.f4973b.getStringExtra("type"), "music.title")) {
                            String stringExtra7 = this.f4973b.getStringExtra("value");
                            Intent intent12 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                            intent12.putExtra("com.e39.ak.e39ibus.app.track data", stringExtra7);
                            d2.this.b(this.f4974c, intent12);
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), "com.microntek.bt.report")) {
                        if (!this.f4973b.hasExtra("music_info") || Objects.equals(this.f4973b.getStringExtra("music_info"), "")) {
                            return;
                        }
                        String[] strArrSplit = this.f4973b.getStringExtra("music_info").split("\n");
                        if (strArrSplit.length <= 1) {
                            str = strArrSplit[0];
                        } else if (o1.C5) {
                            str = strArrSplit[0] + " - " + strArrSplit[1];
                        } else {
                            str = strArrSplit[1] + " - " + strArrSplit[0];
                        }
                        Intent intent13 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                        intent13.putExtra("com.e39.ak.e39ibus.app.track data", str);
                        d2.this.b(this.f4974c, intent13);
                        return;
                    }
                    if (!Objects.equals(this.f4973b.getAction(), "com.microntek.VOLUME_CHANGED")) {
                        if (Objects.equals(this.f4973b.getAction(), "com.e39.ak.e39ibus.app.CD_CHANGER_STATE")) {
                            try {
                                if (this.f4973b.hasExtra("Track_Number") && this.f4973b.hasExtra("CD_Number") && this.f4973b.hasExtra("Playing_State") && this.f4973b.hasExtra("Random_State") && this.f4973b.getBooleanExtra("Playing_State", false)) {
                                    String strC = new x0().c(this.f4973b.getIntExtra("CD_Number", 0), this.f4973b.getIntExtra("Track_Number", 0));
                                    if (this.f4973b.getBooleanExtra("Random_State", false)) {
                                        strC = strC + " RAN";
                                    }
                                    Intent intent14 = new Intent("com.e39.ak.e39ibus.app.obc.TRACK_INFO");
                                    intent14.putExtra("com.e39.ak.e39ibus.app.track data", strC);
                                    intent14.putExtra("com.e39.ak.e39ibus.app.CD_CHANGER_STATE", true);
                                    d2.this.b(this.f4974c, intent14);
                                    return;
                                }
                                return;
                            } catch (Exception unused) {
                                Log.e("CD_Changer", "Error CD state");
                                return;
                            }
                        }
                        return;
                    }
                    if (this.f4973b.hasExtra("volume")) {
                        int intExtra3 = this.f4973b.getIntExtra("volume", 0);
                        int i4 = Integer.parseInt(PreferenceManager.getDefaultSharedPreferences(this.f4974c).getString(this.f4974c.getString(R.string.Key_DSPVolumeSteps), "5"));
                        if (com.e39.ak.e39ibus.app.f1.a.t && UsbService.L != intExtra3) {
                            if (!u1.f6131e) {
                                Looper.prepare();
                                y1 y1Var = new y1(this.f4974c);
                                if (intExtra3 > UsbService.L) {
                                    Log.i("KeyHandler", "Radio Volume is fixed, set it down to default");
                                    UsbService.w(com.e39.ak.e39ibus.app.f1.a.b(i4, false), false);
                                    Intent intent15 = new Intent("com.microntek.irkeyDown");
                                    intent15.putExtra("keyCode", 281);
                                    this.f4974c.sendBroadcast(intent15);
                                    d2.this.d(y1Var.a(51, this.f4974c, true), this.f4974c);
                                    return;
                                }
                                Log.i("KeyHandler", "Radio Volume is fixed, set it up to default");
                                if (com.e39.ak.e39ibus.app.f1.a.f5061g != 87) {
                                    i3 = i4;
                                } else if (i4 == 5) {
                                    i3 = 2;
                                } else if (i4 == 2) {
                                    i3 = 1;
                                } else if (i4 != 7) {
                                    if (i4 == 10) {
                                        i3 = 7;
                                    } else {
                                        i3 = i4;
                                    }
                                }
                                UsbService.w(com.e39.ak.e39ibus.app.f1.a.b(i3, true), false);
                                Intent intent16 = new Intent("com.microntek.irkeyDown");
                                intent16.putExtra("keyCode", 273);
                                this.f4974c.sendBroadcast(intent16);
                                d2.this.d(y1Var.a(50, this.f4974c, true), this.f4974c);
                                return;
                            }
                            UsbService.L = intExtra3;
                        }
                        if (!o1.W4 || com.e39.ak.e39ibus.app.f1.a.t) {
                            return;
                        }
                        try {
                            if (intExtra3 > UsbService.L) {
                                o1.C(intExtra3, true);
                            } else {
                                o1.C(intExtra3, false);
                            }
                            UsbService.L = intExtra3;
                        } catch (Exception e3) {
                            e3.printStackTrace();
                        }
                    }
                } catch (Exception e4) {
                    e = e4;
                    e.printStackTrace();
                }
            } catch (Error e5) {
                e = e5;
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Musicreceiver.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f4976b;

        b(String str) {
            this.f4976b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                d2.f4965b = true;
                d2.f4966c++;
                if (this.f4976b.length() > 20) {
                    d2.a(this.f4976b);
                } else {
                    o1.b(this.f4976b);
                }
                d2.f4965b = false;
                if (d2.f4966c == 100) {
                    d2.f4966c = 0;
                }
            } catch (Error | Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Musicreceiver.java */
    class c extends Thread {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Context f4978b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f4979c;

        c(Context context, String str) {
            this.f4978b = context;
            this.f4979c = str;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            super.run();
            try {
                Looper.prepare();
                d2 d2Var = d2.this;
                if (d2Var.q == null) {
                    d2Var.q = new e1(this.f4978b);
                }
                if (this.f4979c != null) {
                    d2.this.q.a();
                    d2.this.q.c(this.f4979c);
                }
                Looper.loop();
            } catch (Error | Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    static void a(String str) {
        int i2 = f4966c;
        for (int i3 = 0; i3 < str.length() - 19 && f4966c == i2; i3++) {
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

    void b(Context context, Intent intent) {
        String stringExtra = intent.getStringExtra("com.e39.ak.e39ibus.app.track data");
        Log.i("Track info", stringExtra);
        if (intent.hasExtra("Length") && intent.hasExtra("Position")) {
            Log.i("Track position", "Pos: " + intent.getIntExtra("Position", 0) + " Length: " + intent.getIntExtra("Length", 0));
        }
        if (stringExtra == null || Objects.equals(stringExtra, f4964a)) {
            return;
        }
        f4964a = stringExtra;
        b.o.a.a.b(context.getApplicationContext()).d(intent);
        try {
            if (o1.B5 && ((!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1) && !NotificationService.f4459b)) {
                new Thread(new b(stringExtra)).start();
            }
            if (!o1.m1 || o1.t) {
                return;
            }
            d(stringExtra, context);
        } catch (Error | Exception e2) {
            e2.printStackTrace();
        }
    }

    public IntentFilter c() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("com.spotify.music.metadatachanged");
        intentFilter.addAction("com.spotify.music.playbackstatechanged");
        intentFilter.addAction("com.amazon.mp3.metachanged");
        intentFilter.addAction("com.microntek.music.report");
        intentFilter.addAction("com.microntek.radio.report");
        intentFilter.addAction("com.microntek.bt.report");
        intentFilter.addAction("com.android.music.metachanged");
        intentFilter.addAction("com.microntek.VOLUME_CHANGED");
        intentFilter.addAction("com.maxmpz.audioplayer.TRACK_CHANGED");
        intentFilter.addAction("com.android.music.playstatechanged");
        intentFilter.addAction("com.e39.ak.e39ibus.app.CD_CHANGER_STATE");
        intentFilter.addAction("ru.hal9k.info");
        return intentFilter;
    }

    void d(String str, Context context) {
        new c(context, str).start();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        new Thread(new a(intent, context)).start();
    }
}
