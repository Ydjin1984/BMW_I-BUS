package com.e39.ak.e39ibus.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.preference.PreferenceManager;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class StartMainActivityAtBootReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        try {
            if ("android.intent.action.BOOT_COMPLETED".equals(intent.getAction()) || "android.intent.action.LOCKED_BOOT_COMPLETED".equals(intent.getAction()) || "com.ts.main.uiaccon".equals(intent.getAction())) {
                Log.i("BootReceiver", intent.getAction() + " received");
                if (PreferenceManager.getDefaultSharedPreferences(context).getBoolean(context.getString(R.string.Key_StartAtBoot), false)) {
                    Log.i("BootReceiver", "start app");
                    Intent intent2 = new Intent(context, (Class<?>) MainActivity.class);
                    intent2.setFlags(268435456);
                    context.startActivity(intent2);
                }
            }
        } catch (Error | Exception e2) {
            e2.printStackTrace();
        }
    }
}
