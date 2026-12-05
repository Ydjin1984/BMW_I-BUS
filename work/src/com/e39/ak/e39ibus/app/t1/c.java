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

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f6082a = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static Context f6090i;
    public static SharedPreferences j;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static String f6083b = a.a(3269284344507859237L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static String f6084c = a.a(3269284323033022757L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static String f6085d = a.a(3269284318738055461L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static String f6086e = a.a(3269284331622957349L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static boolean f6087f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static boolean f6088g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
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
        if (!str2.equals(a.a(3269284941508313381L))) {
            if (!str2.equals(a.a(3269284950098247973L))) {
                if (str2.equals(a.a(3269284924328444197L))) {
                    z8 = true;
                }
            }
            N(str, z8, z9, z, F(str3, z2, z3, z4, z5, z6, z7), j.getString(x(R.string.Key_ComingHomeTimeEvening), a.a(3269284932918378789L)), j.getString(x(R.string.Key_ComingHomeTimeMorning), a.a(3269284889968705829L)));
        }
        z8 = true;
        z9 = false;
        N(str, z8, z9, z, F(str3, z2, z3, z4, z5, z6, z7), j.getString(x(R.string.Key_ComingHomeTimeEvening), a.a(3269284932918378789L)), j.getString(x(R.string.Key_ComingHomeTimeMorning), a.a(3269284889968705829L)));
    }

    public static void D(String str, Object obj, Context context) {
        String string;
        f6090i = context;
        j = PreferenceManager.getDefaultSharedPreferences(context);
        String string2 = x(R.string.Key_MirrorSettings).equals(str) ? obj.toString() : j.getString(x(R.string.Key_MirrorSettings), a.a(3269286242883404069L));
        boolean z = x(R.string.Key_MirrorViceVersa).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorViceVersa), false);
        boolean z2 = x(R.string.Key_OldGMType).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_OldGMType), false);
        boolean z3 = x(R.string.Key_MirrorUnfoldingIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorUnfoldingIgnition), false);
        boolean z4 = x(R.string.Key_CHLHIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHLHIgnition), false);
        boolean z5 = x(R.string.Key_CHStartDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHStartDoor), false);
        boolean z6 = x(R.string.Key_LHStopDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_LHStopDoor), false);
        if ((x(R.string.Key_BMWModel) + a.a(3269286251473338661L)).equals(str)) {
            string = obj.toString();
        } else {
            string = j.getString(x(R.string.Key_BMWModel) + a.a(3269285113307005221L), a.a(3269285091832168741L));
        }
        C(string, x(R.string.Key_AuxVentType).equals(str) ? obj.toString() : j.getString(x(R.string.Key_AuxVentType), a.a(3269285074652299557L)), x(R.string.Key_HeatingOrVentilation).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HeatingOrVentilation), false), string2, z, z2, z3, z4, z5, z6);
    }

    public static int[] E(String str, String str2) {
        int[] iArr = new int[4];
        String[] strArrSplit = str.split(a.a(3269279306511221029L));
        String[] strArrSplit2 = str2.split(a.a(3269279315101155621L));
        int i2 = Integer.parseInt(strArrSplit[0]);
        int i3 = Integer.parseInt(strArrSplit2[0]);
        int i4 = Integer.parseInt(strArrSplit[1]);
        int i5 = Integer.parseInt(strArrSplit2[1]);
        boolean z = (i2 * 60) + i4 > (i3 * 60) + i5;
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i2);
        calendar.set(12, i4);
        Calendar calendar2 = Calendar.getInstance(TimeZone.getTimeZone(a.a(3269279289331351845L)));
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i6 = calendar2.get(11);
        int i7 = calendar2.get(12);
        Calendar calendar3 = Calendar.getInstance();
        calendar3.set(11, i3);
        calendar3.set(12, i5);
        if (z) {
            calendar3.setTimeInMillis(calendar3.getTimeInMillis() + 86400000);
        }
        Calendar calendar4 = Calendar.getInstance(TimeZone.getTimeZone(a.a(3269279272151482661L)));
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
        if (str.equals(a.a(3269284958688182565L))) {
            i2 = 1;
        } else {
            i2 = str.equals(a.a(3269284967278117157L)) ? 2 : 0;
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
        long timeInMillis = Calendar.getInstance(TimeZone.getTimeZone(a.a(3269280088195268901L))).getTimeInMillis() / 1000;
        String str = new SimpleDateFormat(a.a(3269280071015399717L)).format(Calendar.getInstance().getTime());
        Log.d(a.a(3269279959346250021L), a.a(3269279907806642469L) + str);
        int[] iArr = {((int) (timeInMillis >> 24)) & 255, ((int) (timeInMillis >> 16)) & 255, ((int) (timeInMillis >> 8)) & 255, ((int) (timeInMillis >> 0)) & 255};
        UsbService.w(o1.l0(new int[]{171, 7, 170, 226, iArr[0], iArr[1], iArr[2], iArr[3], 0}), false);
    }

    public static void K(boolean z) {
        UsbService.w = z;
        f6082a = z;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v26 */
    /* JADX WARN: Type inference failed for: r0v27 */
    /* JADX WARN: Type inference failed for: r0v28 */
    /* JADX WARN: Type inference failed for: r0v29 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v30 */
    /* JADX WARN: Type inference failed for: r0v31 */
    /* JADX WARN: Type inference failed for: r0v32 */
    /* JADX WARN: Type inference failed for: r0v33 */
    /* JADX WARN: Type inference failed for: r0v34 */
    /* JADX WARN: Type inference failed for: r0v35 */
    /* JADX WARN: Type inference failed for: r0v36 */
    /* JADX WARN: Type inference failed for: r0v37 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r1v8, types: [int[]] */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v36 */
    /* JADX WARN: Type inference failed for: r2v37 */
    /* JADX WARN: Type inference failed for: r2v38 */
    /* JADX WARN: Type inference failed for: r2v39 */
    /* JADX WARN: Type inference failed for: r2v40 */
    /* JADX WARN: Type inference failed for: r2v41 */
    /* JADX WARN: Type inference failed for: r2v42 */
    /* JADX WARN: Type inference failed for: r2v43 */
    /* JADX WARN: Type inference failed for: r2v44 */
    /* JADX WARN: Type inference failed for: r2v45 */
    /* JADX WARN: Type inference failed for: r2v46 */
    /* JADX WARN: Type inference failed for: r2v47 */
    /* JADX WARN: Type inference failed for: r2v48 */
    /* JADX WARN: Type inference failed for: r2v49 */
    /* JADX WARN: Type inference failed for: r2v8 */
    public static void L(int i2, Context context, String str, Object obj) {
        int i3;
        ?? r2;
        f6090i = context;
        int i4 = i2 - 1;
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        int i5 = i4 + 1;
        String[] strArrSplit = context.getString(R.string.Key_Timer1Start).replace(a.a(3269284834134130981L), String.valueOf(i5)).equals(str) ? obj.toString().split(a.a(3269284842724065573L)) : defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Start).replace(a.a(3269284816954261797L), String.valueOf(i5)), a.a(3269284825544196389L)).split(a.a(3269284782594523429L));
        int i6 = Integer.parseInt(strArrSplit[0]);
        int i7 = Integer.parseInt(strArrSplit[1]);
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i6);
        calendar.set(12, i7);
        Calendar calendar2 = Calendar.getInstance(TimeZone.getTimeZone(a.a(3269284791184458021L)));
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i8 = calendar2.get(11);
        int i9 = calendar2.get(12);
        boolean z = x(R.string.Key_Timer1Active).replace(a.a(3269284774004588837L), String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(x(R.string.Key_Timer1Active).replace(a.a(3269284748234785061L), String.valueOf(i5)), false);
        int i10 = context.getString(R.string.Key_Timer1Duration).replace(a.a(3269284756824719653L), String.valueOf(i5)).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Duration).replace(a.a(3269284731054915877L), String.valueOf(i5)), a.a(3269284739644850469L)));
        boolean z2 = context.getString(R.string.Key_Timer1Repeat).replace(a.a(3269284726759948581L), String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(context.getString(R.string.Key_Timer1Repeat).replace(a.a(3269284700990144805L), String.valueOf(i5)), false);
        Iterator<String> it = (context.getString(R.string.Key_Timer1Days).replace(a.a(3269284709580079397L), String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Days).replace(a.a(3269284683810275621L), String.valueOf(i5)), Collections.emptySet())).iterator();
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
        Set<String> stringSet = context.getString(R.string.Key_Timer1Type).replace(a.a(3269284692400210213L), String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Type).replace(a.a(3269284666630406437L), String.valueOf(i5)), Collections.emptySet());
        boolean zContains = stringSet.contains(context.getString(R.string.Key_HeatingOrVentilation));
        ?? r0 = zContains;
        if (stringSet.contains(a.a(3269284675220341029L))) {
            r0 = (zContains ? 1 : 0) | 2;
        }
        ?? r1 = r0;
        if (stringSet.contains(a.a(3269284627975700773L))) {
            r1 = (r0 == true ? 1 : 0) | 4;
        }
        ?? r9 = r1;
        if (stringSet.contains(a.a(3269284606500864293L))) {
            r9 = (r1 == true ? 1 : 0) | 8;
        }
        ?? r10 = r9;
        if (stringSet.contains(a.a(3269285667357786405L))) {
            r10 = (r9 == true ? 1 : 0) | 16;
        }
        ?? r11 = r10;
        if (stringSet.contains(a.a(3269285611523211557L))) {
            r11 = (r10 == true ? 1 : 0) | 32;
        }
        ?? r12 = r11;
        if (stringSet.contains(a.a(3269285572868505893L))) {
            i3 = (r11 == true ? 1 : 0) | 64;
        }
        if (z) {
            r12 = i3;
            r12 = (r12 == true ? 1 : 0) | 128;
        }
        r12 = i3;
        UsbService.w(o1.l0(new int[]{171, 9, 170, 48, i4, i8, i12, i10, r3 == true ? 1 : 0, r12, 0}), false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v17 */
    /* JADX WARN: Type inference failed for: r12v18 */
    /* JADX WARN: Type inference failed for: r12v19 */
    /* JADX WARN: Type inference failed for: r12v20 */
    /* JADX WARN: Type inference failed for: r12v21 */
    /* JADX WARN: Type inference failed for: r12v22 */
    /* JADX WARN: Type inference failed for: r12v23 */
    /* JADX WARN: Type inference failed for: r12v24 */
    /* JADX WARN: Type inference failed for: r12v4 */
    /* JADX WARN: Type inference failed for: r12v5 */
    /* JADX WARN: Type inference failed for: r12v6 */
    /* JADX WARN: Type inference failed for: r12v7 */
    /* JADX WARN: Type inference failed for: r4v8, types: [int[]] */
    public static void M(String str, Object obj, Context context) {
        int i2;
        int i3;
        if (f6090i == null) {
            f6090i = context;
        }
        int i4 = x(R.string.Key_Comfort_number_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.Key_Comfort_number_module), a.a(3269283730327535909L)));
        int i5 = x(R.string.Key_Turn_Light_module).equals(str) ? Integer.parseInt(obj.toString()) / 10 : j.getInt(x(R.string.Key_Turn_Light_module), 0) / 10;
        boolean z = x(R.string.Key_CorneringComfortBlink_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringComfortBlink_module), false);
        boolean z2 = x(R.string.Key_CorneringLightAlwaysOn_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringLightAlwaysOn_module), false);
        int i6 = x(R.string.Key_TurnLight_OT_module).equals(str) ? Integer.parseInt(obj.toString()) / 20 : j.getInt(x(R.string.Key_TurnLight_OT_module), 0) / 20;
        Set<String> stringSet = x(R.string.Key_DRL_module).equals(str) ? (Set) obj : j.getStringSet(x(R.string.Key_DRL_module), Collections.emptySet());
        int i7 = x(R.string.key_DRL_ignition_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.key_DRL_ignition_module), a.a(3269283704557732133L)));
        boolean z3 = x(R.string.Key_HighWayLights_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HighWayLights_module), false);
        if (z2) {
            i5 |= 16;
        }
        if (z) {
            i5 |= 32;
        }
        boolean zContains = stringSet.contains(a.a(3269283713147666725L));
        ?? r12 = zContains;
        if (stringSet.contains(a.a(3269283653018124581L))) {
            r12 = (zContains ? 1 : 0) | 2;
        }
        ?? r13 = r12;
        if (stringSet.contains(a.a(3269283614363418917L))) {
            r13 = (r12 == true ? 1 : 0) | 4;
        }
        ?? r14 = r13;
        if (stringSet.contains(a.a(3269283597183549733L))) {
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
        if (str.equals(a.a(3269279254971613477L)) || str.equals(a.a(3269279237791744293L)) || str.equals(a.a(3269279220611875109L))) {
            iArr[5] = iArr[5] | 2;
        } else if (str.equals(a.a(3269279203432005925L)) || str.equals(a.a(3269279186252136741L))) {
            iArr[5] = iArr[5] | 4;
        } else if (str.equals(a.a(3269279134712529189L))) {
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
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + a.a(3269286607955624229L), a.a(3269286586480787749L)).equals(a.a(3269286569300918565L))) {
                f6089h = true;
            }
        } else if ((iArr[5] & 1) != 1 && (iArr[5] & 2) != 2 && (iArr[5] & 4) != 4) {
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + a.a(3269286552121049381L), a.a(3269286547826082085L)).equals(a.a(3269286530646212901L))) {
                f6089h = true;
            }
        } else if ((iArr[5] & 1) != 1 && (iArr[5] & 2) != 2 && (iArr[5] & 4) == 4) {
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + a.a(3269286513466343717L), a.a(3269286491991507237L)).equals(a.a(3269286474811638053L))) {
                f6089h = true;
            }
        } else if ((iArr[5] & 1) == 1 && (iArr[5] & 2) != 2 && (iArr[5] & 4) == 4) {
            if (!defaultSharedPreferences.getString(x(R.string.Key_BMWModel) + a.a(3269286457631768869L), a.a(3269286418977063205L)).equals(a.a(3269286401797194021L))) {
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
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), a.a(3269286380322357541L)).apply();
        } else if ((iArr[5] & 64) == 64) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), a.a(3269286388912292133L)).apply();
        } else if ((iArr[5] & 128) == 128) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), a.a(3269286363142488357L)).apply();
        } else {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_AuxVentType), a.a(3269286371732422949L)).apply();
        }
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_HeatingOrVentilation), (iArr[4] & 1) != 1).apply();
        if ((iArr[6] & 1) == 1) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_MirrorSettings), a.a(3269286345962619173L)).apply();
        } else if ((iArr[6] & 2) == 2) {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_MirrorSettings), a.a(3269286354552553765L)).apply();
        } else {
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_MirrorSettings), a.a(3269286328782749989L)).apply();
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
        String strA = a.a(3269286337372684581L);
        String strA2 = a.a(3269286315897848101L);
        int i5 = iArr[7];
        int i6 = iArr[8];
        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone(a.a(3269286311602880805L)));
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
            strA = a.a(3269286294423011621L);
        }
        String str = strA + i7 + a.a(3269286303012946213L);
        if (i8 < 10) {
            str = str + a.a(3269286277243142437L);
        }
        String str2 = str + i8;
        if (i9 < 10) {
            strA2 = a.a(3269286285833077029L);
        }
        String str3 = strA2 + i9 + a.a(3269286260063273253L);
        if (i10 < 10) {
            str3 = str3 + a.a(3269286268653207845L);
        }
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_ComingHomeTimeEvening), str2).apply();
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_ComingHomeTimeMorning), str3 + i10).apply();
    }

    public static void b(int[] iArr, Context context) {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        if (iArr[12] == 0) {
            defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_DaytimeCalculationActive), false).apply();
            defaultSharedPreferences.edit().putString(context.getString(R.string.Key_DaytimeCalculation), a.a(3269284868493869349L)).apply();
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
        String strA = a.a(3269285151961710885L);
        int i3 = iArr[5];
        int i4 = iArr[6];
        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone(a.a(3269285130486874405L)));
        calendar.set(11, i3);
        calendar.set(12, i4);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i5 = calendar2.get(11);
        int i6 = calendar2.get(12);
        if (i5 < 10) {
            strA = a.a(3269284013795377445L);
        }
        String str = strA + i5 + a.a(3269284022385312037L);
        if (i6 < 10) {
            str = str + a.a(3269283996615508261L);
        }
        int i7 = i2 + 1;
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_Timer1Start).replace(a.a(3269284005205442853L), String.valueOf(i7)), str + i6).apply();
        defaultSharedPreferences.edit().putString(context.getString(R.string.Key_Timer1Duration).replace(a.a(3269283979435639077L), String.valueOf(i7)), String.valueOf(iArr[7])).apply();
        int i8 = iArr[8];
        defaultSharedPreferences.edit().putBoolean(context.getString(R.string.Key_Timer1Repeat).replace(a.a(3269283988025573669L), String.valueOf(i7)), (i8 & 1) == 1).apply();
        HashSet hashSet = new HashSet();
        for (int i9 = 1; i9 < 8; i9++) {
            int i10 = 1 << i9;
            if ((i8 & i10) == i10) {
                calendar.set(7, i9);
                calendar2.setTimeInMillis(calendar.getTimeInMillis());
                hashSet.add(String.valueOf(calendar2.get(7)));
            }
        }
        defaultSharedPreferences.edit().putStringSet(context.getString(R.string.Key_Timer1Days).replace(a.a(3269283962255769893L), String.valueOf(i7)), hashSet).apply();
        HashSet hashSet2 = new HashSet();
        if ((iArr[9] & 1) == 1) {
            hashSet2.add(context.getString(R.string.Key_HeatingOrVentilation));
        }
        if ((iArr[9] & 2) == 2) {
            hashSet2.add(a.a(3269283970845704485L));
        }
        if ((iArr[9] & 4) == 4) {
            hashSet2.add(a.a(3269283923601064229L));
        }
        if ((iArr[9] & 8) == 8) {
            hashSet2.add(a.a(3269283902126227749L));
        }
        if ((iArr[9] & 16) == 16) {
            hashSet2.add(a.a(3269283863471522085L));
        }
        if ((iArr[9] & 32) == 32) {
            hashSet2.add(a.a(3269283807636947237L));
        }
        if ((iArr[9] & 64) == 64) {
            hashSet2.add(a.a(3269283768982241573L));
        }
        defaultSharedPreferences.edit().putBoolean(x(R.string.Key_Timer1Active).replace(a.a(3269283747507405093L), String.valueOf(i7)), (iArr[9] & 128) == 128).apply();
        defaultSharedPreferences.edit().putStringSet(context.getString(R.string.Key_Timer1Type).replace(a.a(3269283721737601317L), String.valueOf(i7)), hashSet2).apply();
    }

    public static void d(int i2, Context context) {
        if (j == null) {
            j = PreferenceManager.getDefaultSharedPreferences(context);
        }
        String strA = a.a(3269284378867597605L);
        if (i2 == 1) {
            strA = a.a(3269284353097793829L);
        } else if (i2 == 128) {
            strA = a.a(3269284340212891941L);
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
            hashSet.add(a.a(3269284512011583781L));
        }
        if ((iArr[7] & 2) == 2) {
            hashSet.add(a.a(3269284486241780005L));
        }
        if ((iArr[7] & 4) == 4) {
            hashSet.add(a.a(3269284447587074341L));
        }
        if ((iArr[7] & 8) == 8) {
            hashSet.add(a.a(3269284430407205157L));
        }
        j.edit().putStringSet(x(R.string.Key_DRL_module), hashSet).apply();
        if ((iArr[7] & 16) == 16) {
            j.edit().putString(x(R.string.key_DRL_ignition_module), a.a(3269284396047466789L)).apply();
        } else {
            j.edit().putString(x(R.string.key_DRL_ignition_module), a.a(3269284370277663013L)).apply();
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
        if (str.equals(a.a(3269279113237692709L)) || str.equals(a.a(3269279096057823525L)) || str.equals(a.a(3269279078877954341L))) {
            iArr[1] = iArr[1] | 2;
        } else if (str.equals(a.a(3269280161209712933L)) || str.equals(a.a(3269280144029843749L))) {
            iArr[1] = iArr[1] | 4;
        } else if (str.equals(a.a(3269280092490236197L))) {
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
        String string = x(R.string.Key_MirrorSettings).equals(str) ? obj.toString() : j.getString(x(R.string.Key_MirrorSettings), a.a(3269285083242234149L));
        boolean z2 = x(R.string.Key_MirrorViceVersa).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorViceVersa), false);
        boolean z3 = x(R.string.Key_OldGMType).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_OldGMType), false);
        boolean z4 = x(R.string.Key_MirrorUnfoldingIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_MirrorUnfoldingIgnition), false);
        boolean z5 = x(R.string.Key_CHLHIgnition).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHLHIgnition), false);
        boolean z6 = x(R.string.Key_CHStartDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CHStartDoor), false);
        boolean z7 = x(R.string.Key_LHStopDoor).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_LHStopDoor), false);
        String string2 = x(R.string.Key_BMWModel).equals(str) ? obj.toString() : j.getString(x(R.string.Key_BMWModel), a.a(3269285057472430373L));
        String string3 = x(R.string.Key_AuxVentType).equals(str) ? obj.toString() : j.getString(x(R.string.Key_AuxVentType), a.a(3269285040292561189L));
        boolean z8 = x(R.string.Key_HeatingOrVentilation).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HeatingOrVentilation), false);
        boolean z9 = true;
        if (string3.equals(a.a(3269285048882495781L))) {
            z = false;
        } else {
            if (string3.equals(a.a(3269285023112692005L))) {
                z9 = false;
            } else if (!string3.equals(a.a(3269285031702626597L))) {
                z9 = false;
                z = false;
            }
            z = true;
        }
        return k(string2, z9, z, z8, F(string, z2, z3, z4, z5, z6, z7), j.getString(x(R.string.Key_ComingHomeTimeEvening), a.a(3269285005932822821L)), j.getString(x(R.string.Key_ComingHomeTimeMorning), a.a(3269284997342888229L)));
    }

    public static Bundle m(int[] iArr) {
        Bundle bundle = new Bundle();
        bundle.putString(a.a(3269286689560002853L), (((iArr[4] * 256) + iArr[5]) / 10.0f) + a.a(3269286680970068261L));
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < 3; i2++) {
            String hexString = Integer.toHexString(iArr[i2 + 6]);
            if (hexString.length() == 1) {
                hexString = a.a(3269286668085166373L) + hexString;
            }
            sb.append(hexString);
            sb.append(a.a(3269286642315362597L));
        }
        bundle.putString(a.a(3269286650905297189L), sb.toString().toUpperCase());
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
        bundle.putInt(a.a(3269287363869868325L), i2);
        bundle.putInt(a.a(3269286178458894629L), i3);
        bundle.putInt(a.a(3269286114034385189L), i4);
        bundle.putInt(a.a(3269286032430006565L), i5);
        bundle.putInt(a.a(3269285942235693349L), i6);
        bundle.putInt(a.a(3269285856336347429L), i7);
        bundle.putInt(a.a(3269285761847066917L), i8);
        bundle.putInt(a.a(3269285736077263141L), i9);
        bundle.putInt(a.a(3269285675947720997L), i10);
        bundle.putInt(a.a(3269286749689544997L), i11);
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
        return new int[]{defaultSharedPreferences.getBoolean(context.getString(R.string.Key_DaytimeCalculationActive), false) ? Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_DaytimeCalculation), a.a(3269284877083803941L))) : 0, Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_CHLHStartDelay), a.a(3269284851314000165L))), Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_CHLHEndDelay), a.a(3269284859903934757L)))};
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v24 */
    /* JADX WARN: Type inference failed for: r0v25 */
    /* JADX WARN: Type inference failed for: r0v26 */
    /* JADX WARN: Type inference failed for: r0v27 */
    /* JADX WARN: Type inference failed for: r0v28 */
    /* JADX WARN: Type inference failed for: r0v29 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v30 */
    /* JADX WARN: Type inference failed for: r0v31 */
    /* JADX WARN: Type inference failed for: r0v32 */
    /* JADX WARN: Type inference failed for: r0v33 */
    /* JADX WARN: Type inference failed for: r0v34 */
    /* JADX WARN: Type inference failed for: r0v35 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r1v8, types: [int[]] */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v36 */
    /* JADX WARN: Type inference failed for: r2v37 */
    /* JADX WARN: Type inference failed for: r2v38 */
    /* JADX WARN: Type inference failed for: r2v39 */
    /* JADX WARN: Type inference failed for: r2v40 */
    /* JADX WARN: Type inference failed for: r2v41 */
    /* JADX WARN: Type inference failed for: r2v42 */
    /* JADX WARN: Type inference failed for: r2v43 */
    /* JADX WARN: Type inference failed for: r2v44 */
    /* JADX WARN: Type inference failed for: r2v45 */
    /* JADX WARN: Type inference failed for: r2v46 */
    /* JADX WARN: Type inference failed for: r2v47 */
    /* JADX WARN: Type inference failed for: r2v48 */
    /* JADX WARN: Type inference failed for: r2v49 */
    /* JADX WARN: Type inference failed for: r2v8 */
    public static int[] r(int i2, Context context, String str, Object obj) {
        int i3;
        ?? r2;
        f6090i = context;
        int i4 = i2 - 1;
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        int i5 = i4 + 1;
        String[] strArrSplit = context.getString(R.string.Key_Timer1Start).replace(a.a(3269285551393669413L), String.valueOf(i5)).equals(str) ? obj.toString().split(a.a(3269285525623865637L)) : defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Start).replace(a.a(3269285534213800229L), String.valueOf(i5)), a.a(3269285508443996453L)).split(a.a(3269285499854061861L));
        int i6 = Integer.parseInt(strArrSplit[0]);
        int i7 = Integer.parseInt(strArrSplit[1]);
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i6);
        calendar.set(12, i7);
        Calendar calendar2 = Calendar.getInstance(TimeZone.getTimeZone(a.a(3269285474084258085L)));
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        int i8 = calendar2.get(11);
        int i9 = calendar2.get(12);
        boolean z = x(R.string.Key_Timer1Active).replace(a.a(3269285456904388901L), String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(x(R.string.Key_Timer1Active).replace(a.a(3269285465494323493L), String.valueOf(i5)), false);
        int i10 = context.getString(R.string.Key_Timer1Duration).replace(a.a(3269285439724519717L), String.valueOf(i5)).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(defaultSharedPreferences.getString(context.getString(R.string.Key_Timer1Duration).replace(a.a(3269285448314454309L), String.valueOf(i5)), a.a(3269285422544650533L)));
        boolean z2 = context.getString(R.string.Key_Timer1Repeat).replace(a.a(3269285426839617829L), String.valueOf(i5)).equals(str) ? Boolean.parseBoolean(obj.toString()) : defaultSharedPreferences.getBoolean(context.getString(R.string.Key_Timer1Repeat).replace(a.a(3269285401069814053L), String.valueOf(i5)), false);
        Iterator<String> it = (context.getString(R.string.Key_Timer1Days).replace(a.a(3269285409659748645L), String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Days).replace(a.a(3269285383889944869L), String.valueOf(i5)), Collections.emptySet())).iterator();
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
        Set<String> stringSet = context.getString(R.string.Key_Timer1Type).replace(a.a(3269285392479879461L), String.valueOf(i5)).equals(str) ? (Set) obj : defaultSharedPreferences.getStringSet(context.getString(R.string.Key_Timer1Type).replace(a.a(3269285366710075685L), String.valueOf(i5)), Collections.emptySet());
        boolean zContains = stringSet.contains(context.getString(R.string.Key_HeatingOrVentilation));
        ?? r0 = zContains;
        if (stringSet.contains(a.a(3269285375300010277L))) {
            r0 = (zContains ? 1 : 0) | 2;
        }
        ?? r1 = r0;
        if (stringSet.contains(a.a(3269285345235239205L))) {
            r1 = (r0 == true ? 1 : 0) | 4;
        }
        ?? r9 = r1;
        if (stringSet.contains(a.a(3269285306580533541L))) {
            r9 = (r1 == true ? 1 : 0) | 8;
        }
        ?? r10 = r9;
        if (stringSet.contains(a.a(3269285250745958693L))) {
            r10 = (r9 == true ? 1 : 0) | 16;
        }
        ?? r11 = r10;
        if (stringSet.contains(a.a(3269285212091253029L))) {
            r11 = (r10 == true ? 1 : 0) | 32;
        }
        ?? r12 = r11;
        if (stringSet.contains(a.a(3269285190616416549L))) {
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

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v17 */
    /* JADX WARN: Type inference failed for: r12v18 */
    /* JADX WARN: Type inference failed for: r12v19 */
    /* JADX WARN: Type inference failed for: r12v20 */
    /* JADX WARN: Type inference failed for: r12v21 */
    /* JADX WARN: Type inference failed for: r12v22 */
    /* JADX WARN: Type inference failed for: r12v23 */
    /* JADX WARN: Type inference failed for: r12v24 */
    /* JADX WARN: Type inference failed for: r12v4 */
    /* JADX WARN: Type inference failed for: r12v5 */
    /* JADX WARN: Type inference failed for: r12v6 */
    /* JADX WARN: Type inference failed for: r12v7 */
    /* JADX WARN: Type inference failed for: r4v8, types: [int[]] */
    public static int[] u(String str, Object obj) {
        int i2;
        int i3;
        int i4 = x(R.string.Key_Comfort_number_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.Key_Comfort_number_module), a.a(3269283562823811365L)));
        int i5 = x(R.string.Key_Turn_Light_module).equals(str) ? Integer.parseInt(obj.toString()) / 10 : j.getInt(x(R.string.Key_Turn_Light_module), 0) / 10;
        boolean z = x(R.string.Key_CorneringComfortBlink_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringComfortBlink_module), false);
        boolean z2 = x(R.string.Key_CorneringLightAlwaysOn_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_CorneringLightAlwaysOn_module), false);
        int i6 = x(R.string.Key_TurnLight_OT_module).equals(str) ? Integer.parseInt(obj.toString()) / 20 : j.getInt(x(R.string.Key_TurnLight_OT_module), 0) / 20;
        Set<String> stringSet = x(R.string.Key_DRL_module).equals(str) ? (Set) obj : j.getStringSet(x(R.string.Key_DRL_module), Collections.emptySet());
        int i7 = x(R.string.key_DRL_ignition_module).equals(str) ? Integer.parseInt(obj.toString()) : Integer.parseInt(j.getString(x(R.string.key_DRL_ignition_module), a.a(3269283571413745957L)));
        boolean z3 = x(R.string.Key_HighWayLights_module).equals(str) ? Boolean.parseBoolean(obj.toString()) : j.getBoolean(x(R.string.Key_HighWayLights_module), false);
        if (z2) {
            i5 |= 16;
        }
        if (z) {
            i5 |= 32;
        }
        boolean zContains = stringSet.contains(a.a(3269283545643942181L));
        ?? r12 = zContains;
        if (stringSet.contains(a.a(3269283519874138405L))) {
            r12 = (zContains ? 1 : 0) | 2;
        }
        ?? r13 = r12;
        if (stringSet.contains(a.a(3269284563551191333L))) {
            r13 = (r12 == true ? 1 : 0) | 4;
        }
        ?? r14 = r13;
        if (stringSet.contains(a.a(3269284546371322149L))) {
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
                sb2.insert(0, a.a(3269279864856969509L));
            }
            sb.append(sb2.toString());
            if (i2 != 19) {
                sb.append(a.a(3269279839087165733L));
            }
        }
        Bundle bundle = new Bundle();
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(a.a(3269279847677100325L));
        String str = simpleDateFormat.format(new Date(j2));
        bundle.putString(a.a(3269279736007950629L), sb.toString());
        String strReplaceAll = sb.toString().replaceAll(a.a(3269279693058277669L), a.a(3269279667288473893L));
        g(strReplaceAll);
        if (strReplaceAll.length() == 20) {
            f6085d = strReplaceAll;
        }
        bundle.putString(a.a(3269279662993506597L), simpleDateFormat.format(new Date(System.currentTimeMillis())));
        bundle.putString(a.a(3269287312330260773L), str);
        bundle.putFloat(a.a(3269287260790653221L), f2);
        String str2 = ((String.valueOf(iArr[20]) + a.a(3269287209251045669L) + String.valueOf(iArr[21])) + a.a(3269287217840980261L) + String.valueOf(iArr[22])) + a.a(3269287192071176485L) + String.valueOf(iArr[23]);
        f6084c = str2;
        PreferenceManager.getDefaultSharedPreferences(context).edit().putString(context.getString(R.string.Key_lastFW), str2).apply();
        int i3 = iArr[24];
        int i4 = iArr[25];
        bundle.putString(a.a(3269287200661111077L), str2);
        bundle.putInt(a.a(3269287127646667045L), i4);
        if (i3 == 0) {
            bundle.putString(a.a(3269287046042288421L), a.a(3269286994502680869L));
        } else if (i3 == 1) {
            bundle.putString(a.a(3269286964437909797L), a.a(3269286912898302245L));
        } else if (i3 == 2) {
            bundle.putString(a.a(3269286826998956325L), a.a(3269286775459348773L));
        } else if (i3 == 3) {
            bundle.putString(a.a(3269287767596794149L), a.a(3269287716057186597L));
        } else {
            bundle.putString(a.a(3269287638747775269L), a.a(3269287587208167717L) + i3);
        }
        if (!f6087f) {
            long j3 = j2 / 1000;
            if (j3 + 10 < System.currentTimeMillis() / 1000 || j3 - 10 > System.currentTimeMillis() / 1000) {
                Log.d(a.a(3269287514193723685L), a.a(3269287462654116133L) + ((System.currentTimeMillis() / 1000) - j3));
                J();
                bundle.putBoolean(a.a(3269287411114508581L), true);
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
        String str = (String.valueOf(iArr[4]) + a.a(3269279873446904101L) + String.valueOf(iArr[5])) + a.a(3269279882036838693L) + String.valueOf(iArr[6]);
        if (iArr[7] < 79) {
            k = true;
        }
        return str + a.a(3269279856267034917L) + String.valueOf(iArr[7]);
    }

    public static void z() {
        UsbService.w(o1.l0(new int[]{171, 3, 170, 8, 0}), false);
    }
}
