package com.e39.ak.e39ibus.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.util.Timer;
import java.util.TimerTask;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: IDriveLauncherReceiver.java */
/* JADX INFO: loaded from: classes.dex */
public class q1 extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Timer f5717a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    TimerTask f5718b;

    /* JADX INFO: compiled from: IDriveLauncherReceiver.java */
    class a extends TimerTask {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5719b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Context f5720c;

        a(String str, Context context) {
            this.f5719b = str;
            this.f5720c = context;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            Intent intent = new Intent(this.f5719b + ".IBUSDataInfo");
            JSONObject jSONObject = new JSONObject();
            JSONArray jSONArray = new JSONArray();
            try {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put("DataID", "Range");
                jSONObject2.put("DataName", this.f5720c.getResources().getString(R.string.Range));
                jSONObject2.put("DataValue", o1.F);
                jSONObject2.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.t0);
                jSONArray.put(jSONObject2);
                JSONObject jSONObject3 = new JSONObject();
                jSONObject3.put("DataID", "OutdoorTemperature");
                jSONObject3.put("DataName", this.f5720c.getResources().getString(R.string.Outdoor_Temperature));
                jSONObject3.put("DataValue", o1.B);
                jSONObject3.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.w0);
                jSONArray.put(jSONObject3);
                JSONObject jSONObject4 = new JSONObject();
                jSONObject4.put("DataID", "Consumption1");
                jSONObject4.put("DataName", this.f5720c.getResources().getString(R.string.Consumption1));
                jSONObject4.put("DataValue", o1.C);
                jSONObject4.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.v0);
                jSONArray.put(jSONObject4);
                JSONObject jSONObject5 = new JSONObject();
                jSONObject5.put("DataID", "Consumption2");
                jSONObject5.put("DataName", this.f5720c.getResources().getString(R.string.Consumption2));
                jSONObject5.put("DataValue", o1.D);
                jSONObject5.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.v0);
                jSONArray.put(jSONObject5);
                JSONObject jSONObject6 = new JSONObject();
                jSONObject6.put("DataID", "AVGSpeed");
                jSONObject6.put("DataName", this.f5720c.getResources().getString(R.string.AVG_Speed));
                jSONObject6.put("DataValue", o1.E);
                jSONObject6.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.r0);
                jSONArray.put(jSONObject6);
                JSONObject jSONObject7 = new JSONObject();
                jSONObject7.put("DataID", "Speed");
                jSONObject7.put("DataName", this.f5720c.getResources().getString(R.string.Speed));
                jSONObject7.put("DataValue", String.valueOf(o1.S));
                jSONObject7.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.r0);
                jSONArray.put(jSONObject7);
                JSONObject jSONObject8 = new JSONObject();
                jSONObject8.put("DataID", "RPM");
                jSONObject8.put("DataName", this.f5720c.getResources().getString(R.string.RPM));
                jSONObject8.put("DataValue", o1.N);
                jSONObject8.put("DataUnit", this.f5720c.getResources().getString(R.string.RPM_unit));
                jSONArray.put(jSONObject8);
                JSONObject jSONObject9 = new JSONObject();
                jSONObject9.put("DataID", "Coolant");
                jSONObject9.put("DataName", this.f5720c.getResources().getString(R.string.Cooling_Temperature));
                jSONObject9.put("DataValue", o1.G);
                jSONObject9.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.w0);
                jSONArray.put(jSONObject9);
                JSONObject jSONObject10 = new JSONObject();
                jSONObject10.put("DataID", "OilTemp");
                jSONObject10.put("DataName", this.f5720c.getResources().getString(R.string.Oil_Temp));
                jSONObject10.put("DataValue", o1.H);
                jSONObject10.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.w0);
                jSONArray.put(jSONObject10);
                JSONObject jSONObject11 = new JSONObject();
                jSONObject11.put("DataID", "OilLevel");
                jSONObject11.put("DataName", this.f5720c.getResources().getString(R.string.Oillevel));
                jSONObject11.put("DataValue", String.valueOf(o1.e0));
                jSONObject11.put("DataUnit", "");
                jSONArray.put(jSONObject11);
                JSONObject jSONObject12 = new JSONObject();
                jSONObject12.put("DataID", "EngineStatus");
                jSONObject12.put("DataName", this.f5720c.getResources().getString(R.string.Engine));
                if (com.e39.ak.e39ibus.app.j2.a.I1) {
                    jSONObject12.put("DataValue", this.f5720c.getResources().getString(R.string.Engine_ready));
                } else {
                    jSONObject12.put("DataValue", this.f5720c.getResources().getString(R.string.Engine_cold));
                }
                jSONObject12.put("DataUnit", "");
                jSONArray.put(jSONObject12);
                JSONObject jSONObject13 = new JSONObject();
                jSONObject13.put("DataID", "Mileage");
                jSONObject13.put("DataName", this.f5720c.getResources().getString(R.string.Mileage));
                jSONObject13.put("DataValue", o1.K);
                jSONObject13.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.t0);
                jSONArray.put(jSONObject13);
                JSONObject jSONObject14 = new JSONObject();
                jSONObject14.put("DataID", "FuelLevel");
                jSONObject14.put("DataName", this.f5720c.getResources().getString(R.string.fuellevel));
                jSONObject14.put("DataValue", o1.J);
                jSONObject14.put("DataUnit", com.e39.ak.e39ibus.app.j2.a.y0);
                jSONArray.put(jSONObject14);
                JSONObject jSONObject15 = new JSONObject();
                jSONObject15.put("DataID", "Voltage");
                jSONObject15.put("DataName", this.f5720c.getResources().getString(R.string.Voltage));
                jSONObject15.put("DataValue", o1.I);
                jSONObject15.put("DataUnit", this.f5720c.getResources().getString(R.string.Voltage_unit));
                jSONArray.put(jSONObject15);
                new JSONObject();
                jSONObject.put("OBCData", jSONArray);
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
            intent.putExtra("OBC_Data", jSONObject.toString());
            this.f5720c.sendBroadcast(intent);
        }
    }

    /* JADX WARN: Code duplicated, block: B:106:0x03f0  */
    /* JADX WARN: Code duplicated, block: B:109:0x0406  */
    /* JADX WARN: Code duplicated, block: B:111:0x040a  */
    /* JADX WARN: Code duplicated, block: B:114:0x0411  */
    /* JADX WARN: Code duplicated, block: B:117:0x0427  */
    /* JADX WARN: Code duplicated, block: B:119:0x0440  */
    /* JADX WARN: Code duplicated, block: B:131:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:132:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:22:0x0258 A[LOOP:1: B:21:0x0256->B:22:0x0258, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:30:0x02b8  */
    /* JADX WARN: Code duplicated, block: B:32:0x02bc  */
    /* JADX WARN: Code duplicated, block: B:35:0x02c6  */
    /* JADX WARN: Code duplicated, block: B:38:0x02d1  */
    /* JADX WARN: Code duplicated, block: B:41:0x02dc  */
    /* JADX WARN: Code duplicated, block: B:44:0x02e7  */
    /* JADX WARN: Code duplicated, block: B:47:0x02f1  */
    /* JADX WARN: Code duplicated, block: B:49:0x02f5  */
    /* JADX WARN: Code duplicated, block: B:52:0x02ff  */
    /* JADX WARN: Code duplicated, block: B:55:0x030a  */
    /* JADX WARN: Code duplicated, block: B:58:0x0315  */
    /* JADX WARN: Code duplicated, block: B:61:0x0320  */
    /* JADX WARN: Code duplicated, block: B:64:0x032a  */
    /* JADX WARN: Code duplicated, block: B:66:0x032e  */
    /* JADX WARN: Code duplicated, block: B:69:0x0338  */
    /* JADX WARN: Code duplicated, block: B:72:0x0343  */
    /* JADX WARN: Code duplicated, block: B:75:0x034e  */
    /* JADX WARN: Code duplicated, block: B:78:0x0358  */
    /* JADX WARN: Code duplicated, block: B:80:0x035c  */
    /* JADX WARN: Code duplicated, block: B:83:0x0367  */
    /* JADX WARN: Code duplicated, block: B:86:0x0372  */
    /* JADX WARN: Code duplicated, block: B:89:0x037d  */
    /* JADX WARN: Code duplicated, block: B:92:0x0387  */
    /* JADX WARN: Code duplicated, block: B:95:0x0392  */
    /* JADX WARN: Code duplicated, block: B:98:0x039d  */
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Timer timer;
        int i2;
        String[] strArrSplit;
        JSONArray jSONArray;
        int length;
        JSONArray jSONArray2;
        String[] stringArray;
        String[] stringArray2;
        String packageName = context.getPackageName();
        if (intent.getAction().equals("idrivelauncher.requestdata")) {
            Log.i("iDriveLauncherReceiver", "broadcasts started");
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
            int[] iArr = {R.id.next_alert_brakefluid, R.id.next_alert_brakepads_front, R.id.next_alert_brakepads_rear, R.id.next_alert_coolant, R.id.next_alert_engine_oil, R.id.next_alert_vehicle_check, R.id.next_alert_vehicle_inspection, R.id.next_alert_gearbox_service};
            Intent intent2 = new Intent(packageName + ".IBUSServiceInfo");
            JSONObject jSONObject = new JSONObject();
            JSONArray jSONArray3 = new JSONArray();
            try {
                View viewInflate = ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.fragment_serviceinfo, (ViewGroup) null);
                int i3 = 0;
                for (int i4 = 8; i3 < i4; i4 = 8) {
                    String resourceEntryName = context.getResources().getResourceEntryName(iArr[i3]);
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("ServiceID", resourceEntryName.replace("next_alert_", ""));
                    jSONObject2.put("ServiceName", ((TextView) viewInflate.findViewById(context.getResources().getIdentifier("name_" + resourceEntryName.replace("next_alert_", ""), "id", packageName))).getText());
                    i2 = 0;
                    try {
                        jSONObject2.put("DistanceIsSet", defaultSharedPreferences.getBoolean("KMOption " + resourceEntryName, false));
                        jSONObject2.put("DistanceValue", defaultSharedPreferences.getString(resourceEntryName + "KM", "0"));
                        jSONObject2.put("DistanceUnit", com.e39.ak.e39ibus.app.j2.a.t0);
                        jSONObject2.put("DateIsSet", defaultSharedPreferences.getBoolean("DateOption " + resourceEntryName, false));
                        jSONObject2.put("DateValue", defaultSharedPreferences.getString(resourceEntryName + "Date", "---"));
                        jSONArray3.put(jSONObject2);
                        i3++;
                    } catch (JSONException e2) {
                        e = e2;
                        e.printStackTrace();
                        intent2.putExtra("Service_Data", jSONObject.toString());
                        Log.i("iDriveServiceIntent", "was sent");
                        context.sendBroadcast(intent2);
                        Intent intent3 = new Intent(packageName + ".IBUSCheckControlInfo");
                        strArrSplit = defaultSharedPreferences.getString("CheckControlMessages", "").split(",");
                        JSONObject jSONObject3 = new JSONObject();
                        jSONArray = new JSONArray();
                        length = strArrSplit.length;
                        while (i2 < length) {
                            jSONArray.put(strArrSplit[i2]);
                            i2++;
                        }
                        jSONObject3.put("CheckControlData", jSONArray);
                        intent3.putExtra("Check_Control_Data", jSONObject3.toString());
                        Log.i("iDriveCCIntent", jSONObject3.toString());
                        context.sendBroadcast(intent3);
                        JSONObject jSONObject4 = new JSONObject();
                        jSONArray2 = new JSONArray();
                        stringArray = context.getResources().getStringArray(R.array.coming_home_lights_array);
                        stringArray2 = context.getResources().getStringArray(R.array.light_array);
                        if (o1.n.T) {
                            if (o1.n.G) {
                                jSONArray2.put(stringArray2[5]);
                            }
                            if (o1.n.H) {
                                jSONArray2.put(stringArray2[9]);
                            }
                            if (o1.n.I) {
                                jSONArray2.put(stringArray2[11]);
                            }
                            if (o1.n.J) {
                                jSONArray2.put(stringArray2[13]);
                            }
                            if (o1.n.M) {
                                jSONArray2.put(stringArray2[1]);
                            }
                        }
                        if (o1.n.S) {
                            if (o1.n.G) {
                                jSONArray2.put(stringArray2[6]);
                            }
                            if (o1.n.H) {
                                jSONArray2.put(stringArray2[10]);
                            }
                            if (o1.n.I) {
                                jSONArray2.put(stringArray2[12]);
                            }
                            if (o1.n.J) {
                                jSONArray2.put(stringArray2[14]);
                            }
                            if (o1.n.L) {
                                jSONArray2.put(stringArray2[2]);
                            }
                        }
                        if (o1.n.U) {
                            if (o1.n.G) {
                                jSONArray2.put(stringArray2[7]);
                            }
                            if (o1.n.K) {
                                jSONArray2.put(stringArray2[15]);
                            }
                            if (o1.n.P) {
                                jSONArray2.put(stringArray2[20]);
                            }
                            if (o1.n.M) {
                                jSONArray2.put(stringArray2[3]);
                            }
                        }
                        if (o1.n.V) {
                            if (o1.n.G) {
                                jSONArray2.put(stringArray2[8]);
                            }
                            if (o1.n.K) {
                                jSONArray2.put(stringArray2[16]);
                            }
                            if (o1.n.P) {
                                jSONArray2.put(stringArray2[21]);
                            }
                            if (o1.n.L) {
                                jSONArray2.put(stringArray2[4]);
                            }
                        }
                        if (o1.n.R) {
                            jSONArray2.put(stringArray[8]);
                        }
                        if (o1.n.W) {
                            jSONArray2.put(stringArray2[17]);
                        }
                        if (o1.n.X) {
                            jSONArray2.put(stringArray2[18]);
                        }
                        jSONObject4.put("DefectiveLights", jSONArray2);
                        Intent intent4 = new Intent(packageName + ".IBUSDefectiveLights");
                        intent4.putExtra("Defective_Lights", jSONObject4.toString());
                        context.sendBroadcast(intent4);
                        this.f5718b = new a(packageName, context);
                        if (this.f5717a == null) {
                            Timer timer2 = new Timer();
                            this.f5717a = timer2;
                            timer2.scheduleAtFixedRate(this.f5718b, 0L, 1000L);
                        }
                        if (o1.f0()) {
                            if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                                com.e39.ak.e39ibus.app.j2.a.W2();
                            }
                            if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                                com.e39.ak.e39ibus.app.j2.a.V2();
                            }
                        }
                        if (intent.getAction().equals("idrivelauncher.finish")) {
                            Log.i("iDriveLauncherReceiver", "broadcasts stopped");
                            timer = this.f5717a;
                            if (timer != null) {
                                timer.cancel();
                                this.f5717a = null;
                            }
                        }
                    }
                }
                i2 = 0;
                jSONObject.put("ServiceData", jSONArray3);
            } catch (JSONException e3) {
                e = e3;
                i2 = 0;
            }
            intent2.putExtra("Service_Data", jSONObject.toString());
            Log.i("iDriveServiceIntent", "was sent");
            context.sendBroadcast(intent2);
            Intent intent5 = new Intent(packageName + ".IBUSCheckControlInfo");
            strArrSplit = defaultSharedPreferences.getString("CheckControlMessages", "").split(",");
            JSONObject jSONObject5 = new JSONObject();
            jSONArray = new JSONArray();
            length = strArrSplit.length;
            while (i2 < length) {
                jSONArray.put(strArrSplit[i2]);
                i2++;
            }
            try {
                jSONObject5.put("CheckControlData", jSONArray);
            } catch (JSONException e4) {
                e4.printStackTrace();
            }
            intent5.putExtra("Check_Control_Data", jSONObject5.toString());
            Log.i("iDriveCCIntent", jSONObject5.toString());
            context.sendBroadcast(intent5);
            JSONObject jSONObject6 = new JSONObject();
            jSONArray2 = new JSONArray();
            stringArray = context.getResources().getStringArray(R.array.coming_home_lights_array);
            stringArray2 = context.getResources().getStringArray(R.array.light_array);
            if (o1.n.T) {
                if (o1.n.G) {
                    jSONArray2.put(stringArray2[5]);
                }
                if (o1.n.H) {
                    jSONArray2.put(stringArray2[9]);
                }
                if (o1.n.I) {
                    jSONArray2.put(stringArray2[11]);
                }
                if (o1.n.J) {
                    jSONArray2.put(stringArray2[13]);
                }
                if (o1.n.M) {
                    jSONArray2.put(stringArray2[1]);
                }
            }
            if (o1.n.S) {
                if (o1.n.G) {
                    jSONArray2.put(stringArray2[6]);
                }
                if (o1.n.H) {
                    jSONArray2.put(stringArray2[10]);
                }
                if (o1.n.I) {
                    jSONArray2.put(stringArray2[12]);
                }
                if (o1.n.J) {
                    jSONArray2.put(stringArray2[14]);
                }
                if (o1.n.L) {
                    jSONArray2.put(stringArray2[2]);
                }
            }
            if (o1.n.U) {
                if (o1.n.G) {
                    jSONArray2.put(stringArray2[7]);
                }
                if (o1.n.K) {
                    jSONArray2.put(stringArray2[15]);
                }
                if (o1.n.P) {
                    jSONArray2.put(stringArray2[20]);
                }
                if (o1.n.M) {
                    jSONArray2.put(stringArray2[3]);
                }
            }
            if (o1.n.V) {
                if (o1.n.G) {
                    jSONArray2.put(stringArray2[8]);
                }
                if (o1.n.K) {
                    jSONArray2.put(stringArray2[16]);
                }
                if (o1.n.P) {
                    jSONArray2.put(stringArray2[21]);
                }
                if (o1.n.L) {
                    jSONArray2.put(stringArray2[4]);
                }
            }
            if (o1.n.R) {
                jSONArray2.put(stringArray[8]);
            }
            if (o1.n.W) {
                jSONArray2.put(stringArray2[17]);
            }
            if (o1.n.X) {
                jSONArray2.put(stringArray2[18]);
            }
            try {
                jSONObject6.put("DefectiveLights", jSONArray2);
            } catch (JSONException e5) {
                e5.printStackTrace();
            }
            Intent intent6 = new Intent(packageName + ".IBUSDefectiveLights");
            intent6.putExtra("Defective_Lights", jSONObject6.toString());
            context.sendBroadcast(intent6);
            this.f5718b = new a(packageName, context);
            if (this.f5717a == null) {
                Timer timer3 = new Timer();
                this.f5717a = timer3;
                timer3.scheduleAtFixedRate(this.f5718b, 0L, 1000L);
            }
            if (o1.f0()) {
                if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                    com.e39.ak.e39ibus.app.j2.a.W2();
                }
                if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                    com.e39.ak.e39ibus.app.j2.a.V2();
                }
            }
        }
        if (intent.getAction().equals("idrivelauncher.finish")) {
            Log.i("iDriveLauncherReceiver", "broadcasts stopped");
            timer = this.f5717a;
            if (timer != null) {
                timer.cancel();
                this.f5717a = null;
            }
        }
    }
}
