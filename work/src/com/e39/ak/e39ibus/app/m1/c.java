package com.e39.ak.e39ibus.app.m1;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.util.Patterns;
import android.view.MotionEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.p028.d;

/* JADX INFO: compiled from: SendLogFile.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: compiled from: SendLogFile.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
        }
    }

    /* JADX INFO: compiled from: SendLogFile.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.m1.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: SendLogFile.java */
    class ViewOnClickListenerC0139c implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ EditText f5466b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ EditText f5467c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ EditText f5468d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ Activity f5469e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f5470f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        final /* synthetic */ AlertDialog f5471g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final /* synthetic */ LinearLayout f5472h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        final /* synthetic */ ProgressBar f5473i;
        final /* synthetic */ boolean j;
        final /* synthetic */ String[] k;

        ViewOnClickListenerC0139c(EditText editText, EditText editText2, EditText editText3, Activity activity, SharedPreferences sharedPreferences, AlertDialog alertDialog, LinearLayout linearLayout, ProgressBar progressBar, boolean z, String[] strArr) {
            this.f5466b = editText;
            this.f5467c = editText2;
            this.f5468d = editText3;
            this.f5469e = activity;
            this.f5470f = sharedPreferences;
            this.f5471g = alertDialog;
            this.f5472h = linearLayout;
            this.f5473i = progressBar;
            this.j = z;
            this.k = strArr;
        }

        /* JADX WARN: Code duplicated, block: B:24:0x01b9  */
        /* JADX WARN: Code duplicated, block: B:26:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Instruction removed from duplicated block: B:24:0x01b9, please report this as an issue */
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String str;
            boolean z;
            String string = this.f5466b.getText().toString();
            String string2 = this.f5467c.getText().toString();
            if (o1.H0.isEmpty()) {
                str = "VIN: " + o1.Q;
            } else {
                str = "VIN: " + o1.A0();
            }
            String str2 = str + "\n\nNachricht:\n" + this.f5468d.getText().toString();
            if (string.isEmpty()) {
                this.f5466b.requestFocus();
                this.f5466b.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 0, 0.0f, 0.0f, 0));
                this.f5466b.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 1, 0.0f, 0.0f, 0));
                new e1(this.f5469e).c(this.f5469e.getString(R.string.LogNoName));
            } else if (string2.isEmpty()) {
                this.f5467c.requestFocus();
                this.f5467c.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 0, 0.0f, 0.0f, 0));
                this.f5467c.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 1, 0.0f, 0.0f, 0));
                new e1(this.f5469e).c(this.f5469e.getString(R.string.LogNoEmail));
            } else if (!c.b(string2)) {
                this.f5467c.requestFocus();
                this.f5467c.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 0, 0.0f, 0.0f, 0));
                this.f5467c.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 1, 0.0f, 0.0f, 0));
                new e1(this.f5469e).c(this.f5469e.getString(R.string.LogNoValidEmail));
            } else {
                if (!this.f5468d.getText().toString().isEmpty()) {
                    if (new d(null, null, 0, null, null, null, null, false).h(this.f5469e)) {
                        z = true;
                    } else {
                        new e1(this.f5469e).c(this.f5469e.getString(R.string.No_internet_connection));
                    }
                    if (z) {
                        this.f5470f.edit().putString("LogEmail", string2).apply();
                        this.f5470f.edit().putString("LogSender", string).apply();
                        this.f5471g.getButton(-1).setVisibility(4);
                        this.f5472h.removeAllViews();
                        this.f5472h.addView(this.f5473i);
                        new com.e39.ak.e39ibus.app.m1.b(this.f5469e, new String[]{string + "<" + string2 + ">", str2}, this.j).execute(this.k);
                        this.f5471g.dismiss();
                    }
                }
                this.f5468d.requestFocus();
                this.f5468d.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 0, 0.0f, 0.0f, 0));
                this.f5468d.dispatchTouchEvent(MotionEvent.obtain(SystemClock.uptimeMillis(), SystemClock.uptimeMillis(), 1, 0.0f, 0.0f, 0));
                new e1(this.f5469e).c(this.f5469e.getString(R.string.LogNoDescription));
            }
            z = false;
            if (z) {
                this.f5470f.edit().putString("LogEmail", string2).apply();
                this.f5470f.edit().putString("LogSender", string).apply();
                this.f5471g.getButton(-1).setVisibility(4);
                this.f5472h.removeAllViews();
                this.f5472h.addView(this.f5473i);
                new com.e39.ak.e39ibus.app.m1.b(this.f5469e, new String[]{string + "<" + string2 + ">", str2}, this.j).execute(this.k);
                this.f5471g.dismiss();
            }
        }
    }

    public static boolean b(CharSequence charSequence) {
        return !TextUtils.isEmpty(charSequence) && Patterns.EMAIL_ADDRESS.matcher(charSequence).matches();
    }

    public void a(Activity activity, String[] strArr, boolean z) {
        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        ScrollView scrollView = new ScrollView(activity);
        LinearLayout linearLayout = new LinearLayout(activity);
        builder.setTitle(activity.getResources().getString(R.string.SendLog));
        linearLayout.setOrientation(1);
        TextView textView = new TextView(activity);
        TextView textView2 = new TextView(activity);
        EditText editText = new EditText(activity);
        TextView textView3 = new TextView(activity);
        EditText editText2 = new EditText(activity);
        TextView textView4 = new TextView(activity);
        EditText editText3 = new EditText(activity);
        ProgressBar progressBar = new ProgressBar(activity);
        progressBar.setIndeterminate(true);
        linearLayout.addView(textView);
        linearLayout.addView(textView2);
        linearLayout.addView(editText);
        linearLayout.addView(textView3);
        linearLayout.addView(editText2);
        linearLayout.addView(textView4);
        linearLayout.addView(editText3);
        linearLayout.setPadding(10, 10, 10, 10);
        StringBuilder sb = new StringBuilder();
        sb.append("Files: ");
        int length = strArr.length;
        int i2 = 0;
        while (i2 < length) {
            int i3 = length;
            String str = strArr[i2];
            String[] strArrSplit = str.split("/");
            AlertDialog.Builder builder2 = builder;
            sb.append(strArrSplit[strArrSplit.length - 1]);
            if (!str.equals(strArr[strArr.length - 1])) {
                sb.append(", ");
            }
            i2++;
            length = i3;
            builder = builder2;
        }
        AlertDialog.Builder builder3 = builder;
        textView.setText(sb.toString());
        textView2.setText(activity.getString(R.string.LogName));
        editText.setHint(activity.getString(R.string.LogNameHint));
        textView3.setText(activity.getString(R.string.LogEmail));
        editText2.setHint(activity.getString(R.string.LogEmailHint));
        editText2.setInputType(32);
        textView4.setText(activity.getString(R.string.LogDescription));
        editText.setInputType(48);
        editText3.setHint(activity.getString(R.string.LogDescriptionHint));
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(activity);
        editText2.setText(defaultSharedPreferences.getString("LogEmail", ""));
        editText.setText(defaultSharedPreferences.getString("LogSender", ""));
        scrollView.addView(linearLayout);
        builder3.setView(scrollView);
        builder3.setPositiveButton(activity.getResources().getString(R.string.SendLog), new a());
        builder3.setNegativeButton(activity.getResources().getString(android.R.string.cancel), new b());
        AlertDialog alertDialogCreate = builder3.create();
        alertDialogCreate.show();
        alertDialogCreate.getButton(-1).setOnClickListener(new ViewOnClickListenerC0139c(editText, editText2, editText3, activity, defaultSharedPreferences, alertDialogCreate, linearLayout, progressBar, z, strArr));
    }
}
