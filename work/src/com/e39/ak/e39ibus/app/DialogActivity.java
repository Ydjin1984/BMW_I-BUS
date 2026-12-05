package com.e39.ak.e39ibus.app;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.SystemClock;
import android.preference.PreferenceManager;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import java.util.ArrayList;
import org.acra.dialog.CrashReportDialog;

/* JADX INFO: loaded from: classes.dex */
public class DialogActivity extends CrashReportDialog {
    ArrayList<EditText> k = new ArrayList<>();

    class a implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ EditText f4350b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f4351c;

        a(EditText editText, SharedPreferences sharedPreferences) {
            this.f4350b = editText;
            this.f4351c = sharedPreferences;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.f4350b.getText().toString().isEmpty()) {
                this.f4350b.requestFocus();
                this.f4350b.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 0, 0.0f, 0.0f, 0));
                this.f4350b.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 1, 0.0f, 0.0f, 0));
                new e1(DialogActivity.this).c(DialogActivity.this.getString(R.string.LogNoEmail));
                return;
            }
            if (com.e39.ak.e39ibus.app.m1.c.b(this.f4350b.getText().toString())) {
                this.f4351c.edit().putString("LogEmail", this.f4350b.getText().toString()).apply();
                DialogActivity dialogActivity = DialogActivity.this;
                dialogActivity.onClick(dialogActivity.g(), -1);
            } else {
                this.f4350b.requestFocus();
                this.f4350b.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 0, 0.0f, 0.0f, 0));
                this.f4350b.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 1, 0.0f, 0.0f, 0));
                new e1(DialogActivity.this).c(DialogActivity.this.getString(R.string.LogNoValidEmail));
            }
        }
    }

    private void o(ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if (childAt instanceof ViewGroup) {
                o((ViewGroup) childAt);
            } else if (childAt instanceof EditText) {
                this.k.add((EditText) childAt);
            }
        }
    }

    @Override // org.acra.dialog.CrashReportDialog, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        try {
            o((ViewGroup) this.j.getWindow().getDecorView());
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(this);
            this.k.get(0).setHint(getString(R.string.LogDescriptionHint));
            EditText editText = this.k.get(1);
            editText.setText(defaultSharedPreferences.getString("LogEmail", ""));
            editText.setHint(getString(R.string.LogEmailHint));
            g().getButton(-1).setOnClickListener(new a(editText, defaultSharedPreferences));
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }
}
