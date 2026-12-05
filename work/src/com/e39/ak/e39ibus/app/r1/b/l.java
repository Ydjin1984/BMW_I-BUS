package com.e39.ak.e39ibus.app.r1.b;

import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.AsyncTask;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.e1;

/* JADX INFO: compiled from: ReadFaultsAllECUs.java */
/* JADX INFO: loaded from: classes.dex */
public class l extends AsyncTask<String, String, String> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private ProgressDialog f5801a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f5802b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    e1 f5803c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    h f5804d;

    /* JADX INFO: compiled from: ReadFaultsAllECUs.java */
    class a implements DialogInterface.OnCancelListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            l.this.cancel(true);
        }
    }

    /* JADX INFO: compiled from: ReadFaultsAllECUs.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            l.this.cancel(true);
            dialogInterface.dismiss();
        }
    }

    public l(Context context, h hVar) {
        this.f5802b = context;
        this.f5801a = new ProgressDialog(this.f5802b);
        this.f5803c = new e1(this.f5802b);
        this.f5804d = hVar;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:140:0x035c  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:70:0x0121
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
    public java.lang.String doInBackground(java.lang.String... r35) {
        /*
            Method dump skipped, instruction units count: 938
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.e39.ak.e39ibus.app.r1.b.l.doInBackground(java.lang.String[]):java.lang.String");
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(String str) {
        this.f5801a.getProgress();
        this.f5801a.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onProgressUpdate(String... strArr) {
        this.f5801a.setProgress(Integer.parseInt(strArr[0]));
        if (strArr.length > 1) {
            this.f5801a.setMessage(this.f5802b.getString(R.string.ReadECU) + ": " + strArr[1] + "...");
        }
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        this.f5801a.setMessage(MainActivity.v.getString(R.string.ReadFaultMemory) + "...");
        this.f5801a.setIndeterminate(false);
        this.f5801a.setMax(100);
        this.f5801a.setProgressStyle(1);
        this.f5801a.setCancelable(true);
        this.f5801a.setOnCancelListener(new a());
        this.f5801a.setButton(-2, this.f5802b.getString(android.R.string.cancel), new b());
        this.f5801a.show();
    }
}
