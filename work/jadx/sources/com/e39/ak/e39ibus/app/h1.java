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
    public static final String f5162a = d.a.a.a.a(3269216634348437797L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f5163b = d.a.a.a.a(3269216445369876773L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f5164c = d.a.a.a.a(3269217377377780005L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f5165d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f5166e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static String f5167f = d.a.a.a.a(3269217184104251685L);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static String f5168g = d.a.a.a.a(3269217179809284389L);

    public static void a(Activity activity, String str) {
        Intent intent = new Intent(d.a.a.a.a(3269216900636410149L));
        intent.putExtra(d.a.a.a.a(3269216724542751013L), d.a.a.a.a(3269216694477979941L) + str);
        activity.sendBroadcast(intent);
    }

    public IntentFilter b() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(d.a.a.a.a(3269207146765680933L));
        intentFilter.addAction(d.a.a.a.a(3269205858275492133L));
        return intentFilter;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (Objects.equals(intent.getAction(), d.a.a.a.a(3269205673591898405L))) {
            Log.i(d.a.a.a.a(3269205506088173861L), d.a.a.a.a(3269205467433468197L));
            Bundle extras = intent.getExtras();
            for (String str : extras.keySet()) {
                try {
                    Log.i(d.a.a.a.a(3269206399441371429L), str + d.a.a.a.a(3269206304952090917L) + Arrays.toString((String[]) extras.get(str)) + d.a.a.a.a(3269206300657123621L));
                } catch (Exception unused) {
                    Log.i(d.a.a.a.a(3269206274887319845L), str + d.a.a.a.a(3269206219052744997L) + extras.get(str) + d.a.a.a.a(3269206214757777701L));
                }
            }
            if (intent.hasExtra(d.a.a.a.a(3269206188987973925L)) && intent.hasExtra(d.a.a.a.a(3269206120268497189L))) {
                if (intent.getStringExtra(d.a.a.a.a(3269206098793660709L)).equals(f5168g) && intent.getStringExtra(d.a.a.a.a(3269206030074183973L)).equals(f5167f)) {
                    f5166e = false;
                    return;
                }
                return;
            }
            if (intent.hasExtra(d.a.a.a.a(3269206025779216677L))) {
                if (intent.getStringExtra(d.a.a.a.a(3269205991419478309L)).equals(d.a.a.a.a(3269204857548112165L))) {
                    intent.setAction(d.a.a.a.a(3269204814598439205L));
                    intent.putExtra(d.a.a.a.a(3269204771648766245L), true);
                    b.o.a.a.b(context).d(intent);
                } else if (intent.getStringExtra(d.a.a.a.a(3269204720109158693L)).equals(d.a.a.a.a(3269204685749420325L))) {
                    intent.setAction(d.a.a.a.a(3269204634209812773L));
                    intent.putExtra(d.a.a.a.a(3269204582670205221L), true);
                    b.o.a.a.b(context).d(intent);
                    com.e39.ak.e39ibus.app.r1.c.d0 = false;
                }
            } else if (intent.hasExtra(d.a.a.a.a(3269204505360793893L))) {
                intent.setAction(d.a.a.a.a(3269204475296022821L));
                b.o.a.a.b(context).d(intent);
            }
            Intent intent2 = new Intent(d.a.a.a.a(3269204423756415269L));
            intent2.putExtra(d.a.a.a.a(3269205329994514725L), d.a.a.a.a(3269205287044841765L));
            context.sendBroadcast(intent2);
            return;
        }
        if (Objects.equals(intent.getAction(), d.a.a.a.a(3269205231210266917L))) {
            try {
                if (intent.getExtras() != null) {
                    String stringExtra = intent.getStringExtra(d.a.a.a.a(3269205042231705893L));
                    if (Objects.equals(stringExtra, d.a.a.a.a(3269205012166934821L))) {
                        Log.i(d.a.a.a.a(3269204977807196453L), d.a.a.a.a(3269204909087719717L) + intent.getStringExtra(d.a.a.a.a(3269212541244604709L)));
                    }
                    if (Objects.equals(stringExtra, d.a.a.a.a(3269212506884866341L))) {
                        Log.i(d.a.a.a.a(3269212459640226085L), d.a.a.a.a(3269212390920749349L) + intent.getStringExtra(d.a.a.a.a(3269212347971076389L)));
                    }
                    if (Objects.equals(stringExtra, d.a.a.a.a(3269212283546566949L))) {
                        Log.i(d.a.a.a.a(3269212232006959397L), d.a.a.a.a(3269212163287482661L));
                    }
                    if (intent.hasExtra(d.a.a.a.a(3269212107452907813L))) {
                        f5165d = true;
                        String stringExtra2 = intent.getStringExtra(d.a.a.a.a(3269212068798202149L));
                        if (stringExtra2 == null || Objects.equals(stringExtra2, d.a.a.a.a(3269212012963627301L))) {
                            return;
                        }
                        try {
                            JSONArray jSONArray = new JSONObject(stringExtra2).getJSONArray(d.a.a.a.a(3269212008668660005L));
                            String[] strArr = new String[jSONArray.length()];
                            String[] strArr2 = new String[jSONArray.length()];
                            Intent intent3 = new Intent(d.a.a.a.a(3269213073820549413L));
                            for (int i2 = 0; i2 <= jSONArray.length() - 1; i2++) {
                                JSONObject jSONObject = jSONArray.getJSONObject(i2);
                                strArr[i2] = jSONObject.getString(d.a.a.a.a(3269212914906759461L));
                                strArr2[i2] = jSONObject.getString(d.a.a.a.a(3269212893431922981L));
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269212850482250021L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269212829007413541L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269212747403034917L))) {
                                    intent3.putExtra(d.a.a.a.a(3269212704453361957L), strArr2[i2]);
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
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269212631438917925L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269212605669114149L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211424553107749L))) {
                                    intent3.putExtra(d.a.a.a.a(3269211381603434789L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211321473892645L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211274229252389L))) {
                                    intent3.putExtra(d.a.a.a.a(3269211226984612133L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211136790298917L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211123905397029L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211063775854885L))) {
                                    intent3.putExtra(d.a.a.a.a(3269211038006051109L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210986466443557L).toUpperCase()) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210952106705189L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211974308921637L))) {
                                    intent3.putExtra(d.a.a.a.a(3269211948539117861L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211914179379493L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211858344804645L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211785330360613L))) {
                                    intent3.putExtra(d.a.a.a.a(3269211759560556837L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211699431014693L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211669366243621L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211660776309029L))) {
                                    intent3.putExtra(d.a.a.a.a(3269211626416570661L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211574876963109L).toUpperCase()) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269211510452453669L))) {
                                    intent3.putExtra(d.a.a.a.a(3269211471797748005L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210307861610789L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210277796839717L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210217667297573L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210166127690021L))) {
                                    intent3.putExtra(d.a.a.a.a(3269210084523311397L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210045868605733L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210007213900069L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209929904488741L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209869774946597L))) {
                                    intent3.putExtra(d.a.a.a.a(3269210904862064933L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210853322457381L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210793192915237L)) || strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210745948274981L))) {
                                    intent3.putExtra(d.a.a.a.a(3269210668638863653L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210617099256101L))) {
                                    intent3.putExtra(d.a.a.a.a(3269210574149583141L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210522609975589L))) {
                                    intent3.putExtra(d.a.a.a.a(3269210483955269925L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269210445300564261L))) {
                                    intent3.putExtra(d.a.a.a.a(3269210406645858597L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209229824819493L))) {
                                    intent3.putExtra(d.a.a.a.a(3269209186875146533L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209105270767909L))) {
                                    intent3.putExtra(d.a.a.a.a(3269209058026127653L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209023666389285L))) {
                                    intent3.putExtra(d.a.a.a.a(3269208937767043365L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269208881932468517L))) {
                                    intent3.putExtra(d.a.a.a.a(3269208796033122597L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269208757378416933L))) {
                                    intent3.putExtra(d.a.a.a.a(3269209758105796901L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209719451091237L))) {
                                    intent3.putExtra(d.a.a.a.a(3269209697976254757L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209642141679909L))) {
                                    intent3.putExtra(d.a.a.a.a(3269209607781941541L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209560537301285L))) {
                                    intent3.putExtra(d.a.a.a.a(3269209513292661029L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209435983249701L))) {
                                    intent3.putExtra(d.a.a.a.a(3269209388738609445L), strArr2[i2]);
                                }
                                if (strArr[i2].toUpperCase().contains(d.a.a.a.a(3269209311429198117L))) {
                                    intent3.putExtra(d.a.a.a.a(3269216943586083109L), strArr2[i2]);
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
