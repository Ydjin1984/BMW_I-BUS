package com.e39.ak.e39ibus.app;

import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.preference.PreferenceManager;
import android.util.Log;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.Widget.IBUSAppWidget;
import java.util.Arrays;
import java.util.Locale;
import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: IBUSMessageHandling.java */
/* JADX INFO: loaded from: classes.dex */
public class p1 {
    Handler J;
    Context K;
    SharedPreferences M;
    com.e39.ak.e39ibus.app.g3.a N;
    e1 O;
    int P;
    y1 Q;
    private com.e39.ak.e39ibus.app.f3.b S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f5695a = d.a.a.a.a(3269267190408479013L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f5696b = d.a.a.a.a(3269267048674558245L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f5697c = d.a.a.a.a(3269267972092526885L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f5698d = d.a.a.a.a(3269267817473704229L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f5699e = d.a.a.a.a(3269267637085077797L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f5700f = d.a.a.a.a(3269266370069725477L);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f5701g = d.a.a.a.a(3269266215450902821L);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f5702h = d.a.a.a.a(3269266039357243685L);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f5703i = d.a.a.a.a(3269265884738421029L);
    public static final String j = d.a.a.a.a(3269266829631226149L);
    public static final String k = d.a.a.a.a(3269266687897305381L);
    public static final String l = d.a.a.a.a(3269266507508678949L);
    public static final String m = d.a.a.a.a(3269274032291381541L);
    public static final String n = d.a.a.a.a(3269273881967526181L);
    public static final String o = d.a.a.a.a(3269273718758768933L);
    public static final String p = d.a.a.a.a(3269274650766672165L);
    public static final String q = d.a.a.a.a(3269274504737784101L);
    public static final String r = d.a.a.a.a(3269274324349157669L);
    public static final String s = d.a.a.a.a(3269274178320269605L);
    public static final String t = d.a.a.a.a(3269272907009949989L);
    public static final String u = d.a.a.a.a(3269272735211258149L);
    public static final String v = d.a.a.a.a(3269272580592435493L);
    public static final String w = d.a.a.a.a(3269273499715436837L);
    public static final String x = d.a.a.a.a(3269273345096614181L);
    public static final String y = d.a.a.a.a(3269273186182824229L);
    public static final String z = d.a.a.a.a(3269271914872504613L);
    public static final String A = d.a.a.a.a(3269271768843616549L);
    public static final String B = d.a.a.a.a(3269271588454990117L);
    static final String C = d.a.a.a.a(3269271433836167461L);
    static final String D = d.a.a.a.a(3269272378728972581L);
    static final String E = d.a.a.a.a(3269272232700084517L);
    static final String F = d.a.a.a.a(3269272035131588901L);
    static final String G = d.a.a.a.a(3269270793886040357L);
    static final String H = d.a.a.a.a(3269270622087348517L);
    public static boolean I = false;
    CountDownTimer R = new a(2000, 1000);
    String T = d.a.a.a.a(3269265004270125349L);
    x0 L = new x0();

    /* JADX INFO: compiled from: IBUSMessageHandling.java */
    class a extends CountDownTimer {
        a(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            if (com.e39.ak.e39ibus.app.j2.e.e0) {
                com.e39.ak.e39ibus.app.j2.e.e0 = false;
                Intent intent = new Intent(d.a.a.a.a(3269246445716439333L));
                Log.i(d.a.a.a.a(3269246248147943717L), d.a.a.a.a(3269246230968074533L));
                b.o.a.a.b(p1.this.K).d(intent);
            }
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
        }
    }

    /* JADX INFO: compiled from: IBUSMessageHandling.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5705b;

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                o1.g5 = true;
                o1.E();
            }
        }

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.p1$b$b, reason: collision with other inner class name */
        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class RunnableC0144b implements Runnable {
            RunnableC0144b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (!o1.R2) {
                        p1 p1Var = p1.this;
                        if (p1Var.M.getBoolean(p1Var.K.getString(R.string.key_automatic_open), false) && !o1.S2) {
                            o1.o();
                        }
                    }
                    Thread.sleep(1000L);
                    p1 p1Var2 = p1.this;
                    if (p1Var2.M.getBoolean(p1Var2.d(R.string.Key_StopAppIgnitionOff), false)) {
                        System.exit(0);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                o1.c();
            }
        }

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class d extends TimerTask {
            d() {
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.a();
            }
        }

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class e extends TimerTask {
            e() {
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.a();
            }
        }

        b(String str) {
            this.f5705b = str;
        }

        /* JADX WARN: Code duplicated, block: B:154:0x037e A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:157:0x0392 A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:160:0x03a7 A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:645:0x1534 A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:880:0x1c1f A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:882:0x1c25 A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:888:0x1c37 A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:889:0x1c3a A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:892:0x1c68 A[Catch: Exception -> 0x1cc1, TryCatch #16 {Exception -> 0x1cc1, blocks: (B:4:0x000c, B:6:0x0012, B:20:0x004c, B:22:0x0050, B:24:0x0056, B:26:0x005a, B:27:0x005d, B:29:0x0061, B:30:0x0064, B:31:0x0073, B:878:0x1c19, B:880:0x1c1f, B:893:0x1c6d, B:896:0x1c79, B:898:0x1c8c, B:900:0x1c93, B:902:0x1c98, B:903:0x1cbd, B:882:0x1c25, B:884:0x1c2b, B:886:0x1c31, B:888:0x1c37, B:890:0x1c3c, B:892:0x1c68, B:889:0x1c3a, B:33:0x0078, B:35:0x007c, B:37:0x0082, B:39:0x00da, B:43:0x00e3, B:44:0x00e8, B:46:0x00f1, B:48:0x00f5, B:50:0x00f9, B:59:0x010e, B:61:0x0112, B:63:0x0116, B:65:0x011a, B:52:0x00fd, B:54:0x0103, B:56:0x0107, B:58:0x010b, B:41:0x00de, B:66:0x011d, B:68:0x0121, B:70:0x0127, B:71:0x0129, B:73:0x012d, B:75:0x0133, B:92:0x01c4, B:94:0x01c8, B:96:0x01cc, B:98:0x01d1, B:99:0x01f8, B:101:0x01fc, B:104:0x0201, B:106:0x0205, B:108:0x026a, B:109:0x0276, B:110:0x0285, B:112:0x0289, B:113:0x02bb, B:115:0x02bf, B:117:0x02c3, B:118:0x02eb, B:120:0x02f0, B:122:0x02f4, B:124:0x0300, B:126:0x0304, B:128:0x0315, B:130:0x0326, B:132:0x0337, B:137:0x0345, B:139:0x034f, B:141:0x0353, B:144:0x0358, B:146:0x035d, B:148:0x0361, B:150:0x0372, B:153:0x037a, B:154:0x037e, B:155:0x0381, B:157:0x0392, B:158:0x0397, B:160:0x03a7, B:161:0x03b5, B:133:0x033e, B:162:0x03d0, B:164:0x03d4, B:166:0x03d9, B:91:0x01c1, B:167:0x03f0, B:169:0x03f6, B:171:0x03fc, B:173:0x041d, B:175:0x0429, B:176:0x0434, B:177:0x043a, B:179:0x044b, B:181:0x0451, B:183:0x0463, B:184:0x0468, B:186:0x046d, B:188:0x0473, B:193:0x0499, B:189:0x0480, B:191:0x0486, B:192:0x0493, B:194:0x049c, B:195:0x04ac, B:196:0x04db, B:198:0x04e4, B:200:0x04e8, B:202:0x04ec, B:203:0x0523, B:205:0x0534, B:207:0x0538, B:209:0x053e, B:210:0x0555, B:212:0x055b, B:214:0x0568, B:215:0x0596, B:217:0x059a, B:218:0x063a, B:219:0x06ba, B:221:0x06c0, B:223:0x06ce, B:224:0x071f, B:226:0x0726, B:228:0x072a, B:229:0x0745, B:231:0x074b, B:233:0x0750, B:234:0x078a, B:236:0x0790, B:238:0x079a, B:240:0x07db, B:241:0x07e7, B:243:0x07ed, B:244:0x0826, B:246:0x082c, B:248:0x0831, B:249:0x08af, B:251:0x08b5, B:252:0x0912, B:254:0x0918, B:255:0x0977, B:257:0x097d, B:258:0x0986, B:260:0x098c, B:261:0x09c3, B:263:0x09c9, B:265:0x09ce, B:266:0x0a05, B:268:0x0a09, B:270:0x0a0f, B:272:0x0a22, B:273:0x0a24, B:275:0x0a28, B:276:0x0a2a, B:278:0x0a2e, B:280:0x0a32, B:281:0x0a3d, B:282:0x0a43, B:284:0x0a48, B:286:0x0a4c, B:288:0x0a5d, B:290:0x0ab6, B:292:0x0aba, B:293:0x0ac2, B:294:0x0b01, B:296:0x0b05, B:298:0x0b09, B:300:0x0b0f, B:302:0x0b76, B:304:0x0b89, B:306:0x0b8d, B:307:0x0b90, B:316:0x0bae, B:318:0x0bb2, B:320:0x0bb6, B:321:0x0bc3, B:323:0x0bc7, B:325:0x0bcb, B:326:0x0bd5, B:328:0x0bd9, B:330:0x0bea, B:332:0x0bee, B:333:0x0bf1, B:335:0x0bf5, B:336:0x0bf8, B:338:0x0bfc, B:339:0x0bff, B:315:0x0bab, B:340:0x0c02, B:349:0x0c15, B:351:0x0c19, B:353:0x0c1d, B:362:0x0c2e, B:364:0x0c34, B:366:0x0c38, B:368:0x0c3c, B:370:0x0c40, B:377:0x0c5a, B:378:0x0c5d, B:380:0x0c63, B:402:0x0cc2, B:361:0x0c2b, B:403:0x0cc5, B:405:0x0ccb, B:407:0x0ccf, B:409:0x0cd3, B:411:0x0cd7, B:413:0x0cdb, B:415:0x0cdf, B:417:0x0ce3, B:418:0x0ce6, B:420:0x0cec, B:422:0x0cf0, B:423:0x0cf3, B:425:0x0cfd, B:427:0x0d08, B:428:0x0d21, B:430:0x0d25, B:432:0x0d29, B:434:0x0d33, B:435:0x0d61, B:437:0x0d8d, B:438:0x0d8f, B:440:0x0d95, B:442:0x0d99, B:444:0x0d9f, B:447:0x0dab, B:449:0x0daf, B:451:0x0db3, B:452:0x0de3, B:453:0x0de7, B:455:0x0ded, B:457:0x0df4, B:460:0x0e22, B:462:0x0e27, B:463:0x0e40, B:465:0x0e45, B:467:0x0e49, B:469:0x0e4f, B:480:0x0f74, B:482:0x0fa8, B:483:0x0fb1, B:485:0x0fb9, B:487:0x0fbd, B:490:0x0fc2, B:492:0x0fd3, B:493:0x0fd8, B:495:0x0fdc, B:497:0x0fe0, B:499:0x0fe4, B:500:0x0ffd, B:501:0x1000, B:503:0x1004, B:479:0x0f71, B:504:0x1007, B:506:0x100d, B:508:0x1014, B:510:0x1045, B:512:0x1049, B:515:0x104e, B:517:0x1054, B:519:0x1065, B:520:0x106a, B:522:0x107f, B:532:0x10c1, B:535:0x10cf, B:537:0x10d3, B:539:0x10d7, B:541:0x10db, B:531:0x10be, B:348:0x0c12, B:542:0x110d, B:544:0x1114, B:545:0x11a4, B:547:0x11a9, B:549:0x11b1, B:550:0x11b4, B:552:0x11b8, B:554:0x11bf, B:556:0x11c4, B:557:0x11c6, B:559:0x11cc, B:561:0x11d0, B:563:0x11d5, B:564:0x11ec, B:566:0x11f2, B:568:0x11f6, B:570:0x11fb, B:572:0x11fe, B:573:0x123c, B:575:0x1240, B:578:0x1245, B:580:0x124a, B:582:0x128a, B:583:0x1296, B:584:0x12a4, B:586:0x12a9, B:587:0x12db, B:589:0x12df, B:591:0x12e3, B:592:0x130b, B:594:0x1310, B:596:0x1314, B:598:0x131a, B:601:0x1348, B:603:0x1371, B:606:0x1379, B:609:0x13a7, B:610:0x13ce, B:612:0x13df, B:614:0x13e6, B:615:0x1413, B:617:0x1417, B:619:0x141e, B:621:0x1423, B:622:0x1425, B:624:0x1429, B:626:0x142e, B:627:0x1447, B:629:0x144b, B:631:0x1450, B:632:0x148e, B:634:0x1492, B:636:0x1496, B:637:0x14b0, B:639:0x14b5, B:641:0x1507, B:642:0x151f, B:643:0x152f, B:645:0x1534, B:646:0x1566, B:648:0x156a, B:650:0x156e, B:652:0x1597, B:654:0x159b, B:683:0x1661, B:686:0x166d, B:688:0x1673, B:689:0x1676, B:721:0x1743, B:690:0x16b0, B:692:0x16b5, B:694:0x16bb, B:696:0x16c1, B:697:0x16c4, B:656:0x15a1, B:658:0x15a5, B:660:0x15a9, B:662:0x15ad, B:663:0x15ba, B:665:0x15c7, B:667:0x15cb, B:669:0x15d5, B:671:0x15d9, B:673:0x1614, B:675:0x1618, B:677:0x161c, B:679:0x1628, B:680:0x1641, B:682:0x1648, B:722:0x1748, B:724:0x174c, B:726:0x1753, B:728:0x1758, B:730:0x1769, B:731:0x17b1, B:733:0x17b7, B:734:0x17c7, B:736:0x17cd, B:738:0x17d3, B:740:0x17da, B:741:0x17fb, B:743:0x17ff, B:744:0x1810, B:746:0x1816, B:748:0x181d, B:749:0x1822, B:751:0x1830, B:753:0x1837, B:754:0x1841, B:756:0x1848, B:757:0x1854, B:759:0x1858, B:762:0x1886, B:764:0x188b, B:765:0x18b2, B:767:0x18b7, B:768:0x18c0, B:770:0x18ce, B:771:0x195a, B:773:0x1961, B:774:0x199a, B:776:0x19a0, B:778:0x19a7, B:780:0x19b8, B:781:0x19d4, B:783:0x19d8, B:785:0x19df, B:787:0x19e4, B:788:0x19e6, B:790:0x19ea, B:792:0x19ef, B:793:0x1a06, B:795:0x1a0a, B:797:0x1a0e, B:799:0x1a13, B:800:0x1a3a, B:802:0x1a3e, B:804:0x1a42, B:806:0x1a54, B:809:0x1a5c, B:810:0x1a6e, B:812:0x1a72, B:814:0x1aae, B:815:0x1ac6, B:816:0x1ad6, B:818:0x1ada, B:820:0x1ade, B:821:0x1b07, B:823:0x1b0d, B:825:0x1b11, B:826:0x1b43, B:828:0x1b49, B:830:0x1b50, B:831:0x1b56, B:833:0x1b5d, B:835:0x1b62, B:837:0x1b66, B:839:0x1b77, B:840:0x1b7a, B:842:0x1b81, B:844:0x1b99, B:846:0x1b9d, B:848:0x1ba1, B:850:0x1ba5, B:853:0x1baa, B:855:0x1bae, B:856:0x1bb8, B:858:0x1bbc, B:859:0x1bc8, B:861:0x1bcc, B:863:0x1bd0, B:865:0x1bd4, B:867:0x1bd8, B:869:0x1bdc, B:871:0x1be0, B:873:0x1be4, B:875:0x1be8, B:876:0x1bf3, B:877:0x1c00, B:18:0x0048, B:471:0x0e72, B:473:0x0e90, B:475:0x0ed3, B:76:0x0136, B:78:0x013a, B:82:0x018a, B:85:0x0194, B:87:0x0199, B:525:0x1085, B:527:0x10a2, B:698:0x16cb, B:700:0x16cf, B:702:0x16d3, B:704:0x16da, B:706:0x16df, B:708:0x16e5, B:709:0x170a, B:711:0x170e, B:713:0x1712, B:715:0x1717, B:717:0x171e), top: B:916:0x000c, inners: #1, #10, #12, #15 }] */
        /* JADX WARN: Code duplicated, block: B:895:0x1c77 A[ADDED_TO_REGION] */
        @Override // java.lang.Runnable
        public void run() {
            Fragment fragmentH0;
            char c2;
            char c3;
            int i2;
            long j;
            boolean z;
            Intent intent;
            int i3;
            int[] iArrI = o1.i(this.f5705b);
            if (iArrI.length > 4) {
                try {
                    if (o1.R(iArrI) && iArrI.length == iArrI[1] + 2) {
                        try {
                            fragmentH0 = x2.e0 != null ? x2.h0.h0(d.a.a.a.a(3269246115003957541L) + x2.e0.getCurrentItem()) : null;
                        } catch (Error | Exception e2) {
                            e2.printStackTrace();
                        }
                        if (o1.t && o1.f0()) {
                            if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                                com.e39.ak.e39ibus.app.j2.a.W2();
                            }
                            if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                                com.e39.ak.e39ibus.app.j2.a.V2();
                            }
                        }
                        int i4 = 5;
                        switch (iArrI[0]) {
                            case 0:
                                if (iArrI[2] == 128 && iArrI[3] == 84 && o1.q0.equals(d.a.a.a.a(3269247089961533733L))) {
                                    o1.I0(iArrI);
                                    b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269247085666566437L)));
                                }
                                if (iArrI[2] == 63) {
                                    if (iArrI[3] == 160) {
                                        if (iArrI[1] == 3) {
                                            com.e39.ak.e39ibus.app.b1.b.f4798a = true;
                                        }
                                        if (c1.d0 && iArrI.length > 18) {
                                            Intent intent2 = new Intent(c1.k0);
                                            intent2.putExtra(c1.m0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent2);
                                        }
                                        if (i1.f5171b && o1.K1 && iArrI.length < 18) {
                                            Intent intent3 = new Intent(d.a.a.a.a(3269246900982972709L));
                                            intent3.putExtra(d.a.a.a.a(3269246858033299749L), iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent3);
                                            o1.K1 = false;
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.i0) {
                                            int[] iArrCopyOfRange = Arrays.copyOfRange(iArrI, 4, iArrI.length - 1);
                                            int[] iArrCopyOfRange2 = Arrays.copyOfRange(iArrI, 5, iArrI.length - 1);
                                            if (iArrCopyOfRange.length % 2 != 0 && iArrI[4] == iArrCopyOfRange2.length / 2) {
                                                iArrCopyOfRange = iArrCopyOfRange2;
                                            }
                                            Log.i(d.a.a.a.a(3269246810788659493L), com.e39.ak.e39ibus.app.d3.c.a.b(iArrCopyOfRange));
                                            int i5 = 0;
                                            for (int i6 = 0; i6 < iArrCopyOfRange.length / 2; i6++) {
                                                Intent intent4 = new Intent(d.a.a.a.a(3269246763544019237L));
                                                int i7 = i5 + 1;
                                                intent4.putExtra(d.a.a.a.a(3269246712004411685L), new int[]{iArrCopyOfRange[i5], iArrCopyOfRange[i7]});
                                                intent4.putExtra(d.a.a.a.a(3269246686234607909L), iArrCopyOfRange[i7] & 31);
                                                if (i7 == iArrCopyOfRange.length - 1) {
                                                    intent4.putExtra(d.a.a.a.a(3269245479348797733L), true);
                                                    b.o.a.a.b(p1.this.K).d(intent4);
                                                } else {
                                                    b.o.a.a.b(p1.this.K).d(intent4);
                                                    i5 = i7 + 1;
                                                }
                                            }
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.i0) {
                                            Intent intent5 = new Intent(d.a.a.a.a(3269245449284026661L));
                                            intent5.putExtra(d.a.a.a.a(3269245397744419109L), true);
                                            b.o.a.a.b(p1.this.K).d(intent5);
                                            com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                        }
                                    } else if (iArrI[3] == 176 && com.e39.ak.e39ibus.app.r1.c.i0) {
                                        Intent intent6 = new Intent(d.a.a.a.a(3269245320435007781L));
                                        intent6.putExtra(d.a.a.a.a(3269245268895400229L), 0);
                                        intent6.putExtra(d.a.a.a.a(3269245195880956197L), true);
                                        b.o.a.a.b(p1.this.K).d(intent6);
                                    }
                                }
                                if (iArrI[2] == 191) {
                                    if (iArrI[3] == 114) {
                                        o1.q(iArrI[4]);
                                    }
                                    if (iArrI[3] == 118 && iArrI[4] == 2 && o1.l5 && o1.s2.contains(d.a.a.a.a(3269245131456446757L))) {
                                        o1.s1();
                                    }
                                    if (iArrI[3] == 122) {
                                        o1.w1 = 3;
                                        o1.K0(iArrI);
                                        p1 p1Var = p1.this;
                                        if (p1Var.M.getBoolean(p1Var.K.getString(R.string.Key_DoorVolume), false)) {
                                            if (k2.f5419b || k2.f5420c || k2.f5421d || k2.f5422e) {
                                                if (!o1.x) {
                                                    p1.this.N.f(o1.N1);
                                                    o1.x = true;
                                                }
                                            } else if (o1.x) {
                                                p1.this.N.e();
                                                o1.x = false;
                                            }
                                        }
                                        if (!o1.g5 && !o1.R4 && !o1.S2 && o1.L0 == 0 && !o1.a1 && o1.l5) {
                                            if (o1.U4 && !o1.V4) {
                                                o1.T4 = true;
                                                new o1.o().start();
                                            }
                                            new Thread(new a()).start();
                                        }
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269245140046381349L)));
                                    }
                                }
                                if ((iArrI[0] != 128 || iArrI[0] == 91) && (iArrI[2] == 192 || iArrI[2] == 231)) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent7 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent7.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent7);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0 && fragmentH0 != null && (Objects.equals(o1.a(iArrI), d.a.a.a.a(3269257668465983781L)) || (iArrI[3] == 42 && iArrI[4] == 0))) {
                                    Intent intent8 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent8.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent8);
                                }
                                int i8 = iArrI[3];
                                break;
                            case 8:
                                if (iArrI[3] == 124) {
                                    k2.f5425h = true;
                                    p1.this.M.edit().putBoolean(d.a.a.a.a(3269246063464349989L), true).apply();
                                    o1.k1(iArrI);
                                    b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269246037694546213L)));
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent9 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent9.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent9);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent10 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent10.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent10);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent11.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11);
                                }
                                int i9 = iArrI[3];
                                break;
                            case 24:
                                p1.this.L.n();
                                if (iArrI[3] == 57) {
                                    Intent intent12 = new Intent(d.a.a.a.a(3269244439966712101L));
                                    p1.this.L.d(iArrI[5]);
                                    intent12.putExtra(d.a.a.a.a(3269244268168020261L), x0.f6234a);
                                    intent12.putExtra(d.a.a.a.a(3269244190858608933L), p1.this.L.f6236c);
                                    p1.this.L.b(iArrI[7]);
                                    intent12.putExtra(d.a.a.a.a(3269244135024034085L), p1.this.L.f6240g);
                                    p1.this.L.c(iArrI[9], iArrI[10]);
                                    intent12.putExtra(d.a.a.a.a(3269244113549197605L), p1.this.L.f6238e);
                                    intent12.putExtra(d.a.a.a.a(3269244057714622757L), p1.this.L.f6239f);
                                    p1.this.K.sendBroadcast(intent12);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent13 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent13.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent13);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent14 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent14.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent14);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent15 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent15.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent15);
                                }
                                int i10 = iArrI[3];
                                break;
                            case 48:
                                if (z2.d0 != null) {
                                    Fragment fragmentH1 = z2.e0.h0(d.a.a.a.a(3269260713597796645L) + z2.d0.getCurrentItem());
                                    if (z2.d0.getCurrentItem() == 2 && fragmentH1 != null && iArrI.length > 8) {
                                        Intent intent16 = new Intent(d.a.a.a.a(3269260606223614245L));
                                        intent16.putExtra(d.a.a.a.a(3269260451604791589L), iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent16);
                                    }
                                } else if (iArrI.length > 8) {
                                    com.e39.ak.e39ibus.app.r1.a.Y1(iArrI, p1.this.M);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent17 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent17.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent17);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent18 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent18.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent18);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent19 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent19.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent19);
                                }
                                int i11 = iArrI[3];
                                break;
                            case 63:
                                int i12 = iArrI[2];
                                int i13 = iArrI[2];
                                int i14 = iArrI[2];
                                int i15 = iArrI[2];
                                if (iArrI[2] == 208) {
                                    if (iArrI[3] == 12) {
                                        o1.N(iArrI);
                                        p1.this.g(11, null);
                                    }
                                    if (iArrI[3] == 159) {
                                        o1.X();
                                        p1.this.g(11, null);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent110 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent110.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent112 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent112.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent112);
                                }
                                int i16 = iArrI[3];
                                break;
                            case 68:
                                if (iArrI[2] == 191 && iArrI[3] == 116) {
                                    o1.h(iArrI);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent113 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent113.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent114 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent114.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent115 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent115.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent115);
                                }
                                int i17 = iArrI[3];
                                break;
                            case 80:
                                if (p1.this.Q == null) {
                                    Looper.prepare();
                                    p1.this.Q = new y1(p1.this.K);
                                }
                                if (o1.t0() && iArrI[2] == 106 && iArrI[3] == 50) {
                                    int i18 = iArrI[4];
                                    Looper.prepare();
                                    e1 e1Var = new e1(p1.this.K);
                                    p1 p1Var2 = p1.this;
                                    e1Var.d(p1Var2.Q.a(i18, p1Var2.K, false));
                                    Looper.loop();
                                } else if (o1.A5) {
                                    y1 y1Var = p1.this.Q;
                                    y1Var.c(y1Var.b(iArrI), p1.this.L);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent116 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent116.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent116);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent117 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent117.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent117);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent118 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent118.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent118);
                                }
                                int i19 = iArrI[3];
                                break;
                            case 91:
                                if (iArrI[2] == 63 && iArrI[3] == 160 && iArrI.length > 13 && o1.q0.equals(d.a.a.a.a(3269257290508861733L))) {
                                    Intent intent20 = new Intent(d.a.a.a.a(3269257273328992549L));
                                    intent20.putExtra(d.a.a.a.a(3269257118710169893L), String.format(new Locale(o1.S0), d.a.a.a.a(3269258042128138533L), Float.valueOf(o1.x0(iArrI))));
                                    b.o.a.a.b(p1.this.K).d(intent20);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent119 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent119.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent119);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1110 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1110.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1111 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent1111.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111);
                                }
                                int i110 = iArrI[3];
                                break;
                            case 96:
                                if (iArrI[2] == 63) {
                                    c2 = 3;
                                    if (iArrI[3] == 160) {
                                        if (iArrI[1] == 3) {
                                            m2.f5475a = true;
                                        }
                                        if (o1.J1 && iArrI.length > 18) {
                                            Intent intent21 = new Intent(c1.n0);
                                            intent21.putExtra(c1.p0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent21);
                                            o1.J1 = false;
                                        }
                                        if (o1.G1 && iArrI.length < 18) {
                                            Intent intent22 = new Intent(c1.n0);
                                            intent22.putExtra(c1.o0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent22);
                                            Intent intent23 = new Intent(d.a.a.a.a(3269255082895671589L));
                                            intent23.putExtra(d.a.a.a.a(3269255039945998629L), iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent23);
                                            o1.G1 = false;
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.j0) {
                                            int[] iArrCopyOfRange3 = Arrays.copyOfRange(iArrI, 5, iArrI.length - 1);
                                            Log.i(d.a.a.a.a(3269254975521489189L), com.e39.ak.e39ibus.app.d3.c.a.b(iArrCopyOfRange3));
                                            int i20 = 0;
                                            int i21 = 0;
                                            for (int i22 = 0; i22 < iArrCopyOfRange3.length / 3; i22++) {
                                                Intent intent24 = new Intent(d.a.a.a.a(3269254945456718117L));
                                                intent24.putExtra(d.a.a.a.a(3269254893917110565L), i20);
                                                int i23 = i21 + 1;
                                                intent24.putExtra(d.a.a.a.a(3269255941889130789L), new int[]{iArrCopyOfRange3[i21], iArrCopyOfRange3[i23], iArrCopyOfRange3[i21 + 2]});
                                                int i24 = i23 + 1;
                                                intent24.putExtra(d.a.a.a.a(3269255916119327013L), iArrCopyOfRange3[i24]);
                                                i20++;
                                                if (i24 == iArrCopyOfRange3.length - 1) {
                                                    intent24.putExtra(d.a.a.a.a(3269255825925013797L), true);
                                                    b.o.a.a.b(p1.this.K).d(intent24);
                                                    if (iArrI[4] == 0) {
                                                        Intent intent25 = new Intent(d.a.a.a.a(3269255778680373541L));
                                                        intent25.putExtra(d.a.a.a.a(3269255727140765989L), 0);
                                                        intent25.putExtra(d.a.a.a.a(3269255636946452773L), true);
                                                        b.o.a.a.b(p1.this.K).d(intent25);
                                                    }
                                                } else {
                                                    b.o.a.a.b(p1.this.K).d(intent24);
                                                    i21 = i24 + 1;
                                                }
                                            }
                                            if (iArrI[4] == 0) {
                                                Intent intent26 = new Intent(d.a.a.a.a(3269255778680373541L));
                                                intent26.putExtra(d.a.a.a.a(3269255727140765989L), 0);
                                                intent26.putExtra(d.a.a.a.a(3269255636946452773L), true);
                                                b.o.a.a.b(p1.this.K).d(intent26);
                                            }
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.j0) {
                                            Intent intent27 = new Intent(d.a.a.a.a(3269255589701812517L));
                                            intent27.putExtra(d.a.a.a.a(3269255538162204965L), true);
                                            b.o.a.a.b(p1.this.K).d(intent27);
                                            com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                        }
                                        c2 = 3;
                                    }
                                } else {
                                    c2 = 3;
                                }
                                if (iArrI[c2] == 7 || iArrI[c2] == 90) {
                                    if (!com.e39.ak.e39ibus.app.j2.e.e0 && (o1.e1 || o1.M4)) {
                                        com.e39.ak.e39ibus.app.j2.e.e0 = true;
                                        com.e39.ak.e39ibus.app.j2.e.d0 = true;
                                        new com.e39.ak.e39ibus.app.j2.e.m().start();
                                    }
                                    if (o1.S3 + 10000 < System.currentTimeMillis() && o1.U0 && x2.e0.getCurrentItem() != x2.g0 && !o1.R3) {
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269255460852793637L)));
                                        Log.i(d.a.a.a.a(3269254215312277797L), d.a.a.a.a(3269254198132408613L));
                                        o1.x1 = true;
                                        o1.S3 = System.currentTimeMillis();
                                        if (o1.v && !o1.w && o1.y && o1.N1 < p1.this.N.b()) {
                                            b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269254146592801061L)));
                                        }
                                    }
                                    if (iArrI[3] == 90) {
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269254082168291621L)));
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null) {
                                    CountDownTimer countDownTimer = p1.this.R;
                                    if (countDownTimer != null) {
                                        countDownTimer.cancel();
                                    }
                                    Intent intent28 = new Intent(d.a.a.a.a(3269253983384043813L));
                                    intent28.putExtra(d.a.a.a.a(3269253828765221157L), iArrI);
                                    intent28.putExtra(d.a.a.a.a(3269254773658026277L), p1.this.N.d());
                                    b.o.a.a.b(p1.this.K).d(intent28);
                                } else if (iArrI[3] == 7 && o1.e0()) {
                                    CountDownTimer countDownTimer2 = p1.this.R;
                                    if (countDownTimer2 != null) {
                                        countDownTimer2.cancel();
                                    }
                                    p1.this.R.start();
                                }
                                try {
                                    if (o1.M4 && iArrI[2] == 63 && iArrI[3] == 160 && iArrI.length > 13 && o1.f0()) {
                                        Intent intent29 = new Intent(d.a.a.a.a(3269254722118418725L));
                                        intent29.putExtra(d.a.a.a.a(3269254567499596069L), iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent29);
                                    }
                                    if (com.e39.ak.e39ibus.app.j2.e.e0 && o1.e1 && iArrI.length > 8 && iArrI[3] == 160) {
                                        String[] strArrC2 = com.e39.ak.e39ibus.app.j2.e.c2(iArrI);
                                        o1.p(strArrC2[1], strArrC2[0], Integer.valueOf(strArrC2[2]).intValue(), Integer.valueOf(strArrC2[3]).intValue());
                                    }
                                } catch (Exception e3) {
                                    e3.printStackTrace();
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1112 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1112.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1113 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1113.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1114 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent1114.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1114);
                                }
                                int i111 = iArrI[3];
                                break;
                            case 104:
                                if (Objects.equals(o1.d0, d.a.a.a.a(3269245878780756261L)) && iArrI[3] == 35) {
                                    int iY0 = o1.y0(iArrI);
                                    o1.c1 = iY0;
                                    Intent intent30 = new Intent(d.a.a.a.a(3269245848715985189L));
                                    intent30.putExtra(d.a.a.a.a(3269245694097162533L), iY0);
                                    b.o.a.a.b(p1.this.K).d(intent30);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1115 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1115.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1115);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1116 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1116.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1116);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1117 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent1117.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1117);
                                }
                                int i112 = iArrI[3];
                                break;
                            case 106:
                                if (iArrI[3] == 2) {
                                    com.e39.ak.e39ibus.app.f1.a.u = true;
                                    if (iArrI[4] == 1) {
                                        com.e39.ak.e39ibus.app.f1.a.a();
                                    }
                                }
                                if (iArrI[2] == 63) {
                                    c3 = 3;
                                    if (iArrI[3] == 160) {
                                        if (iArrI[1] == 3) {
                                            com.e39.ak.e39ibus.app.b1.f.f4856g = true;
                                        }
                                        if (o1.q0() && o1.I1 && iArrI.length > 18) {
                                            Intent intent31 = new Intent(c1.e0);
                                            intent31.putExtra(c1.f0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent31);
                                        }
                                        if (o1.o0() && o1.u && iArrI.length < 18 && iArrI.length > 5) {
                                            Intent intent32 = new Intent(c1.e0);
                                            intent32.putExtra(c1.g0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent32);
                                            Intent intent33 = new Intent(d.a.a.a.a(3269254546024759589L));
                                            intent33.putExtra(d.a.a.a.a(3269254503075086629L), iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent33);
                                            o1.u = false;
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.k0) {
                                            for (int i25 = 0; i25 < iArrI[4]; i25++) {
                                                Intent intent34 = new Intent(d.a.a.a.a(3269254455830446373L));
                                                int i26 = i4 + 1;
                                                intent34.putExtra(d.a.a.a.a(3269254404290838821L), new int[]{iArrI[i4], iArrI[i26]});
                                                intent34.putExtra(d.a.a.a.a(3269254344161296677L), iArrI[i26] & 31);
                                                i4 = i26 + 1;
                                                if (i25 == iArrI[4] - 1) {
                                                    intent34.putExtra(d.a.a.a.a(3269253154455355685L), true);
                                                }
                                                b.o.a.a.b(p1.this.K).d(intent34);
                                            }
                                            if (iArrI[4] == 0) {
                                                Intent intent35 = new Intent(d.a.a.a.a(3269253107210715429L));
                                                intent35.putExtra(d.a.a.a.a(3269253055671107877L), 0);
                                                intent35.putExtra(d.a.a.a.a(3269252965476794661L), true);
                                                b.o.a.a.b(p1.this.K).d(intent35);
                                            }
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.k0) {
                                            Intent intent36 = new Intent(d.a.a.a.a(3269252918232154405L));
                                            intent36.putExtra(d.a.a.a.a(3269252866692546853L), true);
                                            b.o.a.a.b(p1.this.K).d(intent36);
                                            com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                        }
                                        if (iArrI[1] == 7 && com.e39.ak.e39ibus.app.f1.a.f5063i && o1.m0()) {
                                            Fragment fragmentH2 = y2.f0.h0(d.a.a.a.a(3269252823742873893L) + y2.d0.getCurrentItem());
                                            if (y2.d0.getCurrentItem() == 0 && fragmentH2 != null) {
                                                Intent intent37 = new Intent(d.a.a.a.a(3269252699188822309L));
                                                intent37.putExtra(d.a.a.a.a(3269253644081627429L), iArrI[4]);
                                                b.o.a.a.b(p1.this.K).d(intent37);
                                            }
                                        }
                                        c3 = 3;
                                    }
                                    if (iArrI[0] != 128) {
                                        if (iArrI[0] == 128) {
                                            b2.f4872e = false;
                                        } else {
                                            b2.f4872e = false;
                                        }
                                        Intent intent1118 = new Intent(d.a.a.a.a(3269257741480427813L));
                                        intent1118.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent1118);
                                        if (iArrI[3] == 33) {
                                            b2.b(iArrI[0]);
                                        }
                                    } else {
                                        if (iArrI[0] == 128) {
                                            b2.f4872e = false;
                                        } else {
                                            b2.f4872e = false;
                                        }
                                        Intent intent1119 = new Intent(d.a.a.a.a(3269257741480427813L));
                                        intent1119.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent1119);
                                        if (iArrI[3] == 33) {
                                            b2.b(iArrI[0]);
                                        }
                                    }
                                    if (x2.e0.getCurrentItem() == x2.j0) {
                                        Intent intent11110 = new Intent(d.a.a.a.a(3269257651286114597L));
                                        intent11110.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent11110);
                                    }
                                    int i113 = iArrI[3];
                                } else {
                                    c3 = 3;
                                }
                                if (iArrI[c3] == 53 && fragmentH0 == null) {
                                    Fragment fragmentH3 = y2.f0.h0(d.a.a.a.a(3269253463693000997L) + y2.d0.getCurrentItem());
                                    if (y2.d0.getCurrentItem() == 0 && fragmentH3 != null) {
                                        Intent intent38 = new Intent(d.a.a.a.a(3269253356318818597L));
                                        intent38.putExtra(d.a.a.a.a(3269260898281390373L), iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent38);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11111 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent11111.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11112 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent11112.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11113 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent11113.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11113);
                                }
                                int i114 = iArrI[3];
                                break;
                            case 118:
                                if (iArrI[3] == 57) {
                                    Intent intent39 = new Intent(d.a.a.a.a(3269243997585080613L));
                                    p1.this.L.d(iArrI[5]);
                                    String strA = d.a.a.a.a(3269244925298016549L);
                                    x0 x0Var = p1.this.L;
                                    intent39.putExtra(strA, x0.f6234a);
                                    intent39.putExtra(d.a.a.a.a(3269244882348343589L), p1.this.L.f6236c);
                                    p1.this.L.b(iArrI[7]);
                                    intent39.putExtra(d.a.a.a.a(3269244809333899557L), p1.this.L.f6240g);
                                    p1.this.L.c(iArrI[9], iArrI[10]);
                                    intent39.putExtra(d.a.a.a.a(3269244770679193893L), p1.this.L.f6238e);
                                    intent39.putExtra(d.a.a.a.a(3269244732024488229L), p1.this.L.f6239f);
                                    p1.this.K.sendBroadcast(intent39);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11114 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent11114.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11115 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent11115.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11115);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11116 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent11116.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11116);
                                }
                                int i115 = iArrI[3];
                                break;
                            case 128:
                                if (iArrI[2] == 191 && iArrI[3] == 17) {
                                    o1.w1 = 35;
                                    o1.L0 = o1.w0(iArrI[4]);
                                    o1.R4 = false;
                                    if (o1.L0 == 1) {
                                        com.e39.ak.e39ibus.app.f1.a.f5056b = false;
                                    }
                                    if (o1.L0 > 0) {
                                        o1.b3 = false;
                                    }
                                    if (o1.L0 == 3) {
                                        if (o1.V4) {
                                            o1.T4 = true;
                                            new o1.o().start();
                                        }
                                        o1.M0 = System.currentTimeMillis();
                                    }
                                    if (o1.L0 == 1 && o1.a3 == 2) {
                                        p1 p1Var3 = p1.this;
                                        if (p1Var3.M.getBoolean(p1Var3.d(R.string.Key_DaytimeCalculationActive), false)) {
                                            String strA2 = d.a.a.a.a(3269249830150668581L);
                                            StringBuilder sb = new StringBuilder();
                                            sb.append(d.a.a.a.a(3269249757136224549L));
                                            p1 p1Var4 = p1.this;
                                            sb.append(p1Var4.M.getBoolean(p1Var4.K.getString(R.string.Key_CHLHUndergroundParking), false));
                                            sb.append(d.a.a.a.a(3269249692711715109L));
                                            sb.append(x1.f6244a);
                                            Log.i(strA2, sb.toString());
                                            p1 p1Var5 = p1.this;
                                            if (!p1Var5.M.getBoolean(p1Var5.K.getString(R.string.Key_CHLHUndergroundParking), false) || x1.f6244a) {
                                                com.e39.ak.e39ibus.app.t1.c.G(Double.parseDouble(p1.this.M.getString(d.a.a.a.a(3269249619697271077L), d.a.a.a.a(3269249563862696229L))), Double.parseDouble(p1.this.M.getString(d.a.a.a.a(3269249572452630821L), d.a.a.a.a(3269249520913023269L))));
                                            } else {
                                                com.e39.ak.e39ibus.app.t1.c.G(0.0d, 0.0d);
                                            }
                                        }
                                    }
                                    if (o1.L0 == 0 && !o1.R4 && o1.a3 > o1.L0) {
                                        String strA3 = d.a.a.a.a(3269249495143219493L);
                                        StringBuilder sb2 = new StringBuilder();
                                        sb2.append(d.a.a.a.a(3269249473668383013L));
                                        sb2.append(String.valueOf(o1.S2));
                                        sb2.append(d.a.a.a.a(3269249417833808165L));
                                        p1 p1Var6 = p1.this;
                                        sb2.append(String.valueOf(p1Var6.M.getBoolean(p1Var6.K.getString(R.string.key_automatic_open), false)));
                                        sb2.append(d.a.a.a.a(3269250440036024613L));
                                        sb2.append(String.valueOf(o1.R2));
                                        Log.i(strA3, sb2.toString());
                                        if (!o1.R2) {
                                            p1 p1Var7 = p1.this;
                                            if (p1Var7.M.getBoolean(p1Var7.K.getString(R.string.key_automatic_open), false) && !o1.S2) {
                                                o1.o();
                                            }
                                        }
                                        new Thread(new RunnableC0144b()).start();
                                        if (o1.z5) {
                                            try {
                                                o1.s(o1.y5);
                                            } catch (Error | Exception e4) {
                                                e4.printStackTrace();
                                            }
                                        }
                                        if (o1.Y4 && o1.a3 != 0) {
                                            new Thread(new c()).start();
                                        }
                                        if (o1.U4 && !o1.l5) {
                                            o1.T4 = false;
                                            new o1.m().start();
                                        }
                                        if (o1.l5 && o1.s2.contains(d.a.a.a.a(3269250401381318949L)) && o1.a1) {
                                            o1.s1();
                                        }
                                        if (com.e39.ak.e39ibus.app.j2.a.J0) {
                                            com.e39.ak.e39ibus.app.j2.a.Z2();
                                        }
                                        if (com.e39.ak.e39ibus.app.j2.a.L0) {
                                            com.e39.ak.e39ibus.app.j2.a.a3();
                                        }
                                        o1.b3 = true;
                                    }
                                }
                                if (Arrays.equals(iArrI, o1.Q4)) {
                                    try {
                                        o1.Q0();
                                    } catch (Error | Exception e5) {
                                        e5.printStackTrace();
                                    }
                                }
                                if (o1.L0 > 0 && !o1.R4) {
                                    if (o1.t5) {
                                        try {
                                            o1.N5.cancel();
                                        } catch (Error | Exception e6) {
                                            e6.printStackTrace();
                                        }
                                    }
                                    if (o1.o0() && o1.L0 == 3 && com.e39.ak.e39ibus.app.f1.a.f5055a && !com.e39.ak.e39ibus.app.f1.a.f5056b) {
                                        com.e39.ak.e39ibus.app.f1.a.f5056b = true;
                                        try {
                                            new Timer().schedule(new d(), com.e39.ak.e39ibus.app.f1.a.s * 1000);
                                        } catch (Error | Exception e7) {
                                            e7.printStackTrace();
                                        }
                                    }
                                    if (o1.b0() && !o1.a1) {
                                        try {
                                            if (!Objects.equals(o1.l2, d.a.a.a.a(3269250375611515173L)) && o1.m2 != 0) {
                                                UsbService.w(o1.j(d.a.a.a.a(3269250371316547877L), 0, true), true);
                                                o1.l1(o1.z1(0, true), true);
                                            }
                                            if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                                                com.e39.ak.e39ibus.app.j2.a.W2();
                                            }
                                            if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                                                com.e39.ak.e39ibus.app.j2.a.V2();
                                            }
                                            if (o1.r0()) {
                                                new Timer().schedule(new e(), com.e39.ak.e39ibus.app.f1.a.s * 1000);
                                            }
                                            o1.a1 = true;
                                        } catch (Error | Exception e8) {
                                            e8.printStackTrace();
                                        }
                                    }
                                }
                                if (o1.L0 >= o1.H2 && ((o1.e3 || o1.d3 || o1.i3 || o1.j3) && !o1.n.f5554d && !o1.k3)) {
                                    o1.f();
                                }
                                if (o1.L0 < o1.H2 && o1.k3) {
                                    o1.e();
                                }
                                o1.a3 = o1.L0;
                                if (iArrI[3] == 19) {
                                    o1.L0(iArrI, p1.this.K);
                                    if (o1.L3) {
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269250384201449765L)));
                                    }
                                    if (o1.R0 && o1.n1 && x2.e0.getCurrentItem() != x2.g0) {
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269250225287659813L)));
                                        Log.i(d.a.a.a.a(3269250044899033381L), d.a.a.a.a(3269250027719164197L));
                                    }
                                    Intent intent40 = new Intent(d.a.a.a.a(3269249958999687461L));
                                    intent40.putExtra(d.a.a.a.a(3269248713459171621L), true);
                                    b.o.a.a.b(p1.this.K).d(intent40);
                                    if (o1.Q0 == 'R') {
                                        boolean z2 = o1.J3;
                                    }
                                    if (o1.I3 == 'R' && o1.J3 && o1.Q0 != 'R' && x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null && o1.R3 && o1.x1) {
                                        Intent intent41 = new Intent(d.a.a.a.a(3269248679099433253L));
                                        Log.i(d.a.a.a.a(3269248481530937637L), d.a.a.a.a(3269248464351068453L));
                                        b.o.a.a.b(p1.this.K).d(intent41);
                                        o1.x1 = false;
                                    }
                                    o1.I3 = o1.Q0;
                                }
                                if (iArrI[3] == 21) {
                                    o1.U(iArrI);
                                    if (z2.d0 != null) {
                                        Fragment fragmentH4 = z2.e0.h0(d.a.a.a.a(3269248352681918757L) + z2.d0.getCurrentItem());
                                        if (z2.d0.getCurrentItem() == 0 && fragmentH4 != null && iArrI.length > 8) {
                                            b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269249310459625765L)));
                                        }
                                    }
                                }
                                if (iArrI[1] == 5 && iArrI[2] == 191 && iArrI[3] == 24) {
                                    int[] iArrH0 = o1.H0(iArrI);
                                    Intent intent42 = new Intent(d.a.a.a.a(3269249160135770405L));
                                    p1 p1Var8 = p1.this;
                                    if (p1Var8.M.getBoolean(p1Var8.d(R.string.Key_LowBCCalc), false)) {
                                        try {
                                            p1 p1Var9 = p1.this;
                                            if (p1Var9.M.getString(p1Var9.d(R.string.Key_LowBCAVG), d.a.a.a.a(3269249005516947749L)).length() > 0) {
                                                p1 p1Var10 = p1.this;
                                                j = Long.parseLong(p1Var10.M.getString(p1Var10.d(R.string.Key_LowBCAVG), d.a.a.a.a(3269248984042111269L)));
                                                i2 = p1.this.M.getInt(p1.this.d(R.string.Key_LowBCAVG) + d.a.a.a.a(3269248992632045861L), 0);
                                            } else {
                                                i2 = 0;
                                                j = 0;
                                            }
                                            int i27 = i2 + 1;
                                            long j2 = j + ((long) iArrH0[0]);
                                            p1.this.M.edit().putString(p1.this.d(R.string.Key_LowBCAVG), String.valueOf(j2)).apply();
                                            float f2 = ((10 * j2) / ((long) i27)) / 10.0f;
                                            intent42.putExtra(d.a.a.a.a(3269248945387405605L), String.valueOf(f2));
                                            p1.this.M.edit().putString(p1.this.d(R.string.Key_LowBCAVG), String.valueOf(j2)).apply();
                                            p1.this.M.edit().putString(d.a.a.a.a(3269256487349977381L), String.valueOf(f2)).apply();
                                            p1.this.M.edit().putInt(p1.this.d(R.string.Key_LowBCAVG) + d.a.a.a.a(3269256418630500645L), i27).apply();
                                        } catch (Exception e9) {
                                            e9.printStackTrace();
                                        }
                                    }
                                    intent42.putExtra(d.a.a.a.a(3269256388565729573L), String.valueOf(iArrH0[0]));
                                    intent42.putExtra(d.a.a.a.a(3269256242536841509L), String.valueOf(iArrH0[1]));
                                    b.o.a.a.b(p1.this.K).d(intent42);
                                    if (o1.P5) {
                                        o1.r(iArrH0[0], p1.this.N);
                                    }
                                    o1.K4 = iArrH0[0];
                                    if (!d2.f4965b && ((!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1) && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269256087918018853L)))) {
                                        o1.v(o1.K4);
                                    }
                                    if (iArrH0[0] == 0 && o1.S4) {
                                        if (o1.s) {
                                            b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269256044968345893L)));
                                        }
                                        o1.S4 = false;
                                    } else if (iArrH0[0] > 0) {
                                        o1.S4 = true;
                                    }
                                }
                                if (iArrI[2] == 191 && iArrI[3] == 25) {
                                    o1.b1 = o1.E0(iArrI);
                                    Intent intent43 = new Intent(d.a.a.a.a(3269257071465529637L));
                                    intent43.putExtra(d.a.a.a.a(3269256916846706981L), o1.b1);
                                    b.o.a.a.b(p1.this.K).d(intent43);
                                    if (!d2.f4965b && ((!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1) && o1.e0() && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269256745048015141L)))) {
                                        o1.d(o1.b1);
                                    }
                                }
                                p1 p1Var11 = p1.this;
                                String strA4 = o1.a(iArrI);
                                p1 p1Var12 = p1.this;
                                p1Var11.h(strA4, iArrI, p1Var12.f(p1Var12.K));
                                if (o1.L0 < 2 || o1.S >= 20) {
                                    try {
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269256710688276773L)));
                                        if (o1.y) {
                                            b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269256620493963557L)));
                                        }
                                    } catch (Exception e10) {
                                        e10.printStackTrace();
                                    }
                                    com.e39.ak.e39ibus.app.j2.e.e0 = false;
                                    if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null && o1.U0 && !o1.P0 && o1.x1) {
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269256581839257893L)));
                                        Log.i(d.a.a.a.a(3269255284759134501L), d.a.a.a.a(3269255267579265317L));
                                        o1.x1 = false;
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11117 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent11117.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11117);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11118 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent11118.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11118);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11119 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent11119.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11119);
                                }
                                int i116 = iArrI[3];
                                break;
                            case 138:
                                if (iArrI[2] == 139 && iArrI[1] >= 4) {
                                    Intent intent44 = new Intent(d.a.a.a.a(3269258003473432869L));
                                    intent44.putExtra(d.a.a.a.a(3269257848854610213L), iArrI[4]);
                                    intent44.putExtra(d.a.a.a.a(3269257793020035365L), iArrI[3]);
                                    b.o.a.a.b(p1.this.K).d(intent44);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111110 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111110.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111111 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111111.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent111112 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent111112.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111112);
                                }
                                int i117 = iArrI[3];
                                break;
                            case 170:
                                char c4 = 1;
                                com.e39.ak.e39ibus.app.t1.c.f6088g = true;
                                if (iArrI[2] == 171) {
                                    if (com.e39.ak.e39ibus.app.t1.b.f6076d) {
                                        if (iArrI[1] == 3) {
                                            com.e39.ak.e39ibus.app.t1.b.f6077e = (byte) iArrI[3];
                                            Log.i(d.a.a.a.a(3269261396497596709L), String.valueOf((int) com.e39.ak.e39ibus.app.t1.b.f6077e) + d.a.a.a.a(3269261340663021861L) + Arrays.toString(iArrI));
                                        } else {
                                            Log.e(d.a.a.a.a(3269261323483152677L), Arrays.toString(iArrI));
                                        }
                                        c4 = 1;
                                    }
                                    if (iArrI[c4] == 3 && iArrI[3] == 255) {
                                        Log.i(d.a.a.a.a(3269261250468708645L), d.a.a.a.a(3269261224698904869L));
                                        com.e39.ak.e39ibus.app.t1.d.f0 = false;
                                    }
                                    if (iArrI[3] == 8) {
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                        com.e39.ak.e39ibus.app.t1.c.a(iArrI, p1.this.K);
                                        if (com.e39.ak.e39ibus.app.t1.c.f6089h) {
                                            Log.e(d.a.a.a.a(3269261151684460837L), d.a.a.a.a(3269261113029755173L));
                                            b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269261009950540069L)));
                                        }
                                        if (com.e39.ak.e39ibus.app.t1.d.d0) {
                                            Intent intent45 = new Intent(d.a.a.a.a(3269259382157934885L));
                                            intent45.putExtra(d.a.a.a.a(3269260348525576485L), com.e39.ak.e39ibus.app.d3.c.a.a(new byte[]{(byte) iArrI[4], (byte) iArrI[5], (byte) iArrI[6], (byte) iArrI[7], (byte) iArrI[8], (byte) iArrI[9], (byte) iArrI[10], (byte) iArrI[11], (byte) iArrI[12], (byte) iArrI[13], (byte) iArrI[14], (byte) iArrI[15]}));
                                            b.o.a.a.b(p1.this.K).d(intent45);
                                            com.e39.ak.e39ibus.app.t1.d.d0 = false;
                                        } else {
                                            Bundle bundle = new Bundle();
                                            String strA5 = d.a.a.a.a(3269260945526030629L);
                                            p1 p1Var13 = p1.this;
                                            bundle.putString(strA5, p1Var13.M.getString(p1Var13.K.getString(R.string.Key_ComingHomeTimeEvening), d.a.a.a.a(3269259798769762597L)));
                                            String strA6 = d.a.a.a.a(3269259755820089637L);
                                            p1 p1Var14 = p1.this;
                                            bundle.putString(strA6, p1Var14.M.getString(p1Var14.K.getString(R.string.Key_ComingHomeTimeMorning), d.a.a.a.a(3269259717165383973L)));
                                            Intent intent46 = new Intent(d.a.a.a.a(3269259708575449381L));
                                            intent46.putExtra(d.a.a.a.a(3269259575431463205L), bundle);
                                            b.o.a.a.b(p1.this.K).d(intent46);
                                            Log.i(d.a.a.a.a(3269259485237149989L), d.a.a.a.a(3269259425107607845L) + bundle.toString());
                                        }
                                    }
                                    if (iArrI[3] == 209) {
                                        int i28 = (iArrI[4] * 256) + iArrI[5];
                                        com.e39.ak.e39ibus.app.t1.d.g0 = i28;
                                        if (i28 < 65535) {
                                            Bundle bundleM = com.e39.ak.e39ibus.app.t1.c.m(iArrI);
                                            Intent intent47 = new Intent(d.a.a.a.a(3269260305575903525L));
                                            intent47.putExtra(d.a.a.a.a(3269260189611786533L), bundleM);
                                            b.o.a.a.b(p1.this.K).d(intent47);
                                            Log.i(d.a.a.a.a(3269260155252048165L), d.a.a.a.a(3269260095122506021L) + bundleM.toString());
                                        }
                                    }
                                    v1.h0 = true;
                                    if (iArrI[3] == 2 && iArrI[4] == 0) {
                                        b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269260047877865765L)));
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                    }
                                    int i29 = iArrI[3];
                                    if (iArrI[3] == 0 && iArrI.length > 8) {
                                        UsbService.T = true;
                                        String strY = com.e39.ak.e39ibus.app.t1.c.y(iArrI);
                                        com.e39.ak.e39ibus.app.t1.b.f6073a = strY;
                                        Intent intent48 = new Intent(d.a.a.a.a(3269259944798650661L));
                                        intent48.putExtra(d.a.a.a.a(3269258729322905893L), strY);
                                        Log.i(d.a.a.a.a(3269258682078265637L), strY);
                                        b.o.a.a.b(p1.this.K).d(intent48);
                                    }
                                    if (iArrI[3] == 224) {
                                        UsbService.T = true;
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                        if (iArrI.length > 10) {
                                            Bundle bundleV = com.e39.ak.e39ibus.app.t1.c.v(iArrI, p1.this.K);
                                            Intent intent49 = new Intent(d.a.a.a.a(3269258617653756197L));
                                            intent49.putExtra(d.a.a.a.a(3269258484509770021L), bundleV);
                                            b.o.a.a.b(p1.this.K).d(intent49);
                                            Log.i(d.a.a.a.a(3269258458739966245L), bundleV.toString());
                                            if (!com.e39.ak.e39ibus.app.t1.c.f6087f) {
                                                bundleV.containsKey(d.a.a.a.a(3269258398610424101L));
                                            }
                                        }
                                    }
                                    if (iArrI[3] == 236) {
                                        Bundle bundleN = com.e39.ak.e39ibus.app.t1.c.n(iArrI);
                                        Intent intent50 = new Intent(d.a.a.a.a(3269258368545653029L));
                                        intent50.putExtra(d.a.a.a.a(3269258235401666853L), bundleN);
                                        b.o.a.a.b(p1.this.K).d(intent50);
                                        Log.i(d.a.a.a.a(3269259240424014117L), bundleN.toString());
                                    }
                                    if (iArrI[3] == 33 && iArrI.length > 14) {
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                        com.e39.ak.e39ibus.app.t1.c.b(iArrI, p1.this.K);
                                        Intent intent51 = new Intent(d.a.a.a.a(3269259180294471973L));
                                        intent51.putExtra(d.a.a.a.a(3269259029970616613L), com.e39.ak.e39ibus.app.d3.c.a.a(new byte[]{(byte) iArrI[4], (byte) iArrI[5], (byte) iArrI[6], (byte) iArrI[7], (byte) iArrI[8], (byte) iArrI[9], (byte) iArrI[10], (byte) iArrI[11], (byte) iArrI[12], (byte) iArrI[13], (byte) iArrI[14]}));
                                        b.o.a.a.b(p1.this.K).d(intent51);
                                    }
                                    if (iArrI[3] == 49) {
                                        com.e39.ak.e39ibus.app.t1.c.c(p1.this.K, iArrI);
                                        Intent intent52 = new Intent(d.a.a.a.a(3269259021380682021L));
                                        intent52.putExtra(d.a.a.a.a(3269258888236695845L), iArrI[4] + 1);
                                        intent52.putExtra(d.a.a.a.a(3269258845287022885L), com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{iArrI[4], iArrI[5], iArrI[6], iArrI[7], iArrI[8], iArrI[9]}));
                                        b.o.a.a.b(p1.this.K).d(intent52);
                                    }
                                    if (iArrI[3] == 65) {
                                        com.e39.ak.e39ibus.app.t1.c.e(iArrI);
                                        Intent intent53 = new Intent(d.a.a.a.a(3269258819517219109L));
                                        intent53.putExtra(d.a.a.a.a(3269257569681735973L), com.e39.ak.e39ibus.app.d3.c.a.a(new byte[]{(byte) iArrI[4], (byte) iArrI[5], (byte) iArrI[6], (byte) iArrI[7], (byte) iArrI[8], (byte) iArrI[9], (byte) iArrI[10], (byte) iArrI[11]}));
                                        b.o.a.a.b(p1.this.K).d(intent53);
                                    }
                                    if (iArrI[3] == 241) {
                                        com.e39.ak.e39ibus.app.t1.c.d(iArrI[4], p1.this.K);
                                    }
                                    if (iArrI[3] == 187) {
                                        Intent intent54 = new Intent(d.a.a.a.a(3269257561091801381L));
                                        intent54.putExtra(d.a.a.a.a(3269257406472978725L), iArrI[5]);
                                        intent54.putExtra(d.a.a.a.a(3269257342048469285L), iArrI[4]);
                                        b.o.a.a.b(p1.this.K).d(intent54);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111113 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111113.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111114 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111114.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent111115 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent111115.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111115);
                                }
                                int i118 = iArrI[3];
                                break;
                            case 200:
                                if (Objects.equals(o1.d0, d.a.a.a.a(3269244671894946085L)) && iArrI[3] == 35) {
                                    Intent intent55 = new Intent(d.a.a.a.a(3269244659010044197L));
                                    if (com.e39.ak.e39ibus.app.j2.a.L1) {
                                        StringBuilder sb3 = new StringBuilder();
                                        while (i4 < iArrI.length - 1) {
                                            if (iArrI[i4] == 168) {
                                                sb3.append(d.a.a.a.a(3269244504391221541L));
                                            } else if (iArrI[i4] == 162) {
                                                sb3.append(d.a.a.a.a(3269244478621417765L));
                                            } else {
                                                sb3.append((char) iArrI[i4]);
                                            }
                                            i4++;
                                        }
                                        intent55.putExtra(d.a.a.a.a(3269244487211352357L), sb3.toString());
                                    }
                                    int iV0 = o1.v0(iArrI);
                                    Log.i(d.a.a.a.a(3269252136548106533L), String.valueOf(iV0));
                                    o1.c1 = iV0;
                                    intent55.putExtra(d.a.a.a.a(3269252097893400869L), iV0);
                                    b.o.a.a.b(p1.this.K).d(intent55);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111116 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111116.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111116);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111117 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111117.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111117);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent111118 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent111118.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111118);
                                }
                                int i119 = iArrI[3];
                                break;
                            case 208:
                                if (iArrI[2] == 191 && iArrI[3] == 91) {
                                    o1.w1 = 40;
                                    o1.n.d(iArrI[4]);
                                    o1.n.c(iArrI[5]);
                                    o1.n.a(iArrI[6]);
                                    o1.n.b(iArrI[7]);
                                    p1.this.g(11, null);
                                    Log.i(d.a.a.a.a(3269251943274578213L), d.a.a.a.a(3269251926094709029L) + o1.n.v + d.a.a.a.a(3269251848785297701L) + o1.n.w);
                                    if ((!o1.n.w && !o1.n.v) || (iArrI[6] & 4) == 4) {
                                        o1.k(iArrI[4]);
                                    }
                                    p1.this.c();
                                    if ((o1.e3 || o1.d3 || o1.i3 || o1.j3) && o1.L0 >= o1.H2 && !o1.n.f5554d && !o1.k3) {
                                        o1.f();
                                    }
                                    if ((o1.n.f5555e || o1.n.f5554d) && o1.k3) {
                                        o1.e();
                                    }
                                }
                                if (iArrI[2] == 63 && iArrI[3] == 162) {
                                    com.e39.ak.e39ibus.app.b1.c.f4810a = false;
                                }
                                if (iArrI[2] == 63 && iArrI[3] == 160) {
                                    com.e39.ak.e39ibus.app.b1.c.f4810a = true;
                                    try {
                                        if (z2.d0 != null) {
                                            Fragment fragmentH5 = z2.e0.h0(d.a.a.a.a(3269251792950722853L) + z2.d0.getCurrentItem());
                                            p1 p1Var15 = p1.this;
                                            if (z2.d0.getCurrentItem() == (p1Var15.M.getString(p1Var15.K.getString(R.string.Key_BMWModel), d.a.a.a.a(3269251668396671269L)).equals(d.a.a.a.a(3269251651216802085L)) ? 2 : 3) && fragmentH5 != null && iArrI.length > 20) {
                                                Intent intent56 = new Intent(d.a.a.a.a(3269251634036932901L));
                                                intent56.putExtra(d.a.a.a.a(3269252553159934245L), iArrI);
                                                b.o.a.a.b(p1.this.K).d(intent56);
                                            }
                                        }
                                    } catch (Exception e11) {
                                        e11.printStackTrace();
                                    }
                                    if (i1.f5171b && o1.H1 && iArrI.length < 18) {
                                        Intent intent57 = new Intent(d.a.a.a.a(3269252407131046181L));
                                        intent57.putExtra(d.a.a.a.a(3269252329821634853L), iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent57);
                                        o1.H1 = false;
                                    }
                                    if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.g0) {
                                        for (int i30 = 0; i30 < iArrI[4]; i30++) {
                                            Log.i(d.a.a.a.a(3269252282576994597L), iArrI[i4] + d.a.a.a.a(3269252273987060005L));
                                            Intent intent58 = new Intent(d.a.a.a.a(3269252269692092709L));
                                            int i31 = i4 + 1;
                                            intent58.putExtra(d.a.a.a.a(3269252218152485157L), new int[]{iArrI[i4], iArrI[i31]});
                                            intent58.putExtra(d.a.a.a.a(3269252158022943013L), iArrI[i31] & 31);
                                            i4 = i31 + 1;
                                            if (i30 == iArrI[4] - 1) {
                                                intent58.putExtra(d.a.a.a.a(3269250985496871205L), true);
                                            }
                                            b.o.a.a.b(p1.this.K).d(intent58);
                                        }
                                        if (iArrI[4] == 0) {
                                            Intent intent59 = new Intent(d.a.a.a.a(3269250921072361765L));
                                            intent59.putExtra(d.a.a.a.a(3269250869532754213L), 0);
                                            intent59.putExtra(d.a.a.a.a(3269250796518310181L), true);
                                            b.o.a.a.b(p1.this.K).d(intent59);
                                        }
                                    }
                                    if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.g0) {
                                        Intent intent60 = new Intent(d.a.a.a.a(3269250732093800741L));
                                        intent60.putExtra(d.a.a.a.a(3269250680554193189L), true);
                                        b.o.a.a.b(p1.this.K).d(intent60);
                                        com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                    }
                                    if (iArrI.length > 20 && com.e39.ak.e39ibus.app.j2.a.I0) {
                                        o1.w1 = 10;
                                        o1.l(iArrI);
                                        if (iArrI.length <= 26 || o1.O0 || (!(Objects.equals(o1.d0, d.a.a.a.a(3269250637604520229L)) || Objects.equals(o1.d0, d.a.a.a.a(3269250577474978085L))) || Objects.equals(o1.q0, d.a.a.a.a(3269250568885043493L)))) {
                                            if (o1.c1 <= 0) {
                                                z = false;
                                            }
                                            o1.d1 = o1.C0(iArrI);
                                            if (!d2.f4965b && (!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1)) {
                                                if (iArrI.length > 26 && !o1.O0 && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269250551705174309L))) {
                                                    i3 = o1.c1;
                                                    if (i3 == -500 && z) {
                                                        o1.n(i3);
                                                    } else {
                                                        o1.n(0);
                                                    }
                                                }
                                                if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269250517345435941L))) {
                                                    o1.B(o1.d1);
                                                }
                                            }
                                            intent = new Intent(d.a.a.a.a(3269251582497325349L));
                                            if (z) {
                                                intent.putExtra(d.a.a.a.a(3269251427878502693L), o1.c1);
                                            }
                                            intent.putExtra(d.a.a.a.a(3269251273259680037L), o1.d1);
                                            b.o.a.a.b(p1.this.K).d(intent);
                                            com.e39.ak.e39ibus.app.j2.a.I0 = false;
                                        } else {
                                            o1.c1 = o1.B0(iArrI);
                                        }
                                        z = true;
                                        o1.d1 = o1.C0(iArrI);
                                        if (!d2.f4965b) {
                                            if (iArrI.length > 26) {
                                                i3 = o1.c1;
                                                if (i3 == -500) {
                                                    o1.n(0);
                                                } else {
                                                    o1.n(0);
                                                }
                                            }
                                            if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269250517345435941L))) {
                                                o1.B(o1.d1);
                                            }
                                        }
                                        intent = new Intent(d.a.a.a.a(3269251582497325349L));
                                        if (z) {
                                            intent.putExtra(d.a.a.a.a(3269251427878502693L), o1.c1);
                                        }
                                        intent.putExtra(d.a.a.a.a(3269251273259680037L), o1.d1);
                                        b.o.a.a.b(p1.this.K).d(intent);
                                        com.e39.ak.e39ibus.app.j2.a.I0 = false;
                                    }
                                    if (c1.c0 && iArrI.length > 18) {
                                        Intent intent61 = new Intent(c1.h0);
                                        intent61.putExtra(c1.j0, iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent61);
                                    }
                                }
                                if (iArrI[2] == 128 && iArrI[3] == 84) {
                                    String[] strArrI0 = o1.I0(iArrI);
                                    b.o.a.a.b(p1.this.K).d(new Intent(d.a.a.a.a(3269251101460988197L)));
                                    if (com.e39.ak.e39ibus.app.j2.a.K0) {
                                        com.e39.ak.e39ibus.app.j2.a.K0 = false;
                                        if (!Objects.equals(strArrI0[0], o1.Q)) {
                                            o1.R = d.a.a.a.a(3269249834445635877L);
                                        }
                                    }
                                }
                                o1.w1 = 34;
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111119 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent111119.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111119);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1111110 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1111110.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1111111 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent1111111.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111111);
                                }
                                int i1110 = iArrI[3];
                                break;
                            default:
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1111112 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1111112.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1111113 = new Intent(d.a.a.a.a(3269257741480427813L));
                                    intent1111113.putExtra(d.a.a.a.a(3269257720005591333L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1111114 = new Intent(d.a.a.a.a(3269257651286114597L));
                                    intent1111114.putExtra(d.a.a.a.a(3269265176068817189L), iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111114);
                                }
                                int i1111 = iArrI[3];
                                break;
                        }
                    }
                } catch (Exception e12) {
                    e12.printStackTrace();
                }
            }
        }
    }

    public p1(Context context, Handler handler) {
        this.K = context;
        this.M = PreferenceManager.getDefaultSharedPreferences(context);
        com.e39.ak.e39ibus.app.f3.b bVar = new com.e39.ak.e39ibus.app.f3.b();
        this.S = bVar;
        this.N = new com.e39.ak.e39ibus.app.g3.a(bVar, context);
        this.J = handler;
        this.O = new e1(this.K);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        if (MainActivity.y.getBoolean(this.K.getString(R.string.Key_AutomaticThemeChange), false)) {
            if (!MainActivity.x.equals(d.a.a.a.a(3269268835380953381L)) && !o1.n.f5554d && !o1.n.f5555e) {
                this.T = MainActivity.x;
                MainActivity.x = d.a.a.a.a(3269268792431280421L);
                MainActivity.y.edit().putString(d(R.string.Key_Theme), d.a.a.a.a(3269268783841345829L)).apply();
                if (o1.s) {
                    com.e39.ak.e39ibus.app.j2.a.B0 = true;
                    return;
                } else {
                    b.o.a.a.b(this.K).d(new Intent(d.a.a.a.a(3269268740891672869L)));
                    return;
                }
            }
            if (MainActivity.x.equals(d.a.a.a.a(3269267465286385957L))) {
                if (o1.n.f5554d || o1.n.f5555e) {
                    MainActivity.y.edit().putString(d(R.string.Key_Theme), this.T).apply();
                    MainActivity.x = this.T;
                    if (o1.s) {
                        com.e39.ak.e39ibus.app.j2.a.B0 = true;
                    } else {
                        b.o.a.a.b(this.K).d(new Intent(d.a.a.a.a(3269267456696451365L)));
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String d(int i2) {
        return this.K.getString(i2);
    }

    public void e(String str) {
        new Thread(new b(str)).start();
    }

    public boolean f(Context context) {
        return PreferenceManager.getDefaultSharedPreferences(context).getBoolean(d.a.a.a.a(3269269720144216357L), false);
    }

    public void g(int i2, int[] iArr) {
        if (this.J == null) {
            Log.e(d.a.a.a.a(3269267263422923045L), d.a.a.a.a(3269267224768217381L));
            return;
        }
        Message message = new Message();
        message.obj = iArr;
        message.what = i2;
        this.J.sendMessage(message);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x008d  */
    public void h(String str, int[] iArr, boolean z2) {
        byte b2;
        int i2;
        int iRound;
        int i3;
        try {
            try {
                Intent intent = new Intent(d.a.a.a.a(3269264896895942949L));
                intent.putExtra(d.a.a.a.a(3269265798839075109L), AppWidgetManager.getInstance(this.K).getAppWidgetIds(new ComponentName(this.K, (Class<?>) IBUSAppWidget.class)));
                Intent intent2 = new Intent(d.a.a.a.a(3269265760184369445L));
                if (z2) {
                    this.K.sendBroadcast(intent);
                }
                int iHashCode = str.hashCode();
                byte b3 = -1;
                if (iHashCode != -1567754070) {
                    if (iHashCode != 78032) {
                        if (iHashCode == 140201720 && str.equals(d.a.a.a.a(3269265554025939237L))) {
                            b2 = 2;
                        } else {
                            b2 = -1;
                        }
                    } else if (str.equals(d.a.a.a.a(3269265605565546789L))) {
                        b2 = 0;
                    } else {
                        b2 = -1;
                    }
                } else if (str.equals(d.a.a.a.a(3269265588385677605L))) {
                    b2 = 1;
                } else {
                    b2 = -1;
                }
                if (b2 == 0) {
                    String strM = o1.m(iArr);
                    b2 b2Var = new b2();
                    o1.W(iArr, strM);
                    switch (strM.hashCode()) {
                        case -1552781131:
                            if (strM.equals(d.a.a.a.a(3269264188226339109L))) {
                                b3 = 4;
                            }
                            break;
                        case -359148522:
                            if (strM.equals(d.a.a.a.a(3269265425176920357L))) {
                                b3 = 1;
                            }
                            break;
                        case -359148521:
                            if (strM.equals(d.a.a.a.a(3269265369342345509L))) {
                                b3 = 2;
                            }
                            break;
                        case 78727453:
                            if (strM.equals(d.a.a.a.a(3269264231176012069L))) {
                                b3 = 3;
                            }
                            break;
                        case 1989569876:
                            if (strM.equals(d.a.a.a.a(3269265476716527909L))) {
                                b3 = 0;
                            }
                            break;
                    }
                    if (b3 != 0) {
                        try {
                            if (b3 == 1) {
                                String strC = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                intent2.putExtra(d.a.a.a.a(3269263848923922725L), strC);
                                if (!strC.isEmpty() && (strC.contains(d.a.a.a.a(3269264768046924069L)) || strC.contains(d.a.a.a.a(3269264776636858661L)))) {
                                    this.M.edit().putString(d.a.a.a.a(3269264750867054885L), strC).apply();
                                }
                            } else if (b3 == 2) {
                                String strC2 = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                if (!strC2.isEmpty() && (strC2.contains(d.a.a.a.a(3269264664967708965L)) || strC2.contains(d.a.a.a.a(3269264673557643557L)))) {
                                    intent2.putExtra(d.a.a.a.a(3269264647787839781L), strC2);
                                    this.M.edit().putString(d.a.a.a.a(3269264501758951717L), strC2).apply();
                                }
                            } else if (b3 == 3) {
                                String strC3 = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                if (!strC3.isEmpty()) {
                                    intent2.putExtra(d.a.a.a.a(3269264415859605797L), strC3);
                                    this.M.edit().putString(d.a.a.a.a(3269264235470979365L), strC3).apply();
                                }
                            } else if (b3 == 4) {
                                String strC4 = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                if (!strC4.isEmpty() && (strC4.contains(d.a.a.a.a(3269263097304645925L)) || strC4.contains(d.a.a.a.a(3269263071534842149L)))) {
                                    intent2.putExtra(d.a.a.a.a(3269263080124776741L), strC4);
                                    this.M.edit().putString(d.a.a.a.a(3269262925505954085L), strC4).apply();
                                }
                            }
                        } catch (Exception unused) {
                        }
                    } else if (com.e39.ak.e39ibus.app.j2.a.D0) {
                        intent2.putExtra(d.a.a.a.a(3269264149571633445L), String.valueOf(o1.e2));
                    } else {
                        intent2.putExtra(d.a.a.a.a(3269264007837712677L), o1.W(iArr, strM));
                    }
                } else if (b2 == 1) {
                    int iG0 = o1.G0(iArr);
                    intent2.putExtra(d.a.a.a.a(3269262856786477349L), iG0);
                    if (this.M.getBoolean(this.K.getString(R.string.Key_SaveLatestOBCData), false)) {
                        this.M.edit().putString(d.a.a.a.a(3269262684987785509L), String.valueOf(iG0)).apply();
                    }
                } else if (b2 == 2) {
                    if (iArr.length > 11) {
                        iRound = o1.F0(iArr);
                        int i4 = this.M.getInt(d(R.string.Key_Cons1UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons1UsedFuel), 1) : 0;
                        int i5 = this.M.getInt(d(R.string.Key_Cons2UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons2UsedFuel), 1) : 0;
                        int i6 = this.M.getInt(d(R.string.Key_AVGUsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_AVGUsedFuel), 1) : 0;
                        int i7 = this.P;
                        if (iRound < i7) {
                            i4 += i7 - iRound;
                            i5 += i7 - iRound;
                            i6 += i7 - iRound;
                        }
                        this.M.edit().putInt(d(R.string.Key_Cons1UsedFuel), i4).apply();
                        this.M.edit().putInt(d(R.string.Key_Cons2UsedFuel), i5).apply();
                        this.M.edit().putInt(d(R.string.Key_AVGUsedFuel), i6).apply();
                        Log.i(d.a.a.a.a(3269262603383406885L), d.a.a.a.a(3269263677125230885L) + this.P + d.a.a.a.a(3269263655650394405L) + iRound);
                        Log.i(d.a.a.a.a(3269263647060459813L), d.a.a.a.a(3269263586930917669L) + i4 + d.a.a.a.a(3269263595520852261L) + i5 + d.a.a.a.a(3269263565456081189L) + i6);
                        if (this.M.getBoolean(d(R.string.Key_LowBCCalc), false)) {
                            if (i4 == 0 || i5 == 0) {
                                i4 = 1;
                                i5 = 1;
                            }
                            try {
                                int i8 = this.M.getInt(d(R.string.Key_Cons1DrivDistance), 1) > 1 ? this.M.getInt(d(R.string.Key_Cons1DrivDistance), 1) : 1;
                                i3 = this.M.getInt(d(R.string.Key_Cons2DrivDistance), 1) > 1 ? this.M.getInt(d(R.string.Key_Cons2DrivDistance), 1) : 1;
                                float fRound = Math.round((i4 / i8) * 1000.0f) / 10.0f;
                                float fRound2 = Math.round((i5 / i3) * 1000.0f) / 10.0f;
                                int i9 = (i8 / i4) * iRound;
                                String strValueOf = String.valueOf(fRound);
                                String strValueOf2 = String.valueOf(fRound2);
                                String strValueOf3 = String.valueOf(i9);
                                if (!Objects.equals(o1.S0, d.a.a.a.a(3269263552571179301L)) && !Objects.equals(o1.S0, d.a.a.a.a(3269263548276212005L))) {
                                    strValueOf = strValueOf.replace(d.a.a.a.a(3269263535391310117L), d.a.a.a.a(3269263543981244709L));
                                    strValueOf2 = strValueOf2.replace(d.a.a.a.a(3269263518211440933L), d.a.a.a.a(3269263526801375525L));
                                    strValueOf3 = strValueOf3.replace(d.a.a.a.a(3269263501031571749L), d.a.a.a.a(3269263509621506341L));
                                }
                                intent2.putExtra(d.a.a.a.a(3269263483851702565L), strValueOf);
                                intent2.putExtra(d.a.a.a.a(3269263337822814501L), strValueOf2);
                                intent2.putExtra(d.a.a.a.a(3269263157434188069L), strValueOf3);
                                Log.i(d.a.a.a.a(3269261911893672229L), d.a.a.a.a(3269261860354064677L) + strValueOf + d.a.a.a.a(3269261813109424421L) + strValueOf2 + d.a.a.a.a(3269261791634587941L) + strValueOf3);
                                this.M.edit().putString(d.a.a.a.a(3269261752979882277L), String.valueOf(fRound)).apply();
                                this.M.edit().putString(d.a.a.a.a(3269261667080536357L), String.valueOf(fRound2)).apply();
                                this.M.edit().putString(d.a.a.a.a(3269261581181190437L), String.valueOf(i9)).apply();
                            } catch (Exception e2) {
                                e2.printStackTrace();
                            }
                        }
                    } else {
                        try {
                            float fFloatValue = Float.valueOf(this.M.getString(d.a.a.a.a(3269261508166746405L), d.a.a.a.a(3269262521779028261L)).replace(d.a.a.a.a(3269262530368962853L), d.a.a.a.a(3269262504599159077L))).floatValue();
                            int iIntValue = Integer.valueOf(this.M.getString(d.a.a.a.a(3269262513189093669L), d.a.a.a.a(3269262457354518821L))).intValue();
                            i2 = (int) ((fFloatValue / 100.0f) * iIntValue);
                            try {
                                Log.i(d.a.a.a.a(3269262431584715045L), d.a.a.a.a(3269262405814911269L) + fFloatValue + d.a.a.a.a(3269262392930009381L) + iIntValue + d.a.a.a.a(3269262375750140197L) + i2);
                                iRound = Objects.equals(com.e39.ak.e39ibus.app.j2.a.y0, d.a.a.a.a(3269262358570271013L)) ? o1.t2 ? Math.round(i2 * 0.264172f) : Math.round(i2 * 0.219969f) : i2;
                                try {
                                    o1.J = String.valueOf(iRound);
                                    int i10 = this.M.getInt(d(R.string.Key_Cons1UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons1UsedFuel), 1) : 1;
                                    int i11 = this.M.getInt(d(R.string.Key_Cons2UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons2UsedFuel), 1) : 1;
                                    i3 = this.M.getInt(d(R.string.Key_AVGUsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_AVGUsedFuel), 1) : 1;
                                    int i12 = this.P;
                                    if (iRound < i12) {
                                        i10 += i12 - iRound;
                                        i11 += i12 - iRound;
                                        i3 += i12 - iRound;
                                    }
                                    this.M.edit().putInt(d(R.string.Key_Cons1UsedFuel), i10).apply();
                                    this.M.edit().putInt(d(R.string.Key_Cons2UsedFuel), i11).apply();
                                    this.M.edit().putInt(d(R.string.Key_AVGUsedFuel), i3).apply();
                                } catch (Exception e3) {
                                    i2 = iRound;
                                    e = e3;
                                    e.printStackTrace();
                                    iRound = i2;
                                }
                            } catch (Exception e4) {
                                e = e4;
                            }
                        } catch (Exception e5) {
                            e = e5;
                            i2 = 0;
                        }
                    }
                    this.P = iRound;
                    int i13 = iRound + this.M.getInt(d.a.a.a.a(3269262341390401829L), 0);
                    intent2.putExtra(d.a.a.a.a(3269262272670925093L), i13);
                    if (this.M.getBoolean(this.K.getString(R.string.Key_SaveLatestOBCData), false)) {
                        this.M.edit().putString(d.a.a.a.a(3269262113757135141L), String.valueOf(i13)).apply();
                    }
                }
                b.o.a.a.b(this.K).d(intent2);
            } catch (Exception e6) {
                e = e6;
                e.printStackTrace();
            }
        } catch (Error e7) {
            e = e7;
            e.printStackTrace();
        }
    }
}
