package com.e39.ak.e39ibus.app.r1.b;

import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.AsyncTask;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.e1;

/* JADX INFO: compiled from: DeleteFaultsAllECUs.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends AsyncTask<String, String, String> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private ProgressDialog f5770a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f5771b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    e1 f5772c;

    /* JADX INFO: compiled from: DeleteFaultsAllECUs.java */
    class a implements DialogInterface.OnCancelListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            f.this.cancel(true);
        }
    }

    /* JADX INFO: compiled from: DeleteFaultsAllECUs.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            f.this.cancel(true);
            dialogInterface.dismiss();
        }
    }

    public f(Context context) {
        this.f5771b = context;
        this.f5770a = new ProgressDialog(this.f5771b);
        this.f5772c = new e1(this.f5771b);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:64:0x00f5
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public java.lang.String doInBackground(java.lang.String... r30) {
        /*
            Method dump skipped, instruction units count: 778
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.e39.ak.e39ibus.app.r1.b.f.doInBackground(java.lang.String[]):java.lang.String");
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(String str) {
        this.f5770a.getProgress();
        this.f5770a.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onProgressUpdate(String... strArr) {
        this.f5770a.setProgress(Integer.parseInt(strArr[0]));
        if (strArr.length > 1) {
            this.f5770a.setMessage(this.f5771b.getString(R.string.DeleteFaultMemory) + ": " + strArr[1] + "...");
        }
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        this.f5770a.setMessage(MainActivity.v.getString(R.string.DeleteFaultMemory) + "...");
        this.f5770a.setIndeterminate(false);
        this.f5770a.setMax(100);
        this.f5770a.setProgressStyle(1);
        this.f5770a.setCancelable(true);
        this.f5770a.setOnCancelListener(new a());
        this.f5770a.setButton(-2, this.f5771b.getString(android.R.string.cancel), new b());
        this.f5770a.show();
    }
}
