package com.e39.ak.e39ibus.app;

import android.app.Dialog;
import android.app.DialogFragment;
import android.app.TimePickerDialog;
import android.content.DialogInterface;
import android.os.Bundle;
import android.text.format.DateFormat;
import android.util.Log;
import android.widget.TimePicker;
import android.widget.Toast;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: compiled from: TimePickerFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class b3 extends DialogFragment implements TimePickerDialog.OnTimeSetListener {

    /* JADX INFO: compiled from: TimePickerFragment.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ b2 f4878b;

        a(b2 b2Var) {
            this.f4878b = b2Var;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f4878b.r();
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            this.f4878b.m();
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            this.f4878b.f();
            b2.k = true;
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e4) {
                e4.printStackTrace();
            }
            UsbService.w(this.f4878b.e(6, false), false);
        }
    }

    /* JADX INFO: compiled from: TimePickerFragment.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ b2 f4880b;

        b(b2 b2Var) {
            this.f4880b = b2Var;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f4880b.r();
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            this.f4880b.n();
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            this.f4880b.f();
            b2.k = true;
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e4) {
                e4.printStackTrace();
            }
            UsbService.w(this.f4880b.e(6, false), false);
        }
    }

    private boolean a(String str, Object obj) {
        String str2;
        String str3;
        int i2;
        int i3;
        String str4;
        int i4;
        Set<String> set;
        b3 b3Var = this;
        String str5 = str;
        String str6 = "[^\\d]";
        String str7 = "1";
        Set<String> stringSet = str5.equals(b3Var.getString(R.string.Key_Timer1Days).replace("1", str5.replaceAll("[^\\d]", ""))) ? (Set) obj : MainActivity.y.getStringSet(b3Var.getString(R.string.Key_Timer1Days).replace("1", str5.replaceAll("[^\\d]", "")), Collections.emptySet());
        String str8 = "06:00";
        String str9 = ":";
        String[] strArrSplit = str5.equals(b3Var.getString(R.string.Key_Timer1Start).replace("1", str5.replaceAll("[^\\d]", ""))) ? obj.toString().split(":") : MainActivity.y.getString(b3Var.getString(R.string.Key_Timer1Start).replace("1", str5.replaceAll("[^\\d]", "")), "06:00").split(":");
        int i5 = str5.equals(b3Var.getString(R.string.Key_Timer1Duration).replace("1", str5.replaceAll("[^\\d]", ""))) ? Integer.parseInt(obj.toString()) : Integer.parseInt(MainActivity.y.getString(b3Var.getString(R.string.Key_Timer1Duration).replace("1", str5.replaceAll("[^\\d]", "")), "0"));
        Log.d("timerChanged", str5 + " " + stringSet.toString() + " " + Arrays.toString(strArrSplit) + " " + i5);
        if (i5 == 0) {
            return true;
        }
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, Integer.parseInt(strArrSplit[0]));
        calendar.set(12, Integer.parseInt(strArrSplit[1]));
        int i6 = 1;
        while (i6 <= 8) {
            Log.d("timerNo", "" + i6);
            if (i6 == Integer.parseInt(str5.replaceAll(str6, ""))) {
                set = stringSet;
            } else {
                Set<String> stringSet2 = MainActivity.y.getStringSet(b3Var.getString(R.string.Key_Timer1Days).replace(str7, String.valueOf(i6)), Collections.emptySet());
                String[] strArrSplit2 = MainActivity.y.getString(b3Var.getString(R.string.Key_Timer1Start).replace(str7, String.valueOf(i6)), str8).split(str9);
                int i7 = Integer.parseInt(MainActivity.y.getString(b3Var.getString(R.string.Key_Timer1Duration).replace(str7, String.valueOf(i6)), "0"));
                if (i7 != 0) {
                    Calendar calendar2 = Calendar.getInstance();
                    calendar2.set(11, Integer.parseInt(strArrSplit2[0]));
                    calendar2.set(12, Integer.parseInt(strArrSplit2[1]));
                    Iterator<String> it = stringSet.iterator();
                    while (it.hasNext()) {
                        String next = it.next();
                        Set<String> set2 = stringSet;
                        String str10 = str7;
                        if (stringSet2.contains(next)) {
                            StringBuilder sb = new StringBuilder();
                            sb.append(next);
                            sb.append(" ");
                            str2 = str8;
                            sb.append(stringSet2.toString());
                            sb.append(" ");
                            sb.append(Arrays.toString(strArrSplit2));
                            sb.append(" ");
                            sb.append(i7);
                            Log.d("timerHasDay", sb.toString());
                            calendar.set(7, Integer.parseInt(next));
                            calendar2.set(7, Integer.parseInt(next));
                            StringBuilder sb2 = new StringBuilder();
                            sb2.append("");
                            str3 = str9;
                            sb2.append(((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 60) / 1000);
                            Log.d("timerDiff", sb2.toString());
                            if (calendar.getTimeInMillis() <= calendar2.getTimeInMillis()) {
                                i4 = i6;
                                if (calendar.getTimeInMillis() < calendar2.getTimeInMillis()) {
                                    Log.d("timerDiff", "" + (((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 60) / 1000) + " <-> " + i5);
                                    if (((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 60) / 1000 < i5) {
                                        i2 = i4;
                                    }
                                }
                                return false;
                            }
                            Log.d("timerDiff", "" + (((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 60) / 1000) + " <-> " + i7);
                            i2 = i6;
                            if (((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 60) / 1000 < i7) {
                                return false;
                            }
                        } else {
                            str2 = str8;
                            str3 = str9;
                            i2 = i6;
                        }
                        i2 = i4;
                        if (stringSet2.contains(String.valueOf(Integer.parseInt(next) - 1)) || (Integer.parseInt(next) == 1 && stringSet2.contains(String.valueOf(7)))) {
                            Log.d("timerDayBefore", next + " " + stringSet2.toString() + " " + Arrays.toString(strArrSplit2) + " " + i7);
                            calendar.set(7, Integer.parseInt(next));
                            if (Integer.parseInt(next) == 1) {
                                i3 = 7;
                                calendar2.set(7, Integer.parseInt(next));
                                calendar2.setTimeInMillis(calendar2.getTimeInMillis() - 86400000);
                            } else {
                                i3 = 7;
                                calendar2.set(7, Integer.parseInt(next) - 1);
                            }
                            Log.d("timerDays", "current:" + calendar.get(i3) + " before: " + calendar2.get(i3));
                            if (calendar.getTimeInMillis() <= calendar2.getTimeInMillis()) {
                                str4 = "timerDays";
                                if (calendar.getTimeInMillis() < calendar2.getTimeInMillis()) {
                                    Log.d("timerDiffBefore", "" + (((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 60) / 1000) + " <-> " + i5);
                                    if (((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 60) / 1000 < i5) {
                                        return false;
                                    }
                                }
                                return false;
                            }
                            Log.d("timerDiffBefore", "" + (((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 60) / 1000) + " <-> " + i7);
                            str4 = "timerDays";
                            if (((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 60) / 1000 < i7) {
                                return false;
                            }
                        } else {
                            strArrSplit2 = strArrSplit2;
                            stringSet2 = stringSet2;
                            str4 = "timerDays";
                        }
                        if (stringSet2.contains(String.valueOf(Integer.parseInt(next) + 1)) || (Integer.parseInt(next) == 7 && stringSet2.contains(String.valueOf(1)))) {
                            Log.d("timerDayAfter", next + " " + stringSet2.toString() + " " + Arrays.toString(strArrSplit2) + " " + i7);
                            calendar.set(7, Integer.parseInt(next));
                            if (Integer.parseInt(next) == 7) {
                                calendar2.set(7, Integer.parseInt(next));
                                calendar2.setTimeInMillis(calendar2.getTimeInMillis() + 86400000);
                            } else {
                                calendar2.set(7, Integer.parseInt(next) + 1);
                            }
                            Log.d(str4, "current:" + calendar.get(7) + " after: " + calendar2.get(7));
                            if (calendar.getTimeInMillis() > calendar2.getTimeInMillis()) {
                                Log.d("timerDiffAfter", "" + (((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 60) / 1000) + " <-> " + i7);
                                if (((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 60) / 1000 < i7) {
                                    return false;
                                }
                            } else {
                                if (calendar.getTimeInMillis() >= calendar2.getTimeInMillis()) {
                                    return false;
                                }
                                Log.d("timerDiffAfter", "" + (((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 60) / 1000) + " <-> " + i5);
                                if (((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 60) / 1000 < i5) {
                                    return false;
                                }
                            }
                        }
                        stringSet2 = stringSet2;
                        i6 = i2;
                        stringSet = set2;
                        str7 = str10;
                        str8 = str2;
                        str9 = str3;
                        it = it;
                        strArrSplit2 = strArrSplit2;
                    }
                }
                set = stringSet;
            }
            i6++;
            b3Var = this;
            str5 = str;
            str6 = str6;
            stringSet = set;
            str7 = str7;
            str8 = str8;
            str9 = str9;
        }
        return true;
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        com.e39.ak.e39ibus.app.j2.b.c0 = false;
        com.e39.ak.e39ibus.app.j2.b.d0 = false;
        PrefsFragment.l0 = false;
        PrefsFragment.m0 = false;
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        Bundle arguments = getArguments();
        Calendar calendar = Calendar.getInstance();
        int i2 = calendar.get(11);
        int i3 = calendar.get(12);
        if (arguments != null && arguments.containsKey("TimerStart")) {
            String[] strArrSplit = MainActivity.y.getString(arguments.getString("TimerStart"), "06:00").split(":");
            i2 = Integer.parseInt(strArrSplit[0]);
            i3 = Integer.parseInt(strArrSplit[1]);
        }
        if (PrefsFragment.l0) {
            String string = MainActivity.y.getString(getString(R.string.Key_ComingHomeTimeEvening), "18:00");
            try {
                i2 = Integer.parseInt(string.substring(0, string.length() - 3));
                i3 = Integer.parseInt(string.substring(string.length() - 2, string.length()));
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            System.out.println("hOUR " + i2 + " minute " + i3);
        }
        if (PrefsFragment.m0) {
            String string2 = MainActivity.y.getString(getString(R.string.Key_ComingHomeTimeMorning), "8:00");
            try {
                i2 = Integer.parseInt(string2.substring(0, string2.length() - 3));
                i3 = Integer.parseInt(string2.substring(string2.length() - 2, string2.length()));
            } catch (Exception e3) {
                e3.printStackTrace();
            }
            System.out.println("hOUR " + i2 + " minute " + i3);
        }
        return new TimePickerDialog(getActivity(), this, i2, i3, DateFormat.is24HourFormat(getActivity()));
    }

    @Override // android.app.TimePickerDialog.OnTimeSetListener
    public void onTimeSet(TimePicker timePicker, int i2, int i3) {
        String strValueOf;
        String strValueOf2;
        if (i2 < 10) {
            strValueOf = "0" + String.valueOf(i2);
        } else {
            strValueOf = String.valueOf(i2);
        }
        if (i3 < 10) {
            strValueOf2 = "0" + String.valueOf(i3);
        } else {
            strValueOf2 = String.valueOf(i3);
        }
        String str = strValueOf + ":" + strValueOf2;
        if (com.e39.ak.e39ibus.app.j2.b.c0) {
            MainActivity.y.edit().putString("Timer1", strValueOf + ":" + strValueOf2).apply();
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                b2.f4874g = true;
                b2 b2Var = new b2();
                b2.f4876i = str;
                new Thread(new a(b2Var)).start();
            } else {
                UsbService.w(o1.p1(i2, i3), true);
            }
            com.e39.ak.e39ibus.app.j2.b.c0 = false;
        }
        if (com.e39.ak.e39ibus.app.j2.b.d0) {
            MainActivity.y.edit().putString("Timer2", strValueOf + ":" + strValueOf2).apply();
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                b2.f4875h = true;
                b2 b2Var2 = new b2();
                b2.j = str;
                new Thread(new b(b2Var2)).start();
            } else {
                UsbService.w(o1.q1(i2, i3), true);
            }
            com.e39.ak.e39ibus.app.j2.b.d0 = false;
        }
        if (PrefsFragment.m0) {
            MainActivity.y.edit().putString(getString(R.string.Key_ComingHomeTimeMorning), str).apply();
            PrefsFragment.m0 = false;
            if (UsbService.w) {
                try {
                    com.e39.ak.e39ibus.app.t1.c.D("", null, getActivity());
                    Toast.makeText(getActivity(), "Coming/Leaving Home time set!", 0).show();
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }
        if (PrefsFragment.l0) {
            MainActivity.y.edit().putString(getString(R.string.Key_ComingHomeTimeEvening), str).apply();
            PrefsFragment.l0 = false;
            PrefsFragment.m0 = true;
            new b3().show(getActivity().getFragmentManager(), "TimePicker");
            Toast.makeText(getActivity(), "Please select End Time too", 0).show();
        }
        Bundle arguments = getArguments();
        if (arguments == null || !arguments.containsKey("TimerStart")) {
            return;
        }
        if (!a(arguments.getString("TimerStart"), str)) {
            new e1(getActivity()).d(getString(R.string.TimerOverlap));
        } else {
            MainActivity.y.edit().putString(arguments.getString("TimerStart"), str).apply();
            com.e39.ak.e39ibus.app.t1.c.L(arguments.getInt("timerno"), getActivity().getApplicationContext(), arguments.getString("TimerStart"), str);
        }
    }
}
