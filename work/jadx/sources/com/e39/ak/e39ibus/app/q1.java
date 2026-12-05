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
            Intent intent = new Intent(this.f5719b + d.a.a.a.a(3269270445993689381L));
            JSONObject jSONObject = new JSONObject();
            JSONArray jSONArray = new JSONArray();
            try {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put(d.a.a.a.a(3269270368684278053L), d.a.a.a.a(3269270338619506981L));
                jSONObject2.put(d.a.a.a.a(3269270330029572389L), this.f5720c.getResources().getString(R.string.Range));
                jSONObject2.put(d.a.a.a.a(3269270291374866725L), o1.F);
                jSONObject2.put(d.a.a.a.a(3269271330756952357L), com.e39.ak.e39ibus.app.j2.a.t0);
                jSONArray.put(jSONObject2);
                JSONObject jSONObject3 = new JSONObject();
                jSONObject3.put(d.a.a.a.a(3269271309282115877L), d.a.a.a.a(3269271262037475621L));
                jSONObject3.put(d.a.a.a.a(3269271180433096997L), this.f5720c.getResources().getString(R.string.Outdoor_Temperature));
                jSONObject3.put(d.a.a.a.a(3269271141778391333L), o1.B);
                jSONObject3.put(d.a.a.a.a(3269271116008587557L), com.e39.ak.e39ibus.app.j2.a.w0);
                jSONArray.put(jSONObject3);
                JSONObject jSONObject4 = new JSONObject();
                jSONObject4.put(d.a.a.a.a(3269271060174012709L), d.a.a.a.a(3269271047289110821L));
                jSONObject4.put(d.a.a.a.a(3269270974274666789L), this.f5720c.getResources().getString(R.string.Consumption1));
                jSONObject4.put(d.a.a.a.a(3269270935619961125L), o1.C);
                jSONObject4.put(d.a.a.a.a(3269270909850157349L), com.e39.ak.e39ibus.app.j2.a.v0);
                jSONArray.put(jSONObject4);
                JSONObject jSONObject5 = new JSONObject();
                jSONObject5.put(d.a.a.a.a(3269270854015582501L), d.a.a.a.a(3269270841130680613L));
                jSONObject5.put(d.a.a.a.a(3269278464697631013L), this.f5720c.getResources().getString(R.string.Consumption2));
                jSONObject5.put(d.a.a.a.a(3269278426042925349L), o1.D);
                jSONObject5.put(d.a.a.a.a(3269278400273121573L), com.e39.ak.e39ibus.app.j2.a.v0);
                jSONArray.put(jSONObject5);
                JSONObject jSONObject6 = new JSONObject();
                jSONObject6.put(d.a.a.a.a(3269278344438546725L), d.a.a.a.a(3269278331553644837L));
                jSONObject6.put(d.a.a.a.a(3269278275719069989L), this.f5720c.getResources().getString(R.string.AVG_Speed));
                jSONObject6.put(d.a.a.a.a(3269278237064364325L), o1.E);
                jSONObject6.put(d.a.a.a.a(3269278211294560549L), com.e39.ak.e39ibus.app.j2.a.r0);
                jSONArray.put(jSONObject6);
                JSONObject jSONObject7 = new JSONObject();
                jSONObject7.put(d.a.a.a.a(3269278155459985701L), d.a.a.a.a(3269278142575083813L));
                jSONObject7.put(d.a.a.a.a(3269278099625410853L), this.f5720c.getResources().getString(R.string.Speed));
                jSONObject7.put(d.a.a.a.a(3269278078150574373L), String.valueOf(o1.S));
                jSONObject7.put(d.a.a.a.a(3269278018021032229L), com.e39.ak.e39ibus.app.j2.a.r0);
                jSONArray.put(jSONObject7);
                JSONObject jSONObject8 = new JSONObject();
                jSONObject8.put(d.a.a.a.a(3269277979366326565L), d.a.a.a.a(3269279048813183269L));
                jSONObject8.put(d.a.a.a.a(3269279031633314085L), this.f5720c.getResources().getString(R.string.RPM));
                jSONObject8.put(d.a.a.a.a(3269278992978608421L), o1.N);
                jSONObject8.put(d.a.a.a.a(3269278967208804645L), this.f5720c.getResources().getString(R.string.RPM_unit));
                jSONArray.put(jSONObject8);
                JSONObject jSONObject9 = new JSONObject();
                jSONObject9.put(d.a.a.a.a(3269278911374229797L), d.a.a.a.a(3269278898489327909L));
                jSONObject9.put(d.a.a.a.a(3269278864129589541L), this.f5720c.getResources().getString(R.string.Cooling_Temperature));
                jSONObject9.put(d.a.a.a.a(3269278808295014693L), o1.G);
                jSONObject9.put(d.a.a.a.a(3269278782525210917L), com.e39.ak.e39ibus.app.j2.a.w0);
                jSONArray.put(jSONObject9);
                JSONObject jSONObject10 = new JSONObject();
                jSONObject10.put(d.a.a.a.a(3269278743870505253L), d.a.a.a.a(3269278713805734181L));
                jSONObject10.put(d.a.a.a.a(3269278679445995813L), this.f5720c.getResources().getString(R.string.Oil_Temp));
                jSONObject10.put(d.a.a.a.a(3269278640791290149L), o1.H);
                jSONObject10.put(d.a.a.a.a(3269278580661748005L), com.e39.ak.e39ibus.app.j2.a.w0);
                jSONArray.put(jSONObject10);
                JSONObject jSONObject11 = new JSONObject();
                jSONObject11.put(d.a.a.a.a(3269278559186911525L), d.a.a.a.a(3269277412430643493L));
                jSONObject11.put(d.a.a.a.a(3269277390955807013L), this.f5720c.getResources().getString(R.string.Oillevel));
                jSONObject11.put(d.a.a.a.a(3269277352301101349L), String.valueOf(o1.e0));
                jSONObject11.put(d.a.a.a.a(3269277292171559205L), d.a.a.a.a(3269277270696722725L));
                jSONArray.put(jSONObject11);
                JSONObject jSONObject12 = new JSONObject();
                jSONObject12.put(d.a.a.a.a(3269277266401755429L), d.a.a.a.a(3269277236336984357L));
                jSONObject12.put(d.a.a.a.a(3269277180502409509L), this.f5720c.getResources().getString(R.string.Engine));
                if (com.e39.ak.e39ibus.app.j2.a.I1) {
                    jSONObject12.put(d.a.a.a.a(3269277124667834661L), this.f5720c.getResources().getString(R.string.Engine_ready));
                } else {
                    jSONObject12.put(d.a.a.a.a(3269277098898030885L), this.f5720c.getResources().getString(R.string.Engine_cold));
                }
                jSONObject12.put(d.a.a.a.a(3269277038768488741L), d.a.a.a.a(3269277000113783077L));
                jSONArray.put(jSONObject12);
                JSONObject jSONObject13 = new JSONObject();
                jSONObject13.put(d.a.a.a.a(3269277012998684965L), d.a.a.a.a(3269276965754044709L));
                jSONObject13.put(d.a.a.a.a(3269276931394306341L), this.f5720c.getResources().getString(R.string.Mileage));
                jSONObject13.put(d.a.a.a.a(3269276909919469861L), o1.K);
                jSONObject13.put(d.a.a.a.a(3269277949301555493L), com.e39.ak.e39ibus.app.j2.a.t0);
                jSONArray.put(jSONObject13);
                JSONObject jSONObject14 = new JSONObject();
                jSONObject14.put(d.a.a.a.a(3269277910646849829L), d.a.a.a.a(3269277880582078757L));
                jSONObject14.put(d.a.a.a.a(3269277854812274981L), this.f5720c.getResources().getString(R.string.fuellevel));
                jSONObject14.put(d.a.a.a.a(3269277816157569317L), o1.J);
                jSONObject14.put(d.a.a.a.a(3269277756028027173L), com.e39.ak.e39ibus.app.j2.a.y0);
                jSONArray.put(jSONObject14);
                JSONObject jSONObject15 = new JSONObject();
                jSONObject15.put(d.a.a.a.a(3269277734553190693L), d.a.a.a.a(3269277687308550437L));
                jSONObject15.put(d.a.a.a.a(3269277652948812069L), this.f5720c.getResources().getString(R.string.Voltage));
                jSONObject15.put(d.a.a.a.a(3269277631473975589L), o1.I);
                jSONObject15.put(d.a.a.a.a(3269277571344433445L), this.f5720c.getResources().getString(R.string.Voltage_unit));
                jSONArray.put(jSONObject15);
                new JSONObject();
                jSONObject.put(d.a.a.a.a(3269277532689727781L), jSONArray);
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
            intent.putExtra(d.a.a.a.a(3269277498329989413L), jSONObject.toString());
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
        if (intent.getAction().equals(d.a.a.a.a(3269277476855152933L))) {
            Log.i(d.a.a.a.a(3269276244199538981L), d.a.a.a.a(3269276145415291173L));
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
            int[] iArr = {R.id.next_alert_brakefluid, R.id.next_alert_brakepads_front, R.id.next_alert_brakepads_rear, R.id.next_alert_coolant, R.id.next_alert_engine_oil, R.id.next_alert_vehicle_check, R.id.next_alert_vehicle_inspection, R.id.next_alert_gearbox_service};
            Intent intent2 = new Intent(packageName + d.a.a.a.a(3269276080990781733L));
            JSONObject jSONObject = new JSONObject();
            JSONArray jSONArray3 = new JSONArray();
            try {
                View viewInflate = ((LayoutInflater) context.getSystemService(d.a.a.a.a(3269275990796468517L))).inflate(R.layout.fragment_serviceinfo, (ViewGroup) null);
                int i3 = 0;
                for (int i4 = 8; i3 < i4; i4 = 8) {
                    String resourceEntryName = context.getResources().getResourceEntryName(iArr[i3]);
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put(d.a.a.a.a(3269275922076991781L), resourceEntryName.replace(d.a.a.a.a(3269275896307188005L), d.a.a.a.a(3269275844767580453L)));
                    jSONObject2.put(d.a.a.a.a(3269276828315091237L), ((TextView) viewInflate.findViewById(context.getResources().getIdentifier(d.a.a.a.a(3269275840472613157L) + resourceEntryName.replace(d.a.a.a.a(3269275797522940197L), d.a.a.a.a(3269276845494960421L)), d.a.a.a.a(3269276858379862309L), packageName))).getText());
                    i2 = 0;
                    try {
                        jSONObject2.put(d.a.a.a.a(3269276776775483685L), defaultSharedPreferences.getBoolean(d.a.a.a.a(3269276733825810725L) + resourceEntryName, false));
                        jSONObject2.put(d.a.a.a.a(3269276673696268581L), defaultSharedPreferences.getString(resourceEntryName + d.a.a.a.a(3269276630746595621L), d.a.a.a.a(3269276617861693733L)));
                        jSONObject2.put(d.a.a.a.a(3269276592091889957L), com.e39.ak.e39ibus.app.j2.a.t0);
                        jSONObject2.put(d.a.a.a.a(3269276536257315109L), defaultSharedPreferences.getBoolean(d.a.a.a.a(3269276510487511333L) + resourceEntryName, false));
                        jSONObject2.put(d.a.a.a.a(3269276458947903781L), defaultSharedPreferences.getString(resourceEntryName + d.a.a.a.a(3269276398818361637L), d.a.a.a.a(3269276394523394341L)));
                        jSONArray3.put(jSONObject2);
                        i3++;
                    } catch (JSONException e2) {
                        e = e2;
                        e.printStackTrace();
                        intent2.putExtra(d.a.a.a.a(3269275226292289829L), jSONObject.toString());
                        Log.i(d.a.a.a.a(3269275170457714981L), d.a.a.a.a(3269275084558369061L));
                        context.sendBroadcast(intent2);
                        Intent intent3 = new Intent(packageName + d.a.a.a.a(3269275028723794213L));
                        strArrSplit = defaultSharedPreferences.getString(d.a.a.a.a(3269274951414382885L), d.a.a.a.a(3269274861220069669L)).split(d.a.a.a.a(3269274839745233189L));
                        JSONObject jSONObject3 = new JSONObject();
                        jSONArray = new JSONArray();
                        length = strArrSplit.length;
                        while (i2 < length) {
                            jSONArray.put(strArrSplit[i2]);
                            i2++;
                        }
                        jSONObject3.put(d.a.a.a.a(3269274848335167781L), jSONArray);
                        intent3.putExtra(d.a.a.a.a(3269274775320723749L), jSONObject3.toString());
                        Log.i(d.a.a.a.a(3269274693716345125L), jSONObject3.toString());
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
                        jSONObject4.put(d.a.a.a.a(3269275711623594277L), jSONArray2);
                        Intent intent4 = new Intent(packageName + d.a.a.a.a(3269275642904117541L));
                        intent4.putExtra(d.a.a.a.a(3269275569889673509L), jSONObject4.toString());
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
                        if (intent.getAction().equals(d.a.a.a.a(3269275496875229477L))) {
                            Log.i(d.a.a.a.a(3269275385206079781L), d.a.a.a.a(3269275286421831973L));
                            timer = this.f5717a;
                            if (timer != null) {
                                timer.cancel();
                                this.f5717a = null;
                            }
                        }
                    }
                }
                i2 = 0;
                jSONObject.put(d.a.a.a.a(3269276377343525157L), jSONArray3);
            } catch (JSONException e3) {
                e = e3;
                i2 = 0;
            }
            intent2.putExtra(d.a.a.a.a(3269275226292289829L), jSONObject.toString());
            Log.i(d.a.a.a.a(3269275170457714981L), d.a.a.a.a(3269275084558369061L));
            context.sendBroadcast(intent2);
            Intent intent5 = new Intent(packageName + d.a.a.a.a(3269275028723794213L));
            strArrSplit = defaultSharedPreferences.getString(d.a.a.a.a(3269274951414382885L), d.a.a.a.a(3269274861220069669L)).split(d.a.a.a.a(3269274839745233189L));
            JSONObject jSONObject5 = new JSONObject();
            jSONArray = new JSONArray();
            length = strArrSplit.length;
            while (i2 < length) {
                jSONArray.put(strArrSplit[i2]);
                i2++;
            }
            try {
                jSONObject5.put(d.a.a.a.a(3269274848335167781L), jSONArray);
            } catch (JSONException e4) {
                e4.printStackTrace();
            }
            intent5.putExtra(d.a.a.a.a(3269274775320723749L), jSONObject5.toString());
            Log.i(d.a.a.a.a(3269274693716345125L), jSONObject5.toString());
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
                jSONObject6.put(d.a.a.a.a(3269275711623594277L), jSONArray2);
            } catch (JSONException e5) {
                e5.printStackTrace();
            }
            Intent intent6 = new Intent(packageName + d.a.a.a.a(3269275642904117541L));
            intent6.putExtra(d.a.a.a.a(3269275569889673509L), jSONObject6.toString());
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
        if (intent.getAction().equals(d.a.a.a.a(3269275496875229477L))) {
            Log.i(d.a.a.a.a(3269275385206079781L), d.a.a.a.a(3269275286421831973L));
            timer = this.f5717a;
            if (timer != null) {
                timer.cancel();
                this.f5717a = null;
            }
        }
    }
}
