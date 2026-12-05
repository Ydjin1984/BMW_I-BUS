package com.e39.ak.e39ibus.app.s1;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.AsyncTask;
import java.util.ArrayList;

/* JADX INFO: compiled from: LoadInstalledApps.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends AsyncTask<Void, Void, ArrayList<c>> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    PackageManager f5962a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    ArrayList<c> f5963b;

    public d(Activity activity) {
        this.f5962a = activity.getPackageManager();
    }

    private void b() {
        this.f5963b = new ArrayList<>();
        Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
        intent.addCategory("android.intent.category.LAUNCHER");
        for (ResolveInfo resolveInfo : this.f5962a.queryIntentActivities(intent, 0)) {
            c cVar = new c();
            cVar.f5959a = resolveInfo.activityInfo.packageName;
            cVar.f5960b = (String) resolveInfo.loadLabel(this.f5962a);
            cVar.f5961c = resolveInfo.loadIcon(this.f5962a);
            this.f5963b.add(cVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public ArrayList<c> doInBackground(Void... voidArr) {
        b();
        return this.f5963b;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(ArrayList<c> arrayList) {
        super.onPostExecute(arrayList);
    }
}
