package com.google.android.gms.oss.licenses;

import android.content.Intent;
import android.view.View;
import android.widget.AdapterView;

/* JADX INFO: loaded from: classes.dex */
final class f implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final /* synthetic */ OssLicensesMenuActivity f6454b;

    f(OssLicensesMenuActivity ossLicensesMenuActivity) {
        this.f6454b = ossLicensesMenuActivity;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
        c.b.a.a.a.a.a aVar = (c.b.a.a.a.a.a) adapterView.getItemAtPosition(i2);
        Intent intent = new Intent(this.f6454b, (Class<?>) OssLicensesActivity.class);
        intent.putExtra("license", aVar);
        this.f6454b.startActivity(intent);
    }
}
