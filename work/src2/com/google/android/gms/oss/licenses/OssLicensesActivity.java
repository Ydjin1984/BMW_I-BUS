package com.google.android.gms.oss.licenses;

import android.os.Bundle;
import android.view.MenuItem;
import android.widget.ScrollView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class OssLicensesActivity extends androidx.appcompat.app.e {
    @Override // androidx.fragment.app.e, androidx.activity.ComponentActivity, androidx.core.app.g, android.app.Activity
    public final void onCreate(Bundle bundle) throws Throwable {
        super.onCreate(bundle);
        setContentView(b.f6447b);
        c.b.a.a.a.a.a aVar = (c.b.a.a.a.a.a) getIntent().getParcelableExtra("license");
        J().z(aVar.toString());
        J().t(true);
        J().s(true);
        J().w(null);
        TextView textView = (TextView) findViewById(a.f6444c);
        String strA = c.b.a.a.a.a.c.a(this, aVar);
        if (strA == null) {
            strA = getString(c.f6450a);
        }
        textView.setText(strA);
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return super.onOptionsItemSelected(menuItem);
        }
        finish();
        return true;
    }

    @Override // android.app.Activity
    public final void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
        ScrollView scrollView = (ScrollView) findViewById(a.f6443b);
        scrollView.post(new d(this, bundle.getInt("scroll_pos"), scrollView));
    }

    @Override // androidx.activity.ComponentActivity, androidx.core.app.g, android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        ScrollView scrollView = (ScrollView) findViewById(a.f6443b);
        TextView textView = (TextView) findViewById(a.f6444c);
        bundle.putInt("scroll_pos", textView.getLayout().getLineStart(textView.getLayout().getLineForVertical(scrollView.getScrollY())));
    }
}
