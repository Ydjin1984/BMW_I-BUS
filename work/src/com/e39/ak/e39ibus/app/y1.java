package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.media.AudioManager;
import android.os.SystemClock;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.KeyEvent;

/* JADX INFO: compiled from: MFLControl.java */
/* JADX INFO: loaded from: classes.dex */
public class y1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static long f6274a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    boolean f6275b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    e1 f6276c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    Context f6277d;

    public y1(Context context) {
        this.f6276c = new e1(context);
        this.f6277d = context;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0044  */
    public String a(int i2, Context context, boolean z) {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        int i3 = 1;
        boolean z2 = o1.D0(i2, 1, 3) == 0;
        int i4 = Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_DSPVolumeSteps), "5"));
        int i5 = com.e39.ak.e39ibus.app.f1.a.f5061g;
        if (i5 != 87 || !z2) {
            i3 = i4;
        } else if (i4 == 5) {
            i3 = 2;
        } else if (i4 != 2) {
            if (i4 == 7) {
                i3 = 3;
            } else if (i4 == 10) {
                i3 = 7;
            } else {
                i3 = i4;
            }
        }
        if (z2) {
            i3 *= -1;
        }
        int i6 = i5 + i3;
        com.e39.ak.e39ibus.app.f1.a.f5061g = i6;
        if (i6 > 87) {
            com.e39.ak.e39ibus.app.f1.a.f5061g = 87;
        }
        if (com.e39.ak.e39ibus.app.f1.a.f5061g < 0) {
            com.e39.ak.e39ibus.app.f1.a.f5061g = 0;
        }
        if (z2) {
            return context.getString(R.string.DSP_level_decrease) + " " + String.valueOf(com.e39.ak.e39ibus.app.f1.a.f5061g);
        }
        return context.getString(R.string.DSP_level_increase) + " " + String.valueOf(com.e39.ak.e39ibus.app.f1.a.f5061g);
    }

    String b(int[] iArr) {
        if (iArr[3] == 59) {
            if (iArr[4] == 1) {
                return "NEXT";
            }
            if (iArr[4] == 17) {
                return "FASTFORWARD";
            }
            if (iArr[4] == 33) {
                return "FF_RELEASE";
            }
            if (iArr[4] == 8) {
                return "PREVIOUS";
            }
            if (iArr[4] == 24) {
                return "FASTREVERSE";
            }
            if (iArr[4] == 40) {
                return "FR_RELEASE";
            }
            if (iArr[4] == 128) {
                return "CALL";
            }
            return (iArr[4] == 64 || iArr[4] == 2) ? "R/T" : "";
        }
        if (iArr[3] != 50) {
            if (iArr[2] != 200) {
                return "";
            }
            if (iArr[3] == 1) {
                UsbService.w(o1.l0(new int[]{200, 4, 255, 2, 0, 0}), false);
            }
            return "";
        }
        if (iArr[4] == 17) {
            if (System.currentTimeMillis() - f6274a <= 200) {
                return "";
            }
            f6274a = System.currentTimeMillis();
            return "VOLUME UP";
        }
        if (iArr[4] != 16) {
            return "";
        }
        if (System.currentTimeMillis() - f6274a <= 200) {
            return "";
        }
        f6274a = System.currentTimeMillis();
        return "VOLUME DOWN";
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:120:0x03bd  */
    /* JADX WARN: Code duplicated, block: B:40:0x0131  */
    /* JADX WARN: Code duplicated, block: B:57:0x018c  */
    public void c(String str, x0 x0Var) {
        byte b2;
        String string;
        Log.i("MFL", str);
        SystemClock.uptimeMillis();
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(this.f6277d);
        boolean z = defaultSharedPreferences.getBoolean(this.f6277d.getString(R.string.Key_PX5PX3Device), true);
        this.f6275b = z;
        int i2 = 7;
        if (z) {
            Intent intent = new Intent("com.microntek.irkeyDown");
            PackageManager packageManager = this.f6277d.getPackageManager();
            String strA = "keyCode";
            String strA2 = "";
            switch (str.hashCode()) {
                case -491148553:
                    if (!str.equals("PREVIOUS")) {
                        b2 = -1;
                    } else {
                        b2 = 8;
                    }
                    break;
                case -407867703:
                    if (!str.equals("FASTFORWARD")) {
                        b2 = -1;
                    } else {
                        b2 = 4;
                    }
                    break;
                case 80343:
                    if (!str.equals("R/T")) {
                        b2 = -1;
                    } else {
                        b2 = 1;
                    }
                    break;
                case 2060894:
                    if (!str.equals("CALL")) {
                        b2 = -1;
                    } else {
                        b2 = 0;
                    }
                    break;
                case 2392819:
                    if (!str.equals("NEXT")) {
                        b2 = -1;
                    } else {
                        b2 = 3;
                    }
                    break;
                case 75902422:
                    if (!str.equals("PAUSE")) {
                        b2 = -1;
                    } else {
                        b2 = 2;
                    }
                    break;
                case 658282849:
                    if (!str.equals("VOLUME UP")) {
                        b2 = -1;
                    } else {
                        b2 = 9;
                    }
                    break;
                case 1113380724:
                    if (!str.equals("FR_RELEASE")) {
                        b2 = -1;
                    } else {
                        b2 = 6;
                    }
                    break;
                case 1249120744:
                    if (!str.equals("VOLUME DOWN")) {
                        b2 = -1;
                    } else {
                        b2 = 10;
                    }
                    break;
                case 1327997800:
                    if (!str.equals("FF_RELEASE")) {
                        b2 = -1;
                    } else {
                        b2 = 5;
                    }
                    break;
                case 1369124582:
                    if (!str.equals("FASTREVERSE")) {
                        b2 = -1;
                    } else {
                        b2 = 7;
                    }
                    break;
                default:
                    b2 = -1;
                    break;
            }
            switch (b2) {
                case 0:
                    strA2 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_TalkButton), String.valueOf(316));
                    string = strA2;
                    break;
                case 1:
                    strA2 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_RTButton), String.valueOf(256));
                    string = strA2;
                    break;
                case 2:
                    intent.putExtra(strA, 257);
                    this.f6277d.sendBroadcast(intent);
                    string = strA2;
                    break;
                case 3:
                    strA2 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_NextButton), String.valueOf(300));
                    string = strA2;
                    break;
                case 4:
                    strA2 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_NextButtonLong), String.valueOf(302));
                    string = strA2;
                    break;
                case 5:
                case 6:
                default:
                    string = strA2;
                    break;
                case 7:
                    strA2 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_PreviousButtonLong), String.valueOf(301));
                    string = strA2;
                    break;
                case 8:
                    strA2 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_PreviousButton), String.valueOf(299));
                    string = strA2;
                    break;
                case 9:
                    string = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_VolumeUpButton), String.valueOf(273));
                    if (com.e39.ak.e39ibus.app.f1.a.t && string.equals(String.valueOf(273))) {
                        strA2 = "";
                        UsbService.w(com.e39.ak.e39ibus.app.f1.a.b(Integer.parseInt(defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_DSPVolumeSteps), "5")), false), false);
                        this.f6276c.a();
                        this.f6276c.c(a(51, this.f6277d, true));
                        string = strA2;
                    }
                    break;
                case 10:
                    string = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_VolumeDownButton), String.valueOf(281));
                    if (com.e39.ak.e39ibus.app.f1.a.t && string.equals(String.valueOf(281))) {
                        strA2 = "";
                        int i3 = Integer.parseInt(defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_DSPVolumeSteps), "5"));
                        if (com.e39.ak.e39ibus.app.f1.a.f5061g != 87) {
                            i2 = i3;
                        } else if (i3 == 5) {
                            i2 = 2;
                        } else if (i3 == 2) {
                            i2 = 1;
                        } else if (i3 == 7) {
                            i2 = 3;
                        } else if (i3 != 10) {
                            i2 = i3;
                        }
                        UsbService.w(com.e39.ak.e39ibus.app.f1.a.b(i2, true), false);
                        this.f6276c.a();
                        this.f6276c.c(a(50, this.f6277d, true));
                        string = strA2;
                    }
                    break;
            }
            if (string.isEmpty()) {
                return;
            }
            try {
                intent.putExtra(strA, Integer.parseInt(string));
                this.f6277d.sendBroadcast(intent);
                return;
            } catch (NumberFormatException unused) {
                if (string.equals("android.intent.action.VOICE_ASSIST")) {
                    this.f6277d.startActivity(new Intent("android.intent.action.VOICE_ASSIST"));
                    return;
                }
                Intent launchIntentForPackage = packageManager.getLaunchIntentForPackage(string);
                if (launchIntentForPackage != null) {
                    launchIntentForPackage.addFlags(268435456);
                    this.f6277d.getApplicationContext().startActivity(launchIntentForPackage);
                    return;
                }
                return;
            }
        }
        AudioManager audioManager = (AudioManager) this.f6277d.getSystemService("audio");
        if (audioManager == null) {
            System.out.println("no player activ");
            return;
        }
        int streamVolume = audioManager.getStreamVolume(3);
        audioManager.getStreamVolume(0);
        String strA3 = "";
        switch (str.hashCode()) {
            case -491148553:
                if (!str.equals("PREVIOUS")) {
                    i2 = -1;
                } else {
                    i2 = 4;
                }
                break;
            case -407867703:
                if (!str.equals("FASTFORWARD")) {
                    i2 = -1;
                } else {
                    i2 = 5;
                }
                break;
            case 80343:
                if (!str.equals("R/T")) {
                    i2 = -1;
                } else {
                    i2 = 1;
                }
                break;
            case 2060894:
                if (!str.equals("CALL")) {
                    i2 = -1;
                } else {
                    i2 = 0;
                }
                break;
            case 2392819:
                if (!str.equals("NEXT")) {
                    i2 = -1;
                } else {
                    i2 = 3;
                }
                break;
            case 75902422:
                if (!str.equals("PAUSE")) {
                    i2 = -1;
                } else {
                    i2 = 2;
                }
                break;
            case 658282849:
                if (!str.equals("VOLUME UP")) {
                    i2 = -1;
                } else {
                    i2 = 9;
                }
                break;
            case 1113380724:
                if (!str.equals("FR_RELEASE")) {
                    i2 = -1;
                } else {
                    i2 = 8;
                }
                break;
            case 1249120744:
                if (!str.equals("VOLUME DOWN")) {
                    i2 = -1;
                } else {
                    i2 = 10;
                }
                break;
            case 1327997800:
                if (!str.equals("FF_RELEASE")) {
                    i2 = -1;
                }
                break;
            case 1369124582:
                if (!str.equals("FASTREVERSE")) {
                    i2 = -1;
                } else {
                    i2 = 6;
                }
                break;
            default:
                i2 = -1;
                break;
        }
        switch (i2) {
            case 0:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_TalkButton), String.valueOf(316));
                if (strA3.equals(String.valueOf(316))) {
                    strA3 = "android.intent.action.DIAL";
                }
                break;
            case 1:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_RTButton), String.valueOf(256));
                if (strA3.equals(String.valueOf(256))) {
                    strA3 = "android.intent.action.MAIN";
                }
                break;
            case 2:
                audioManager.dispatchMediaKeyEvent(new KeyEvent(0, 85));
                audioManager.dispatchMediaKeyEvent(new KeyEvent(1, 85));
                break;
            case 3:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_NextButton), String.valueOf(300));
                if (strA3.equals(String.valueOf(300))) {
                    if (!x0.f6234a) {
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(0, 87));
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(1, 87));
                    } else {
                        x0Var.h();
                        strA3 = "";
                    }
                }
                break;
            case 4:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_PreviousButton), String.valueOf(299));
                if (strA3.equals(String.valueOf(299))) {
                    if (!x0.f6234a) {
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(0, 88));
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(1, 88));
                    } else {
                        x0Var.j();
                        strA3 = "";
                    }
                }
                break;
            case 5:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_NextButtonLong), String.valueOf(302));
                if (strA3.equals(String.valueOf(302))) {
                    if (!x0.f6234a) {
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(0, 90));
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(1, 90));
                    } else {
                        x0Var.e();
                        strA3 = "";
                    }
                }
                break;
            case 6:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_PreviousButtonLong), String.valueOf(301));
                if (strA3.equals(String.valueOf(301))) {
                    if (!x0.f6234a) {
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(0, 89));
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(1, 89));
                    } else {
                        x0Var.f();
                        strA3 = "";
                    }
                }
                break;
            case 7:
            case 8:
                if (defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_PreviousButtonLong), String.valueOf(89)).equals(String.valueOf(301)) && defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_NextButtonLong), String.valueOf(90)).equals(String.valueOf(302))) {
                    if (!x0.f6234a) {
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(0, 126));
                        audioManager.dispatchMediaKeyEvent(new KeyEvent(1, 126));
                    } else {
                        x0Var.m();
                    }
                }
                break;
            case 9:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_VolumeUpButton), String.valueOf(273));
                if (strA3.equals(String.valueOf(273))) {
                    audioManager.setStreamVolume(3, streamVolume + 1, 1);
                    strA3 = "";
                }
                break;
            case 10:
                strA3 = defaultSharedPreferences.getString(this.f6277d.getString(R.string.Key_VolumeDownButton), String.valueOf(281));
                if (strA3.equals(String.valueOf(281))) {
                    audioManager.setStreamVolume(3, streamVolume - 1, 1);
                    strA3 = "";
                }
                break;
        }
        if (strA3.isEmpty()) {
            return;
        }
        try {
            Intent intent2 = new Intent(strA3);
            if (strA3.equals("android.intent.action.MAIN")) {
                intent2.addCategory("android.intent.category.APP_MUSIC");
            }
            this.f6277d.startActivity(intent2);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }
}
