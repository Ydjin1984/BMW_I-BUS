package com.e39.ak.e39ibus.app.t1;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.o1;
import d.a.a.a;
import java.nio.ByteBuffer;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Collections;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.TimeZone;

/* JADX INFO: compiled from: V7ReslerCommands.java */
/* JADX INFO: loaded from: classes.dex */
public class c {
    public static boolean f6082a = false;
    public static Context f6090i;
    public static SharedPreferences j;
    public static String f6083b = "";
    public static String f6084c = "";
    public static String f6085d = "";
    public static String f6086e = "";
    public static boolean f6087f = false;
    public static boolean f6088g = false;
    public static boolean f6089h = false;
    static boolean k = false;

    public static void A(int i2) {
        UsbService.w(o1.l0(new int[]{171, 4, 170, 49, i2, 0}), false);
    }

    public static void B(int i2, int i3) {
        UsbService.w(o1.l0(new int[]{171, 5, 170, 209, i2, i3, 0}), false);
    }

    public static void C(String str, String str2, boolean z, String str3, boolean z2, boolean z3, boolean z4, boolean z5, boolean z6, boolean z7) {
        boolean z8 = false;
        boolean z9 = true;
        if (!str2.equals("1")) {
            if (!str2.equals("2")) {
                if (str2.equals("3")) {
                    z8 = true;
                }
            }
            N(str, z8, z9, z, F(str3, z2, z3, z4, z5, z6, z7), j.getString(x(R.string.Key_ComingHomeTimeEvening), "18:00"), j.getString(x(R.string.Key_ComingHomeTimeMorning), "8:00"));
        }
        z8 = true;
        z9 = false;
        N(str, z8, z9, z, F(str3, z2, z3, z4, z5, z6, z7), j.getString(x(R.string.Key_ComingHomeTimeEvening), "18:00"), j.getString(x(R.string.Key_ComingHomeTimeMorning), "8:00"));
    }

    public static void D(String str, Object obj, Context context) {
        String string;
        f6090i = context;
        j = PreferenceManager.getDefaultSharedPreferences(context);
        String string2 = x(R.string.Key_MirrorSettings).equals(str) ? obj.toString() : j.getString(x(R.string.Key_MirrorSettings), "0");
        boolean z = x(R.string.Key_MirrorViceVersa).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorViceVersa), false);
        boolean z2 = x(R.string.Key_OldGMType).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_OldGMType), false);
        boolean z3 = x(R.string.Key_MirrorUnfoldingIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorUnfoldingIgnition), false);
        boolean z4 = x(R.string.Key_CHLHIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHLHIgnition), false);
        boolean z5 = x(R.string.Key_CHStartDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHStartDoor), false);
        boolean z6 = x(R.string.Key_LHStopDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_LHStopDoor), false);
        if ((x(R.string.Key_BMWModel) + "_bus").equals(str)) {
            string = obj.toString();
        } else {
            string = j.getString(x(R.string.Key_BMWModel) + "_bus", "E39");
        }
        C(string, x(R.string.Key_AuxVentType).equals(str) ? obj.toString() : j.getString(x(R.string.Key_AuxVentType), "0"), x(R.string.Key_HeatingOrVentilation).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HeatingOrVentilation), false), string2, z, z2, z3, z4, z5, z6);
    }

    public static int[] E(String str, String str2) {
        int[] iArr = new int[4];
        String[] strArrSplit = str.split(":");
        String[] strArrSplit2 = str2.split(":");
        int i2 = Integer.parseInt(strArrSplit[0]);
        int i3 = Integer.parseInt(strArrSplit2[0]);
        int i4 = Integer.parseInt(strArrSplit[1]);
        int i5 = Integer.parseInt(strArrSplit2[1]);
        boolean z = (i2 * 60) + i4 > (i3 * 60) + i5;
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i2);
        calendar.set(12, i4);
        Calendar calendar2 = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i6 = calendar2.get(11);
        int i7 = calendar2.get(12);
        Calendar calendar3 = Calendar.getInstance();
        calendar3.set(11, i3);
        calendar3.set(12, i5);
        if (z) {
            calendar3.setTimeInMillis(calendar3.getTimeInMillis() + 86400000);
        }
        Calendar calendar4 = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        calendar4.setTimeInMillis(calendar3.getTimeInMillis());
        int timeInMillis = (((int) (calendar4.getTimeInMillis() - calendar2.getTimeInMillis())) / 1000) / 60;
        if (timeInMillis < 0) {
            timeInMillis *= -1;
        }
        if (!j.getBoolean(f6090i.getString(R.string.Key_CHLHAlwaysOff), false)) {
            timeInMillis = j.getBoolean(f6090i.getString(R.string.Key_CHLHAlwaysOn), false) ? 1440 : 0;
            iArr[0] = i6;
            iArr[1] = i7;
            iArr[2] = (timeInMillis >> 8) & 255;
            iArr[3] = (timeInMillis >> 0) & 255;
            return iArr;
        }
        i6 = 0;
        i7 = 0;
        iArr[0] = i6;
        iArr[1] = i7;
        iArr[2] = (timeInMillis >> 8) & 255;
        iArr[3] = (timeInMillis >> 0) & 255;
        return iArr;
    }

    public static int F(String str, boolean z, boolean z2, boolean z3, boolean z4, boolean z5, boolean z6) {
        int i2;
        if (str.equals("1")) {
            i2 = 1;
        } else {
            i2 = str.equals("2") ? 2 : 0;
        }
        if (z) {
            i2 |= 4;
        }
        if (z2) {
            i2 |= 8;
        }
        if (z3) {
            i2 |= 16;
        }
        if (z4) {
            i2 |= 32;
        }
        if (z5) {
            i2 |= 64;
        }
        return z6 ? i2 | 128 : i2;
    }

    public static void G(double d2, double d3) {
        int iFloatToIntBits = Float.floatToIntBits((float) d2);
        int iFloatToIntBits2 = Float.floatToIntBits((float) d3);
        byte[] bArrArray = ByteBuffer.allocate(4).putInt(iFloatToIntBits).array();
        byte[] bArrArray2 = ByteBuffer.allocate(4).putInt(iFloatToIntBits2).array();
        UsbService.w(o1.l0(new int[]{171, 11, 170, 32, bArrArray2[3], bArrArray2[2], bArrArray2[1], bArrArray2[0], bArrArray[3], bArrArray[2], bArrArray[1], bArrArray[0], 0}), false);
    }

    public static void H(int i2, int i3, int i4) {
        UsbService.w(o1.l0(new int[]{171, 6, 170, 44, i2, i3, i4, 0}), false);
    }

    public static void I(int i2) {
        UsbService.w(o1.l0(new int[]{171, 4, 170, 240, i2, 0}), false);
    }

    public static void J() {
        Calendar.getInstance();
        long timeInMillis = Calendar.getInstance(TimeZone.getTimeZone("UTC")).getTimeInMillis() / 1000;
        String str = new SimpleDateFormat("dd. MMM yyyy HH:mm:ss").format(Calendar.getInstance().getTime());
        Log.d("Module time", "set to " + str);
        int[] iArr = {((int) (timeInMillis >> 24)) & 255, ((int) (timeInMillis >> 16)) & 255, ((int) (timeInMillis >> 8)) & 255, ((int) (timeInMillis >> 0)) & 255};
        UsbService.w(o1.l0(new int[]{171, 7, 170, 226, iArr[0], iArr[1], iArr[2], iArr[3], 0}), false);
    }

    public static void K(boolean z) {
        UsbService.w = z;
        f6082a = z;
    }
    public static void L(int i2, Context context, String str, Object obj) {
        int i3;
        ?? r2;
        f6090i = context;
        int i4 = i2 - 1;
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        int i5 = i4 + 1;
        String[] strArrSplit = context.getString(R.string.Key_Timer1Start).replace("1", String.valueOf(i5)).equals(str) ? obj.toString().split(":") : defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Start).replace("1", String.valueOf(i5)), "06:00").split(":");
        int i6 = Integer.parseInt(strArrSplit[0]);
        int i7 = Integer.parseInt(strArrSplit[1]);
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i6);
        calendar.set(12, i7);
        Calendar calendar2 = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i8 = calendar2.get(11);
        int i9 = calendar2.get(12);
        boolean z = x(R.string.Key_Timer1Active).replace("1", String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(x(R.string.Key_Timer1Active).replace("1", String.valueOf(i5)), false);
        int i10 = context.getString(R.string.Key_Timer1Duration).replace("1", String.valueOf(i5)).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Duration).replace("1", String.valueOf(i5)), "30"));
        boolean z2 = context.getString(R.string.Key_Timer1Repeat).replace("1", String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(context.getString(R.string.Key_Timer1Repeat).replace("1", String.valueOf(i5)), false);
        Iterator<String> it = (context.getString(R.string.Key_Timer1Days).replace("1", String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Days).replace("1", String.valueOf(i5)), Collections.emptySet())).iterator();
        ?? r3 = z2;
        while (it.hasNext()) {
            calendar.set(7, Integer.parseInt(it.next()));
            Iterator<String> it2 = it;
            int i11 = i9;
            calendar2.setTimeInMillis(calendar.getTimeInMillis());
            if (calendar2.get(7) == 1) {
                r2 = r3;
                r2 = (r3 == true ? 1 : 0) | 2;
            }
            r2 = r3;
            ?? r4 = r2;
            if (calendar2.get(7) == 2) {
                r4 = (r2 == true ? 1 : 0) | 4;
            }
            ?? r5 = r4;
            if (calendar2.get(7) == 3) {
                r5 = (r4 == true ? 1 : 0) | 8;
            }
            ?? r6 = r5;
            if (calendar2.get(7) == 4) {
                r6 = (r5 == true ? 1 : 0) | 16;
            }
            ?? r7 = r6;
            if (calendar2.get(7) == 5) {
                r7 = (r6 == true ? 1 : 0) | 32;
            }
            ?? r8 = r7;
            if (calendar2.get(7) == 6) {
                r8 = (r7 == true ? 1 : 0) | 64;
            }
            if (calendar2.get(7) == 7) {
                r8 = (r8 == true ? 1 : 0) | 128;
            }
            i9 = i11;
            it = it2;
            r3 = r8;
        }
        int i12 = i9;
        Set<String> stringSet = context.getString(R.string.Key_Timer1Type).replace("1", String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Type).replace("1", String.valueOf(i5)), Collections.emptySet());
        boolean zContains = stringSet.contains(context.getString(R.string.Key_HeatingOrVentilation));
        ?? r0 = zContains;
        if (stringSet.contains("Lights")) {
            r0 = (zContains ? 1 : 0) | 2;
        }
        ?? r1 = r0;
        if (stringSet.contains("Option 1")) {
            r1 = (r0 == true ? 1 : 0) | 4;
        }
        ?? r9 = r1;
        if (stringSet.contains("Option 2")) {
            r9 = (r1 == true ? 1 : 0) | 8;
        }
        ?? r10 = r9;
        if (stringSet.contains("Option 3")) {
            r10 = (r9 == true ? 1 : 0) | 16;
        }
        ?? r11 = r10;
        if (stringSet.contains("Option 4")) {
            r11 = (r10 == true ? 1 : 0) | 32;
        }
        ?? r12 = r11;
        if (stringSet.contains("Option 5")) {
            i3 = (r11 == true ? 1 : 0) | 64;
        }
        if (z) {
            r12 = i3;
            r12 = (r12 == true ? 1 : 0) | 128;
        }
        r12 = i3;
        UsbService.w(o1.l0(new int[]{171, 9, 170, 48, i4, i8, i12, i10, r3 == true ? 1 : 0, r12, 0}), false);
    }
    public static void M(String str, Object obj, Context context) {
        int i2;
        int i3;
        if (f6090i == null) {
            f6090i = context;
        }
        int i4 = x(R.string.Key_Comfort_number_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.Key_Comfort_number_module), "0"));
        int i5 = x(R.string.Key_Turn_Light_module).equals(str) ? Integer.parseInt(obj.toString()) / 10 : j.getInt(x(R.string.Key_Turn_Light_module), 0) / 10;
        boolean z = x(R.string.Key_CorneringComfortBlink_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringComfortBlink_module), false);
        boolean z2 = x(R.string.Key_CorneringLightAlwaysOn_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringLightAlwaysOn_module), false);
        int i6 = x(R.string.Key_TurnLight_OT_module).equals(str) ? Integer.parseInt(obj.toString()) / 20 : j.getInt(x(R.string.Key_TurnLight_OT_module), 0) / 20;
        Set<String> stringSet = x(R.string.Key_DRL_module).equals(str) ? (Set) obj : j.getStringSet(x(R.string.Key_DRL_module), Collections.emptySet());
        int i7 = x(R.string.key_DRL_ignition_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.key_DRL_ignition_module), "0"));
        boolean z3 = x(R.string.Key_HighWayLights_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HighWayLights_module), false);
        if (z2) {
            i5 |= 16;
        }
        if (z) {
            i5 |= 32;
        }
        boolean zContains = stringSet.contains("parkfront");
        ?? r12 = zContains;
        if (stringSet.contains("parkrear")) {
            r12 = (zContains ? 1 : 0) | 2;
        }
        ?? r13 = r12;
        if (stringSet.contains("fog")) {
            r13 = (r12 == true ? 1 : 0) | 4;
        }
        ?? r14 = r13;
        if (stringSet.contains("ambient")) {
            r14 = (r13 == true ? 1 : 0) | 8;
        }
        ?? r15 = r14;
        if (i7 == 2) {
            i3 = (r14 == true ? 1 : 0) | 16;
        }
        if (z3) {
            r15 = i3;
            i2 = j.getInt(x(R.string.Key_HighWayLights_value), 0);
        } else {
            r15 = i3;
            i2 = 0;
        }
        UsbService.w(o1.l0(new int[]{171, 11, 170, 64, i4, i5, i6, r15, i2, 0, 0, 0, 0}), false);
    }

    public static void N(String str, boolean z, boolean z2, boolean z3, int i2, String str2, String str3) {
        int[] iArrE = E(str2, str3);
        int[] iArr = {171, 15, 170, 7, 0, 0, i2, iArrE[0], iArrE[1], iArrE[2], iArrE[3], 0, 0, 0, 0, 0, 0};
        if (str.equals("E46") || str.equals("E83") || str.equals("E85")) {
            iArr[5] = iArr[5] | 2;
        } else if (str.equals("E53") || str.equals("Range Rover")) {
            iArr[5] = iArr[5] | 4;
        } else if (str.equals("Mini")) {
            iArr[5] = iArr[5] | 1;
        } else if (o1.O0) {
            iArr[5] = iArr[5] | 1;
            iArr[5] = iArr[5] | 2;
        }
        int i3 = o1.T0;
        if (i3 == 0 || i3 == 2) {
            iArr[5] = iArr[5] | 8;
        } else if (i3 == 1 || i3 == 3) {
            iArr[5] = iArr[5] | 16;
        }
        if (z) {
            iArr[5] = iArr[5] | 64;
        }
        if (z2) {
            iArr[5] = iArr[5] | 128;
        }
        if (!z3) {
            iArr[4] = iArr[4] | 1;
        }
        UsbService.w(o1.l0(iArr), false);
    }

    public static void O(int[] iArr) {
        UsbService.w(o1.l0(new int[]{171, 9, 170, 208, iArr[0], iArr[1], iArr[2], iArr[3], iArr[4], iArr[5], 0}), false);
    }

    public static void a(int[] iArr, Context context) {
        int i2;
        int i3;
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        if ((iArr[5] & 1) != 1 && (iArr[5] & 2) == 2 && (iArr[5] & 4) != 4) {
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + "_bus", "E39").equals("E46")) {
                f6089h = true;
            }
        } else if ((iArr[5] & 1) != 1 && (iArr[5] & 2) != 2 && (iArr[5] & 4) != 4) {
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + "_bus", "E39").equals("E39")) {
                f6089h = true;
            }
        } else if ((iArr[5] & 1) != 1 && (iArr[5] & 2) != 2 && (iArr[5] & 4) == 4) {
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + "_bus", "E39").equals("E53")) {
                f6089h = true;
            }
        } else if ((iArr[5] & 1) == 1 && (iArr[5] & 2) != 2 && (iArr[5] & 4) == 4) {
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + "_bus", "E39").equals("Mini")) {
                f6089h = true;
            }
        } else if ((iArr[5] & 1) == 1 && (iArr[5] & 2) == 2 && (iArr[5] & 4) == 4 && !defaultSharedPreferences.getBoolean(x(R.string.Key_E38LM), false)) {
            f6089h = true;
        }
        if ((iArr[5] & 8) == 8 && (i3 = o1.T0) != 0 && i3 != 2 && i3 != 5) {
            f6089h = true;
        } else if ((iArr[5] & 16) == 16 && (i2 = o1.T0) != 1 && i2 != 3) {
            f6089h = true;
        }
        if ((iArr[5] & 64) == 64 && (iArr[5] & 128) == 128) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), "3").apply();
        } else if ((iArr[5] & 64) == 64) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), "1").apply();
        } else if ((iArr[5] & 128) == 128) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), "2").apply();
        } else {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), "0").apply();
        }
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_HeatingOrVentilation), (iArr[4] & 1) != 1).apply();
        if ((iArr[6] & 1) == 1) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_MirrorSettings), "1").apply();
        } else if ((iArr[6] & 2) == 2) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_MirrorSettings), "2").apply();
        } else {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_MirrorSettings), "0").apply();
        }
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_MirrorViceVersa), (iArr[6] & 4) == 4).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_OldGMType), (iArr[6] & 8) == 8).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_MirrorUnfoldingIgnition), (iArr[6] & 16) == 16).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHIgnition), (iArr[6] & 32) == 32).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHStartDoor), (iArr[6] & 64) == 64).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_LHStopDoor), (iArr[6] & 128) == 128).apply();
        int i4 = (iArr[9] * 256) + iArr[10];
        if (i4 == 0) {
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOff), true).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOn), false).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHManualTimes), false).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_DaytimeCalculationActive), false).apply();
            return;
        }
        if (i4 == 1440) {
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOff), false).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOn), true).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHManualTimes), false).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_DaytimeCalculationActive), false).apply();
            return;
        }
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOff), false).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOn), false).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHManualTimes), true).apply();
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_DaytimeCalculationActive), false).apply();
        String strA = "";
        String strA2 = "";
        int i5 = iArr[7];
        int i6 = iArr[8];
        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        calendar.set(11, i5);
        calendar.set(12, i6);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i7 = calendar2.get(11);
        int i8 = calendar2.get(12);
        calendar2.setTimeInMillis(calendar.getTimeInMillis() + ((long) (i4 * 1000 * 60)));
        int i9 = calendar2.get(11);
        int i10 = calendar2.get(12);
        if (i7 < 10) {
            strA = "0";
        }
        String str = strA + i7 + ":";
        if (i8 < 10) {
            str = str + "0";
        }
        String str2 = str + i8;
        if (i9 < 10) {
            strA2 = "0";
        }
        String str3 = strA2 + i9 + ":";
        if (i10 < 10) {
            str3 = str3 + "0";
        }
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_ComingHomeTimeEvening), str2).apply();
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_ComingHomeTimeMorning), str3 + i10).apply();
    }

    public static void b(int[] iArr, Context context) {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        if (iArr[12] == 0) {
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_DaytimeCalculationActive), false).apply();
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_DaytimeCalculation), "1").apply();
            if (!defaultSharedPreferences.getBoolean(context.getString(R.string.Key_CHLHAlwaysOff), false) && !defaultSharedPreferences.getBoolean(context.getString(R.string.Key_CHLHAlwaysOn), false)) {
                defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHManualTimes), true).apply();
            }
        } else {
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_DaytimeCalculationActive), true).apply();
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_DaytimeCalculation), String.valueOf(iArr[12])).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHManualTimes), false).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOff), false).apply();
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_CHLHAlwaysOn), false).apply();
        }
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_CHLHStartDelay), String.valueOf((int) ((byte) iArr[13]))).apply();
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_CHLHEndDelay), String.valueOf((int) ((byte) iArr[14]))).apply();
    }

    public static void c(Context context, int[] iArr) {
        int i2 = iArr[4];
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        String strA = "";
        int i3 = iArr[5];
        int i4 = iArr[6];
        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        calendar.set(11, i3);
        calendar.set(12, i4);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i5 = calendar2.get(11);
        int i6 = calendar2.get(12);
        if (i5 < 10) {
            strA = "0";
        }
        String str = strA + i5 + ":";
        if (i6 < 10) {
            str = str + "0";
        }
        int i7 = i2 + 1;
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_Timer1Start).replace("1", String.valueOf(i7)), str + i6).apply();
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_Timer1Duration).replace("1", String.valueOf(i7)), String.valueOf(iArr[7])).apply();
        int i8 = iArr[8];
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_Timer1Repeat).replace("1", String.valueOf(i7)), (i8 & 1) == 1).apply();
        HashSet hashSet = new HashSet();
        for (int i9 = 1; i9 < 8; i9++) {
            int i10 = 1 << i9;
            if ((i8 & i10) == i10) {
                calendar.set(7, i9);
                calendar2.setTimeInMillis(calendar.getTimeInMillis());
                hashSet.add(String.valueOf(calendar2.get(7)));
            }
        }
        defaultSharedPreferences.edit().putStringSet(context.getString(R.string.Key_Timer1Days).replace("1", String.valueOf(i7)), hashSet).apply();
        HashSet hashSet2 = new HashSet();
        if ((iArr[9] & 1) == 1) {
            hashSet2.add(context.getString(R.string.Key_HeatingOrVentilation));
        }
        if ((iArr[9] & 2) == 2) {
            hashSet2.add("Lights");
        }
        if ((iArr[9] & 4) == 4) {
            hashSet2.add("Option 1");
        }
        if ((iArr[9] & 8) == 8) {
            hashSet2.add("Option 2");
        }
        if ((iArr[9] & 16) == 16) {
            hashSet2.add("Option 3");
        }
        if ((iArr[9] & 32) == 32) {
            hashSet2.add("Option 4");
        }
        if ((iArr[9] & 64) == 64) {
            hashSet2.add("Option 5");
        }
        defaultSharedPreferences.edit().putBoolean(x(R.string.Key_Timer1Active).replace("1", String.valueOf(i7)), (iArr[9] & 128) == 128).apply();
        defaultSharedPreferences.edit().putStringSet(context.getString(R.string.Key_Timer1Type).replace("1", String.valueOf(i7)), hashSet2).apply();
    }

    public static void d(int i2, Context context) {
        if (j == null) {
            j = PreferenceManager.getDefaultSharedPreferences(context);
        }
        String strA = "0";
        if (i2 == 1) {
            strA = "01";
        } else if (i2 == 128) {
            strA = "80";
        }
        j.edit().putString(x(R.string.Key_ModuleMode), strA).apply();
    }

    public static void e(int[] iArr) {
        for (int i2 = 4; i2 < iArr.length - 1; i2++) {
            if (iArr[i2] != 0) {
                j.edit().putBoolean(x(R.string.Key_ModuleLightFunctions), true).apply();
            }
        }
        j.edit().putString(x(R.string.Key_Comfort_number_module), String.valueOf(iArr[4])).apply();
        j.edit().putInt(x(R.string.Key_Turn_Light_module), (iArr[5] & 15) * 10).apply();
        j.edit().putBoolean(x(R.string.Key_CorneringLightAlwaysOn_module), (iArr[5] & 16) == 16).apply();
        j.edit().putBoolean(x(R.string.Key_CorneringComfortBlink_module), (iArr[5] & 32) == 32).apply();
        j.edit().putInt(x(R.string.Key_TurnLight_OT_module), iArr[6] * 20).apply();
        HashSet hashSet = new HashSet();
        if ((iArr[7] & 1) == 1) {
            hashSet.add("parkfront");
        }
        if ((iArr[7] & 2) == 2) {
            hashSet.add("parkrear");
        }
        if ((iArr[7] & 4) == 4) {
            hashSet.add("fog");
        }
        if ((iArr[7] & 8) == 8) {
            hashSet.add("ambient");
        }
        j.edit().putStringSet(x(R.string.Key_DRL_module), hashSet).apply();
        if ((iArr[7] & 16) == 16) {
            j.edit().putString(x(R.string.key_DRL_ignition_module), "2").apply();
        } else {
            j.edit().putString(x(R.string.key_DRL_ignition_module), "1").apply();
        }
        j.edit().putInt(x(R.string.Key_HighWayLights_value), iArr[8]).apply();
        if (iArr[8] != 0) {
            j.edit().putBoolean(x(R.string.Key_HighWayLights_module), true).apply();
        } else {
            j.edit().putBoolean(x(R.string.Key_HighWayLights_module), false).apply();
        }
    }

    public static boolean f(String str) {
        if (str.isEmpty()) {
            f6087f = true;
            return false;
        }
        f6087f = !f6085d.equals(str);
        return f6085d.equals(str);
    }

    public static boolean g(String str) {
        if (str.isEmpty()) {
            f6087f = true;
            return false;
        }
        f6087f = !f6086e.equals(str);
        return f6086e.equals(str);
    }

    public static void h() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 225, 0}), false);
    }

    public static void i(boolean z) {
        UsbService.w(o1.l0(new int[]{171, 4, 170, 210, z ? 16 : 32, 0}), false);
    }

    public static void j() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 238, 0}), false);
    }

    public static int[] k(String str, boolean z, boolean z2, boolean z3, int i2, String str2, String str3) {
        int[] iArrE = E(str2, str3);
        int[] iArr = {0, 0, i2, iArrE[0], iArrE[1], iArrE[2], iArrE[3], 0, 0, 0, 0, 0};
        if (str.equals("E46") || str.equals("E83") || str.equals("E85")) {
            iArr[1] = iArr[1] | 2;
        } else if (str.equals("E53") || str.equals("Range Rover")) {
            iArr[1] = iArr[1] | 4;
        } else if (str.equals("Mini")) {
            iArr[1] = iArr[1] | 1;
        } else if (o1.O0) {
            iArr[1] = iArr[1] | 1;
            iArr[1] = iArr[1] | 2;
        }
        int i3 = o1.T0;
        if (i3 == 0 || i3 == 2) {
            iArr[1] = iArr[1] | 8;
        } else if (i3 == 1 || i3 == 3) {
            iArr[1] = iArr[1] | 16;
        }
        if (z) {
            iArr[1] = iArr[1] | 64;
        }
        if (z2) {
            iArr[1] = iArr[1] | 128;
        }
        if (!z3) {
            iArr[0] = iArr[0] | 1;
        }
        return iArr;
    }

    public static int[] l(String str, Object obj, Context context) {
        boolean z;
        f6090i = context;
        j = PreferenceManager.getDefaultSharedPreferences(context);
        String string = x(R.string.Key_MirrorSettings).equals(str) ? obj.toString() : j.getString(x(R.string.Key_MirrorSettings), "0");
        boolean z2 = x(R.string.Key_MirrorViceVersa).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorViceVersa), false);
        boolean z3 = x(R.string.Key_OldGMType).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_OldGMType), false);
        boolean z4 = x(R.string.Key_MirrorUnfoldingIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorUnfoldingIgnition), false);
        boolean z5 = x(R.string.Key_CHLHIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHLHIgnition), false);
        boolean z6 = x(R.string.Key_CHStartDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHStartDoor), false);
        boolean z7 = x(R.string.Key_LHStopDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_LHStopDoor), false);
        String string2 = x(R.string.Key_BMWModel).equals(str) ? obj.toString() : j.getString(x(R.string.Key_BMWModel), "E39");
        String string3 = x(R.string.Key_AuxVentType).equals(str) ? obj.toString() : j.getString(x(R.string.Key_AuxVentType), "0");
        boolean z8 = x(R.string.Key_HeatingOrVentilation).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HeatingOrVentilation), false);
        boolean z9 = true;
        if (string3.equals("1")) {
            z = false;
        } else {
            if (string3.equals("2")) {
                z9 = false;
            } else if (!string3.equals("3")) {
                z9 = false;
                z = false;
            }
            z = true;
        }
        return k(string2, z9, z, z8, F(string, z2, z3, z4, z5, z6, z7), j.getString(x(R.string.Key_ComingHomeTimeEvening), "18:00"), j.getString(x(R.string.Key_ComingHomeTimeMorning), "8:00"));
    }

    public static Bundle m(int[] iArr) {
        Bundle bundle = new Bundle();
        bundle.putString("Timer", (((iArr[4] * 256) + iArr[5]) / 10.0f) + " s");
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < 3; i2++) {
            String hexString = Integer.toHexString(iArr[i2 + 6]);
            if (hexString.length() == 1) {
                hexString = "0" + hexString;
            }
            sb.append(hexString);
            sb.append(" ");
        }
        bundle.putString("Bytes", sb.toString().toUpperCase());
        return bundle;
    }

    public static Bundle n(int[] iArr) {
        Bundle bundle = new Bundle();
        int i2 = (iArr[4] * 256) + iArr[5];
        int i3 = (iArr[6] * 256) + iArr[7];
        int i4 = (iArr[8] * 256) + iArr[9];
        int i5 = (iArr[10] * 256) + iArr[11];
        int i6 = (iArr[12] * 256) + iArr[13];
        int i7 = (iArr[14] * 256) + iArr[15];
        int i8 = (iArr[16] * 256) + iArr[17];
        int i9 = (iArr[18] * 256) + iArr[19];
        int i10 = (iArr[20] * 256) + iArr[21];
        int i11 = (iArr[22] * 256) + iArr[23];
        bundle.putInt("IBUS Lost Telegrams", i2);
        bundle.putInt("IBUS Free Timeouts", i3);
        bundle.putInt("IBUS Timeout Count", i4);
        bundle.putInt("IBUS Checksum Errors", i5);
        bundle.putInt("USB Checksum Errors", i6);
        bundle.putInt("USB Timeout Count", i7);
        bundle.putInt("Counter 1", i8);
        bundle.putInt("Counter 2", i9);
        bundle.putInt("Counter 3", i10);
        bundle.putInt("Counter 4", i11);
        return bundle;
    }

    public static void o() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 236, 0}), false);
    }

    public static void p() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 33, 0}), false);
    }

    public static int[] q(Context context) {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        return new int[]{defaultSharedPreferences.getBoolean(context.getString(R.string.Key_DaytimeCalculationActive), false) ? Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_DaytimeCalculation), "1")) : 0, Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_CHLHStartDelay), "0")), Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_CHLHEndDelay), "0"))};
    }
    public static int[] r(int i2, Context context, String str, Object obj) {
        int i3;
        ?? r2;
        f6090i = context;
        int i4 = i2 - 1;
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        int i5 = i4 + 1;
        String[] strArrSplit = context.getString(R.string.Key_Timer1Start).replace("1", String.valueOf(i5)).equals(str) ? obj.toString().split(":") : defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Start).replace("1", String.valueOf(i5)), "06:00").split(":");
        int i6 = Integer.parseInt(strArrSplit[0]);
        int i7 = Integer.parseInt(strArrSplit[1]);
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i6);
        calendar.set(12, i7);
        Calendar calendar2 = Calendar.getInstance(TimeZone.getTimeZone("UTC"));
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i8 = calendar2.get(11);
        int i9 = calendar2.get(12);
        boolean z = x(R.string.Key_Timer1Active).replace("1", String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(x(R.string.Key_Timer1Active).replace("1", String.valueOf(i5)), false);
        int i10 = context.getString(R.string.Key_Timer1Duration).replace("1", String.valueOf(i5)).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Duration).replace("1", String.valueOf(i5)), "30"));
        boolean z2 = context.getString(R.string.Key_Timer1Repeat).replace("1", String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(context.getString(R.string.Key_Timer1Repeat).replace("1", String.valueOf(i5)), false);
        Iterator<String> it = (context.getString(R.string.Key_Timer1Days).replace("1", String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Days).replace("1", String.valueOf(i5)), Collections.emptySet())).iterator();
        ?? r3 = z2;
        while (it.hasNext()) {
            calendar.set(7, Integer.parseInt(it.next()));
            int i11 = i10;
            calendar2.setTimeInMillis(calendar.getTimeInMillis());
            if (calendar2.get(7) == 1) {
                r2 = r3;
                r2 = (r3 == true ? 1 : 0) | 2;
            }
            r2 = r3;
            ?? r4 = r2;
            if (calendar2.get(7) == 2) {
                r4 = (r2 == true ? 1 : 0) | 4;
            }
            ?? r5 = r4;
            if (calendar2.get(7) == 3) {
                r5 = (r4 == true ? 1 : 0) | 8;
            }
            ?? r6 = r5;
            if (calendar2.get(7) == 4) {
                r6 = (r5 == true ? 1 : 0) | 16;
            }
            ?? r7 = r6;
            if (calendar2.get(7) == 5) {
                r7 = (r6 == true ? 1 : 0) | 32;
            }
            ?? r8 = r7;
            if (calendar2.get(7) == 6) {
                r8 = (r7 == true ? 1 : 0) | 64;
            }
            if (calendar2.get(7) == 7) {
                r8 = (r8 == true ? 1 : 0) | 128;
            }
            i10 = i11;
            r3 = r8;
        }
        int i12 = i10;
        Set<String> stringSet = context.getString(R.string.Key_Timer1Type).replace("1", String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Type).replace("1", String.valueOf(i5)), Collections.emptySet());
        boolean zContains = stringSet.contains(context.getString(R.string.Key_HeatingOrVentilation));
        ?? r0 = zContains;
        if (stringSet.contains("Lights")) {
            r0 = (zContains ? 1 : 0) | 2;
        }
        ?? r1 = r0;
        if (stringSet.contains("Option 1")) {
            r1 = (r0 == true ? 1 : 0) | 4;
        }
        ?? r9 = r1;
        if (stringSet.contains("Option 2")) {
            r9 = (r1 == true ? 1 : 0) | 8;
        }
        ?? r10 = r9;
        if (stringSet.contains("Option 3")) {
            r10 = (r9 == true ? 1 : 0) | 16;
        }
        ?? r11 = r10;
        if (stringSet.contains("Option 4")) {
            r11 = (r10 == true ? 1 : 0) | 32;
        }
        ?? r12 = r11;
        if (stringSet.contains("Option 5")) {
            i3 = (r11 == true ? 1 : 0) | 64;
        }
        if (z) {
            r12 = i3;
            r12 = (r12 == true ? 1 : 0) | 128;
        }
        r12 = i3;
        return new int[]{i4, i8, i9, i12, r3 == true ? 1 : 0, r12};
    }

    public static void s() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 241, 0}), false);
    }

    public static void t() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 65, 0}), false);
    }
    public static int[] u(String str, Object obj) {
        int i2;
        int i3;
        int i4 = x(R.string.Key_Comfort_number_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.Key_Comfort_number_module), "0"));
        int i5 = x(R.string.Key_Turn_Light_module).equals(str) ? Integer.parseInt(obj.toString()) / 10 : j.getInt(x(R.string.Key_Turn_Light_module), 0) / 10;
        boolean z = x(R.string.Key_CorneringComfortBlink_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringComfortBlink_module), false);
        boolean z2 = x(R.string.Key_CorneringLightAlwaysOn_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringLightAlwaysOn_module), false);
        int i6 = x(R.string.Key_TurnLight_OT_module).equals(str) ? Integer.parseInt(obj.toString()) / 20 : j.getInt(x(R.string.Key_TurnLight_OT_module), 0) / 20;
        Set<String> stringSet = x(R.string.Key_DRL_module).equals(str) ? (Set) obj : j.getStringSet(x(R.string.Key_DRL_module), Collections.emptySet());
        int i7 = x(R.string.key_DRL_ignition_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.key_DRL_ignition_module), "0"));
        boolean z3 = x(R.string.Key_HighWayLights_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HighWayLights_module), false);
        if (z2) {
            i5 |= 16;
        }
        if (z) {
            i5 |= 32;
        }
        boolean zContains = stringSet.contains("parkfront");
        ?? r12 = zContains;
        if (stringSet.contains("parkrear")) {
            r12 = (zContains ? 1 : 0) | 2;
        }
        ?? r13 = r12;
        if (stringSet.contains("fog")) {
            r13 = (r12 == true ? 1 : 0) | 4;
        }
        ?? r14 = r13;
        if (stringSet.contains("ambient")) {
            r14 = (r13 == true ? 1 : 0) | 8;
        }
        ?? r15 = r14;
        if (i7 == 2) {
            i3 = (r14 == true ? 1 : 0) | 16;
        }
        if (z3) {
            r15 = i3;
            i2 = j.getInt(x(R.string.Key_HighWayLights_value), 0);
        } else {
            r15 = i3;
            i2 = 0;
        }
        return new int[]{i4, i5, i6, r15, i2, 0, 0, 0};
    }

    public static Bundle v(int[] iArr, Context context) {
        f6090i = context;
        long j2 = ((long) ((iArr[4] * 256 * 256 * 256) + (iArr[5] * 256 * 256) + (iArr[6] * 256) + iArr[7])) * 1000;
        float f2 = ((iArr[8] * 256) + iArr[9]) / 4.0f;
        StringBuilder sb = new StringBuilder();
        for (int i2 = 10; i2 < 20; i2++) {
            StringBuilder sb2 = new StringBuilder(Integer.toHexString(iArr[i2]).toUpperCase());
            if (sb2.length() < 2) {
                sb2.insert(0, "0");
            }
            sb.append(sb2.toString());
            if (i2 != 19) {
                sb.append(" ");
            }
        }
        Bundle bundle = new Bundle();
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd. MMM yyyy HH:mm:ss");
        String str = simpleDateFormat.format(new Date(j2));
        bundle.putString("Serial number", sb.toString());
        String strReplaceAll = sb.toString().replaceAll(" ", "");
        g(strReplaceAll);
        if (strReplaceAll.length() == 20) {
            f6085d = strReplaceAll;
        }
        bundle.putString("Radio Time", simpleDateFormat.format(new Date(System.currentTimeMillis())));
        bundle.putString("Module Time", str);
        bundle.putFloat("Temperature", f2);
        String str2 = ((String.valueOf(iArr[20]) + "." + String.valueOf(iArr[21])) + "." + String.valueOf(iArr[22])) + "." + String.valueOf(iArr[23]);
        f6084c = str2;
        PreferenceManager.getDefaultSharedPreferences(context).edit().putString(context.getString(R.string.Key_lastFW), str2).apply();
        int i3 = iArr[24];
        int i4 = iArr[25];
        bundle.putString("Firmware Version", str2);
        bundle.putInt("Last Remote Status", i4);
        if (i3 == 0) {
            bundle.putString("IBUS Status", "OK");
        } else if (i3 == 1) {
            bundle.putString("IBUS Status", "No activity on IBUS");
        } else if (i3 == 2) {
            bundle.putString("IBUS Status", "IBUS Line Permanent grounded");
        } else if (i3 == 3) {
            bundle.putString("IBUS Status", "No +12V Power");
        } else {
            bundle.putString("IBUS Status", "Unknown status: " + i3);
        }
        if (!f6087f) {
            long j3 = j2 / 1000;
            if (j3 + 10 < System.currentTimeMillis() / 1000 || j3 - 10 > System.currentTimeMillis() / 1000) {
                Log.d("set V7 time", " time diff " + ((System.currentTimeMillis() / 1000) - j3));
                J();
                bundle.putBoolean("timeWasSet", true);
            }
        }
        return bundle;
    }

    public static void w() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 224, 0}), false);
    }

    public static String x(int i2) {
        return f6090i.getString(i2);
    }

    public static String y(int[] iArr) {
        String str = (String.valueOf(iArr[4]) + "." + String.valueOf(iArr[5])) + "." + String.valueOf(iArr[6]);
        if (iArr[7] < 79) {
            k = true;
        }
        return str + "." + String.valueOf(iArr[7]);
    }

    public static void z() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 8, 0}), false);
    }
}
