package com.e39.ak.e39ibus.app;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.util.Log;
import java.util.Arrays;
import java.util.Objects;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: DeepOBDReceiver.java */
/* JADX INFO: loaded from: classes.dex */
public class h1 extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f5162a = "de.holeschak.bmw_deep_obd.Notification.Info";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f5163b = "de.holeschak.bmw_deep_obd.deep_obd_results";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f5164c = "com.e39.ak.e39ibus.app.DEEP_OBD_OBD_DATA";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f5165d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f5166e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static String f5167f = "";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static String f5168g = "";

    public static void a(Activity activity, String str) {
        Intent intent = new Intent("de.holeschak.bmw_deep_obd.Action.Command");
        intent.putExtra("action", "new_page:" + str);
        activity.sendBroadcast(intent);
    }

    public IntentFilter b() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("de.holeschak.bmw_deep_obd.Notification.Info");
        intentFilter.addAction("de.holeschak.bmw_deep_obd.deep_obd_results");
        return intentFilter;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (Objects.equals(intent.getAction(), "de.holeschak.bmw_deep_obd.deep_obd_results")) {
            Log.i("TEST", "de.holeschak.bmw_deep_obd.deep_obd_results");
            Bundle extras = intent.getExtras();
            for (String str : extras.keySet()) {
                try {
                    Log.i("Array ExtraIntent", str + " = \"" + Arrays.toString((String[]) extras.get(str)) + "\"");
                } catch (Exception unused) {
                    Log.i("Extra Intent", str + " = \"" + extras.get(str) + "\"");
                }
            }
            if (intent.hasExtra("EXECUTE_NEW_JOB") && intent.hasExtra("SGBD")) {
                if (intent.getStringExtra("EXECUTE_NEW_JOB").equals(f5168g) && intent.getStringExtra("SGBD").equals(f5167f)) {
                    f5166e = false;
                    return;
                }
                return;
            }
            if (intent.hasExtra("JOBNAME")) {
                if (intent.getStringExtra("JOBNAME").equals("IDENT")) {
                    intent.setAction("IBUS_IDENTITY");
                    intent.putExtra("IDENT_NAMES", true);
                    b.o.a.a.b(context).d(intent);
                } else if (intent.getStringExtra("JOBNAME").equals("FS_LOESCHEN")) {
                    intent.setAction("IBUS_FAULTS");
                    intent.putExtra("FAULT_DELETED", true);
                    b.o.a.a.b(context).d(intent);
                    com.e39.ak.e39ibus.app.r1.c.d0 = false;
                }
            } else if (intent.hasExtra("LAST_FAULT")) {
                intent.setAction("IBUS_FAULTS");
                b.o.a.a.b(context).d(intent);
            }
            Intent intent2 = new Intent("de.holeschak.bmw_deep_obd.Action.Command");
            intent2.putExtra("custom_action", "ibus_app_ack");
            context.sendBroadcast(intent2);
            return;
        }
        if (Objects.equals(intent.getAction(), "de.holeschak.bmw_deep_obd.Notification.Info")) {
            try {
                if (intent.getExtras() != null) {
                    String stringExtra = intent.getStringExtra("action");
                    if (Objects.equals(stringExtra, "connect")) {
                        Log.i("DeepOBDReceiver", "connected " + intent.getStringExtra("connect"));
                    }
                    if (Objects.equals(stringExtra, "disconnect")) {
                        Log.i("DeepOBDReceiver", "disconnected " + intent.getStringExtra("disconnect"));
                    }
                    if (Objects.equals(stringExtra, "page_change")) {
                        Log.i("DeepOBDReceiver", "Page was changed");
                    }
                    if (intent.hasExtra("obd_data")) {
                        f5165d = true;
                        String stringExtra2 = intent.getStringExtra("obd_data");
                        if (stringExtra2 == null || Objects.equals(stringExtra2, "")) {
                            return;
                        }
                        try {
                            JSONArray jSONArray = new JSONObject(stringExtra2).getJSONArray("ObdData");
                            String[] strArr = new String[jSONArray.length()];
                            String[] strArr2 = new String[jSONArray.length()];
                            Intent intent3 = new Intent("com.e39.ak.e39ibus.app.DEEP_OBD_OBD_DATA");
                            for (int i2 = 0; i2 <= jSONArray.length() - 1; i2++) {
                                JSONObject jSONObject = jSONArray.getJSONObject(i2);
                                strArr[i2] = jSONObject.getString("Name");
                                strArr2[i2] = jSONObject.getString("Value");
                                if (strArr[i2].toUpperCase().contains("OEL_TEMP") || strArr[i2].toUpperCase().contains("OEL_TEMPERATUR") || strArr[i2].toUpperCase().contains("OELTEMPERATUR")) {
                                    intent3.putExtra("OBD_OIL_TEMP", strArr2[i2]);
                                    int i3 = -500;
                                    try {
                                        i3 = Integer.parseInt(strArr2[i2]);
                                    } catch (Exception e2) {
                                        e2.printStackTrace();
                                        try {
                                            i3 = (int) Double.parseDouble(strArr2[i2]);
                                        } catch (Exception e3) {
                                            e3.printStackTrace();
                                        }
                                    }
                                    o1.c1 = i3;
                                }
                                if (strArr[i2].toUpperCase().contains("LDMP_LLIN") || strArr[i2].toUpperCase().contains("LADEDRUCK_WERT") || strArr[i2].toUpperCase().contains("LADEDRUCK_IST")) {
                                    intent3.putExtra("OBD_BOOST", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("LDMP_LSOLL") || strArr[i2].toUpperCase().contains("LADEDRUCK_SOLL")) {
                                    intent3.putExtra("OBD_BOOST_TARGET", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("ANMWTF") || strArr[i2].toUpperCase().contains("MOTORTEMP") || strArr[i2].toUpperCase().contains("TMOT_WERT")) {
                                    intent3.putExtra("OBD_COOLANT", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("dzmNmit".toUpperCase()) || strArr[i2].toUpperCase().contains("MOTORDREHZAHL") || strArr[i2].toUpperCase().contains("NMOT_WERT")) {
                                    intent3.putExtra("OBD_RPM", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("FGMFGAKT") || strArr[i2].toUpperCase().contains("GESCHWINDIGKEIT_") || strArr[i2].toUpperCase().contains("VFZG_WERT")) {
                                    intent3.putExtra("OBD_SPEED", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("ANMUBT") || strArr[i2].toUpperCase().contains("UBATT") || strArr[i2].toUpperCase().contains("UB_WERT")) {
                                    intent3.putExtra("OBD_VOLTAGE", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("mroMD_SOLL".toUpperCase()) || strArr[i2].toUpperCase().contains("MOTORMOMENT_")) {
                                    intent3.putExtra("OBD_TORQUE", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("LDMADF") || strArr[i2].toUpperCase().contains("ATMOSPHAERENDRUCK") || strArr[i2].toUpperCase().contains("ATMOS_DRUCK") || strArr[i2].toUpperCase().contains("UMGEBUNGSDRUCK")) {
                                    intent3.putExtra("OBD_PRESSURE", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("AROIST_5") || strArr[i2].toUpperCase().contains("LUFTMASSE_IST") || strArr[i2].toUpperCase().contains("LUFTMASSE_PRO_HUB") || strArr[i2].toUpperCase().contains("LUFTMASSE_WERT")) {
                                    intent3.putExtra("OBD_AIRMASS", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("MRMM_EMOT") || strArr[i2].toUpperCase().contains("EINSPRITZMENGE") || strArr[i2].toUpperCase().contains("MENGE_AKTUELL")) {
                                    intent3.putExtra("OBD_INJFUEL", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("EINSPRITZZEIT")) {
                                    intent3.putExtra("OBD_INJTIME", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("LAST")) {
                                    intent3.putExtra("OBD_LOAD", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("TOG_LOW_WERT")) {
                                    intent3.putExtra("OBD_TOENS_LOW", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("TOG_HIGH_WERT")) {
                                    intent3.putExtra("OBD_TOENS_HIGH", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("PWG_WINKEL")) {
                                    intent3.putExtra("OBD_PWG", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("LAMBDA_INTEGRATOR_1")) {
                                    intent3.putExtra("OBD_LAMBDA_1", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("LAMBDA_INTEGRATOR_2")) {
                                    intent3.putExtra("OBD_LAMBDA_2", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("GETRIEBETEMPERATUR")) {
                                    intent3.putExtra("OBD_GEARTEMP", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("GANG")) {
                                    intent3.putExtra("OBD_GEAR", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("_TINNEN")) {
                                    intent3.putExtra("OBD_INDOORTEMP", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("TANKINHALT")) {
                                    intent3.putExtra("OBD_FUELLEVEL", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("OFFSET_HL_WERT")) {
                                    intent3.putExtra("OBD_OFFSET_HL", strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains("OFFSET_HR_WERT")) {
                                    intent3.putExtra("OBD_OFFSET_HR", strArr2[i2]);
                                }
                            }
                            if (intent3.getExtras() != null) {
                                b.o.a.a.b(context).d(intent3);
                                return;
                            }
                            return;
                        } catch (JSONException e4) {
                            e4.printStackTrace();
                            return;
                        }
                        e.printStackTrace();
                    }
                }
            } catch (NullPointerException e5) {
                e5.printStackTrace();
            }
        }
    }
}
