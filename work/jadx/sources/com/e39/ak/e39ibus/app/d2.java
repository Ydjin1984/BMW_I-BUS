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
    public static String f4964a = d.a.a.a.a(3269052296014790949L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f4965b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static int f4966c = 0;
    e1 q;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f4967d = d.a.a.a.a(3269328367922643237L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f4968e = d.a.a.a.a(3269328239073624357L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f4969f = d.a.a.a.a(3269328071569899813L);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f4970g = d.a.a.a.a(3269054160030597413L);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f4971h = d.a.a.a.a(3269054044066480421L);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final String f4972i = d.a.a.a.a(3269053919512428837L);
    boolean j = false;
    private final String k = d.a.a.a.a(3269053876562755877L);
    private final String l = d.a.a.a.a(3269053760598638885L);
    private final String m = d.a.a.a.a(3269054757031051557L);
    private final String n = d.a.a.a.a(3269054598117261605L);
    private final String o = d.a.a.a.a(3269054447793406245L);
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
            Log.i(d.a.a.a.a(3269320714290921765L), this.f4973b.getAction() + d.a.a.a.a(3269320645571445029L) + this.f4973b.getExtras());
            try {
                try {
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269320619801641253L))) {
                        String strA = d.a.a.a.a(3269320508132491557L);
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269320486657655077L)) && o1.D5.contains(d.a.a.a.a(3269320478067720485L)) && !Objects.equals(this.f4973b.getStringExtra(d.a.a.a.a(3269320435118047525L)), d.a.a.a.a(3269320426528112933L))) {
                            strA = this.f4973b.getStringExtra(d.a.a.a.a(3269320422233145637L));
                        }
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269320379283472677L)) && o1.D5.contains(d.a.a.a.a(3269320344923734309L)) && !Objects.equals(this.f4973b.getStringExtra(d.a.a.a.a(3269320310563995941L)), d.a.a.a.a(3269319176692629797L))) {
                            strA = this.f4973b.getStringExtra(d.a.a.a.a(3269319189577531685L));
                        }
                        if (strA.equals(d.a.a.a.a(3269319155217793317L))) {
                            return;
                        }
                        Intent intent = new Intent(d.a.a.a.a(3269319150922826021L));
                        intent.putExtra(d.a.a.a.a(3269318970534199589L), strA);
                        d2.this.b(this.f4974c, intent);
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269318841685180709L))) {
                        if (!this.f4973b.getBooleanExtra(d.a.a.a.a(3269318691361325349L), false)) {
                            Intent intent2 = new Intent(d.a.a.a.a(3269326654230692133L));
                            intent2.putExtra(d.a.a.a.a(3269326508201804069L), d.a.a.a.a(3269326465252131109L));
                            b.o.a.a.b(this.f4974c.getApplicationContext()).d(intent2);
                            return;
                        }
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269319756513214757L)) && this.f4973b.hasExtra(d.a.a.a.a(3269319713563541797L))) {
                            String stringExtra = this.f4973b.getStringExtra(d.a.a.a.a(3269319700678639909L));
                            String stringExtra2 = this.f4973b.getStringExtra(d.a.a.a.a(3269319670613868837L));
                            d.a.a.a.a(3269319627664195877L);
                            String str2 = o1.C5 ? stringExtra2 + d.a.a.a.a(3269319623369228581L) + stringExtra : stringExtra + d.a.a.a.a(3269319606189359397L) + stringExtra2;
                            Intent intent3 = new Intent(d.a.a.a.a(3269319589009490213L));
                            intent3.putExtra(d.a.a.a.a(3269319442980602149L), str2);
                            if (this.f4973b.hasExtra(d.a.a.a.a(3269319279771844901L)) && this.f4973b.hasExtra(d.a.a.a.a(3269319258297008421L))) {
                                intent3.putExtra(d.a.a.a.a(3269326860389122341L), (int) this.f4973b.getLongExtra(d.a.a.a.a(3269319219642302757L), 0L));
                                intent3.putExtra(d.a.a.a.a(3269326847504220453L), (int) this.f4973b.getLongExtra(d.a.a.a.a(3269326791669645605L), 0L));
                            }
                            Log.i(d.a.a.a.a(3269326753014939941L), str2);
                            d2.this.b(this.f4974c, intent3);
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269326460957163813L))) {
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269327431619772709L))) {
                            Intent intent4 = new Intent(d.a.a.a.a(3269327375785197861L));
                            intent4.putExtra(d.a.a.a.a(3269327229756309797L), this.f4973b.getStringExtra(d.a.a.a.a(3269327066547552549L)));
                            d2.this.b(this.f4974c, intent4);
                            return;
                        }
                        return;
                    }
                    boolean z = true;
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269327027892846885L))) {
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269326984943173925L))) {
                            d2.this.j = true;
                            if (this.f4973b.getStringExtra(d.a.a.a.a(3269326937698533669L)).contains(d.a.a.a.a(3269325773762396453L))) {
                                Intent intent5 = new Intent(d.a.a.a.a(3269325756582527269L));
                                intent5.putExtra(d.a.a.a.a(3269325610553639205L), this.f4973b.getStringExtra(d.a.a.a.a(3269325447344881957L)));
                                Log.i(d.a.a.a.a(3269325400100241701L), this.f4973b.toString());
                                d2.this.b(this.f4974c, intent5);
                                return;
                            }
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269325370035470629L))) {
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269326302043373861L))) {
                            d2.this.p = this.f4973b.getBooleanExtra(d.a.a.a.a(3269326267683635493L), false);
                            if (!d2.this.p) {
                                Intent intent6 = new Intent(d.a.a.a.a(3269324291998679333L));
                                intent6.putExtra(d.a.a.a.a(3269325211121680677L), d.a.a.a.a(3269325202531746085L));
                                b.o.a.a.b(this.f4974c.getApplicationContext()).d(intent6);
                                return;
                            }
                            if (this.f4973b.hasExtra(d.a.a.a.a(3269326233323897125L)) && this.f4973b.hasExtra(d.a.a.a.a(3269326186079256869L))) {
                                String stringExtra3 = this.f4973b.getStringExtra(d.a.a.a.a(3269326177489322277L));
                                String stringExtra4 = this.f4973b.getStringExtra(d.a.a.a.a(3269326147424551205L));
                                d.a.a.a.a(3269326104474878245L);
                                String str3 = o1.C5 ? stringExtra4 + d.a.a.a.a(3269326100179910949L) + stringExtra3 : stringExtra3 + d.a.a.a.a(3269326083000041765L) + stringExtra4;
                                Intent intent7 = new Intent(d.a.a.a.a(3269326065820172581L));
                                intent7.putExtra(d.a.a.a.a(3269325919791284517L), str3);
                                if (this.f4973b.hasExtra(d.a.a.a.a(3269324657070899493L)) && this.f4973b.hasExtra(d.a.a.a.a(3269324627006128421L))) {
                                    int intExtra2 = this.f4973b.getIntExtra(d.a.a.a.a(3269324553991684389L), 0);
                                    if (intExtra2 > 10000) {
                                        intent7.putExtra(d.a.a.a.a(3269324523926913317L), intExtra2);
                                    } else {
                                        intent7.putExtra(d.a.a.a.a(3269324511042011429L), intExtra2 * 1000);
                                    }
                                    intent7.putExtra(d.a.a.a.a(3269324480977240357L), this.f4973b.getIntExtra(d.a.a.a.a(3269324442322534693L), 0));
                                }
                                Log.i(d.a.a.a.a(3269324352128221477L), str3);
                                d2.this.b(this.f4974c, intent7);
                                return;
                            }
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269325198236778789L))) {
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269325082272661797L)) && this.f4973b.hasExtra(d.a.a.a.a(3269324970603512101L))) {
                            String stringExtra5 = this.f4973b.getStringExtra(d.a.a.a.a(3269324880409198885L));
                            String stringExtra6 = this.f4973b.getStringExtra(d.a.a.a.a(3269324803099787557L));
                            d.a.a.a.a(3269323596213977381L);
                            String str4 = o1.C5 ? stringExtra6 + d.a.a.a.a(3269323591919010085L) + stringExtra5 : stringExtra5 + d.a.a.a.a(3269323574739140901L) + stringExtra6;
                            Intent intent8 = new Intent(d.a.a.a.a(3269323557559271717L));
                            intent8.putExtra(d.a.a.a.a(3269323411530383653L), str4);
                            d2.this.b(this.f4974c, intent8);
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269323248321626405L))) {
                        try {
                            if (!this.f4973b.hasExtra(d.a.a.a.a(3269323106587705637L)) || (bundleExtra = this.f4973b.getBundleExtra(d.a.a.a.a(3269323063638032677L))) == null) {
                                return;
                            }
                            d.a.a.a.a(3269324154559725861L);
                            String strA2 = d.a.a.a.a(3269324150264758565L);
                            String strA3 = d.a.a.a.a(3269324128789922085L);
                            for (String str5 : bundleExtra.keySet()) {
                                Object obj = bundleExtra.get(str5);
                                if (obj != null) {
                                    if (Objects.equals(str5, d.a.a.a.a(3269324124494954789L))) {
                                        strA2 = obj.toString();
                                    }
                                    if (Objects.equals(str5, d.a.a.a.a(3269324094430183717L))) {
                                        strA3 = obj.toString();
                                    }
                                }
                            }
                            String str6 = o1.C5 ? strA3 + d.a.a.a.a(3269324085840249125L) + strA2 : strA2 + d.a.a.a.a(3269324068660379941L) + strA3;
                            Intent intent9 = new Intent(d.a.a.a.a(3269324051480510757L));
                            intent9.putExtra(d.a.a.a.a(3269323871091884325L), str6);
                            d2.this.b(this.f4974c, intent9);
                            return;
                        } catch (Error | Exception e2) {
                            e2.printStackTrace();
                            return;
                        }
                    }
                    int i3 = 3;
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269323742242865445L))) {
                        if (!this.f4973b.hasExtra(d.a.a.a.a(3269323609098879269L)) || d2.this.j || (intExtra = this.f4973b.getIntExtra(d.a.a.a.a(3269331301385306405L), 0)) == 0) {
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
                            String str7 = String.valueOf(intExtra / 1000) + d.a.a.a.a(3269331279910469925L);
                            if (!Objects.equals(o1.E5, str7)) {
                                Intent intent10 = new Intent(d.a.a.a.a(3269331241255764261L));
                                intent10.putExtra(d.a.a.a.a(3269331095226876197L), str7);
                                d2.this.b(this.f4974c, intent10);
                            }
                            o1.E5 = str7;
                            return;
                        }
                        if (intExtra < 100000000) {
                            i3 = 2;
                        }
                        String str8 = strValueOf.substring(0, strValueOf.length() - 6) + d.a.a.a.a(3269330932018118949L) + strValueOf.substring(i3, strValueOf.length() - 4) + d.a.a.a.a(3269330940608053541L) + this.f4974c.getString(R.string.Radio_frequency);
                        if (!Objects.equals(o1.E5, str8)) {
                            Intent intent11 = new Intent(d.a.a.a.a(3269330914838249765L));
                            intent11.putExtra(d.a.a.a.a(3269330768809361701L), str8);
                            d2.this.b(this.f4974c, intent11);
                        }
                        o1.E5 = str8;
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269331705112232229L))) {
                        if (this.f4973b.hasExtra(d.a.a.a.a(3269331606327984421L)) && this.f4973b.hasExtra(d.a.a.a.a(3269331567673278757L)) && Objects.equals(this.f4973b.getStringExtra(d.a.a.a.a(3269331559083344165L)), d.a.a.a.a(3269331537608507685L))) {
                            String stringExtra7 = this.f4973b.getStringExtra(d.a.a.a.a(3269331486068900133L));
                            Intent intent12 = new Intent(d.a.a.a.a(3269331443119227173L));
                            intent12.putExtra(d.a.a.a.a(3269330197578711333L), stringExtra7);
                            d2.this.b(this.f4974c, intent12);
                            return;
                        }
                        return;
                    }
                    if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269330034369954085L))) {
                        if (!this.f4973b.hasExtra(d.a.a.a.a(3269329931290738981L)) || Objects.equals(this.f4973b.getStringExtra(d.a.a.a.a(3269329884046098725L)), d.a.a.a.a(3269329853981327653L))) {
                            return;
                        }
                        String[] strArrSplit = this.f4973b.getStringExtra(d.a.a.a.a(3269329832506491173L)).split(d.a.a.a.a(3269329802441720101L));
                        if (strArrSplit.length <= 1) {
                            str = strArrSplit[0];
                        } else if (o1.C5) {
                            str = strArrSplit[0] + d.a.a.a.a(3269329776671916325L) + strArrSplit[1];
                        } else {
                            str = strArrSplit[1] + d.a.a.a.a(3269329759492047141L) + strArrSplit[0];
                        }
                        Intent intent13 = new Intent(d.a.a.a.a(3269329742312177957L));
                        intent13.putExtra(d.a.a.a.a(3269330695794917669L), str);
                        d2.this.b(this.f4974c, intent13);
                        return;
                    }
                    if (!Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269330532586160421L))) {
                        if (Objects.equals(this.f4973b.getAction(), d.a.a.a.a(3269329600578257189L))) {
                            try {
                                if (this.f4973b.hasExtra(d.a.a.a.a(3269329428779565349L)) && this.f4973b.hasExtra(d.a.a.a.a(3269329372944990501L)) && this.f4973b.hasExtra(d.a.a.a.a(3269329312815448357L)) && this.f4973b.hasExtra(d.a.a.a.a(3269329269865775397L)) && this.f4973b.getBooleanExtra(d.a.a.a.a(3269329196851331365L), false)) {
                                    String strC = new x0().c(this.f4973b.getIntExtra(d.a.a.a.a(3269329153901658405L), 0), this.f4973b.getIntExtra(d.a.a.a.a(3269327994260488485L), 0));
                                    if (this.f4973b.getBooleanExtra(d.a.a.a.a(3269327938425913637L), false)) {
                                        strC = strC + d.a.a.a.a(3269327899771207973L);
                                    }
                                    Intent intent14 = new Intent(d.a.a.a.a(3269327878296371493L));
                                    intent14.putExtra(d.a.a.a.a(3269327697907745061L), strC);
                                    intent14.putExtra(d.a.a.a.a(3269327569058726181L), true);
                                    d2.this.b(this.f4974c, intent14);
                                    return;
                                }
                                return;
                            } catch (Exception unused) {
                                Log.e(d.a.a.a.a(3269328496771662117L), d.a.a.a.a(3269328449527021861L));
                                return;
                            }
                        }
                        return;
                    }
                    if (this.f4973b.hasExtra(d.a.a.a.a(3269330425211978021L))) {
                        int intExtra3 = this.f4973b.getIntExtra(d.a.a.a.a(3269330377967337765L), 0);
                        int i4 = Integer.parseInt(PreferenceManager.getDefaultSharedPreferences(this.f4974c).getString(this.f4974c.getString(R.string.Key_DSPVolumeSteps), d.a.a.a.a(3269330347902566693L)));
                        if (com.e39.ak.e39ibus.app.f1.a.t && UsbService.L != intExtra3) {
                            if (!u1.f6131e) {
                                Looper.prepare();
                                y1 y1Var = new y1(this.f4974c);
                                if (intExtra3 > UsbService.L) {
                                    Log.i(d.a.a.a.a(3269330356492501285L), d.a.a.a.a(3269330292067991845L));
                                    UsbService.w(com.e39.ak.e39ibus.app.f1.a.b(i4, false), false);
                                    Intent intent15 = new Intent(d.a.a.a.a(3269329012167737637L));
                                    intent15.putExtra(d.a.a.a.a(3269328909088522533L), 281);
                                    this.f4974c.sendBroadcast(intent15);
                                    d2.this.d(y1Var.a(51, this.f4974c, true), this.f4974c);
                                    return;
                                }
                                Log.i(d.a.a.a.a(3269328874728784165L), d.a.a.a.a(3269328827484143909L));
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
                                Intent intent16 = new Intent(d.a.a.a.a(3269328638505582885L));
                                intent16.putExtra(d.a.a.a.a(3269329634937995557L), 273);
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
        String stringExtra = intent.getStringExtra(d.a.a.a.a(3269051660359631141L));
        Log.i(d.a.a.a.a(3269051497150873893L), stringExtra);
        if (intent.hasExtra(d.a.a.a.a(3269052549417861413L)) && intent.hasExtra(d.a.a.a.a(3269052536532959525L))) {
            Log.i(d.a.a.a.a(3269052480698384677L), d.a.a.a.a(3269052433453744421L) + intent.getIntExtra(d.a.a.a.a(3269052390504071461L), 0) + d.a.a.a.a(3269052369029234981L) + intent.getIntExtra(d.a.a.a.a(3269052308899692837L), 0));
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
        intentFilter.addAction(d.a.a.a.a(3269054301764518181L));
        intentFilter.addAction(d.a.a.a.a(3269053073403871525L));
        intentFilter.addAction(d.a.a.a.a(3269052888720277797L));
        intentFilter.addAction(d.a.a.a.a(3269052772756160805L));
        intentFilter.addAction(d.a.a.a.a(3269052673971912997L));
        intentFilter.addAction(d.a.a.a.a(3269053657519423781L));
        intentFilter.addAction(d.a.a.a.a(3269053554440208677L));
        intentFilter.addAction(d.a.a.a.a(3269053408411320613L));
        intentFilter.addAction(d.a.a.a.a(3269053283857269029L));
        intentFilter.addAction(d.a.a.a.a(3269053142123348261L));
        intentFilter.addAction(d.a.a.a.a(3269051875107995941L));
        intentFilter.addAction(d.a.a.a.a(3269051703309304101L));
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
