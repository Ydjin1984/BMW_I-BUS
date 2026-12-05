package com.e39.ak.e39ibus.app;

import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Build;
import android.os.Environment;
import android.os.Looper;
import android.os.StrictMode;
import android.webkit.MimeTypeMap;
import androidx.core.content.FileProvider;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.net.Authenticator;
import java.net.HttpURLConnection;
import java.net.PasswordAuthentication;
import java.net.URL;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.TrustManagerFactory;

/* JADX INFO: compiled from: ApkUpdateAsyncTask.java */
/* JADX INFO: loaded from: classes.dex */
public class t0 extends AsyncTask<String, String, String> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f5975a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ProgressDialog f5976b;

    /* JADX INFO: compiled from: ApkUpdateAsyncTask.java */
    class a implements DialogInterface.OnCancelListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            t0.this.cancel(true);
        }
    }

    /* JADX INFO: compiled from: ApkUpdateAsyncTask.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            t0.this.cancel(true);
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: ApkUpdateAsyncTask.java */
    class c extends Authenticator {
        c() {
        }

        @Override // java.net.Authenticator
        protected PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(d.a.a.a.a(3269193136582361381L), d.a.a.a.a(3269193097927655717L).toCharArray());
        }
    }

    /* JADX INFO: compiled from: ApkUpdateAsyncTask.java */
    class d implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Intent f5980b;

        d(Intent intent) {
            this.f5980b = intent;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (t0.this.f5975a.getPackageManager().canRequestPackageInstalls()) {
                t0.this.f5975a.startActivity(this.f5980b);
            }
        }
    }

    public t0(Context context) {
        this.f5975a = context;
        this.f5976b = new ProgressDialog(this.f5975a);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public String doInBackground(String... strArr) {
        String[] strArrSplit = strArr[0].split(d.a.a.a.a(3269193042093080869L));
        String str = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS) + d.a.a.a.a(3269193050683015461L) + strArrSplit[strArrSplit.length - 1];
        try {
            d.a.a.a.a(3269193024913211685L);
            d.a.a.a.a(3269193020618244389L);
            URL url = new URL(strArr[0]);
            TrustManagerFactory trustManagerFactoryG = com.e39.ak.e39ibus.app.p028.d.g();
            if (Build.VERSION.SDK_INT <= 25) {
                HttpsURLConnection.setDefaultSSLSocketFactory(new com.e39.ak.e39ibus.app.p028.g(trustManagerFactoryG));
            }
            HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
            if (o1.A) {
                Authenticator.setDefault(new c());
            }
            httpURLConnection.connect();
            int contentLength = httpURLConnection.getContentLength();
            BufferedInputStream bufferedInputStream = new BufferedInputStream(url.openStream());
            FileOutputStream fileOutputStream = new FileOutputStream(str);
            byte[] bArr = new byte[1024];
            long j = 0;
            this.f5976b.setMax(contentLength);
            while (true) {
                int i2 = bufferedInputStream.read(bArr);
                if (i2 == -1) {
                    fileOutputStream.flush();
                    fileOutputStream.close();
                    bufferedInputStream.close();
                    break;
                }
                if (isCancelled()) {
                    throw new Exception();
                }
                j += (long) i2;
                publishProgress(d.a.a.a.a(3269192981963538725L) + ((int) j));
                fileOutputStream.write(bArr, 0, i2);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
            this.f5976b.dismiss();
            Looper.prepare();
            new e1(this.f5975a).d(d.a.a.a.a(3269192960488702245L));
            Looper.loop();
        }
        return str;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(String str) {
        int progress = this.f5976b.getProgress();
        this.f5976b.dismiss();
        if (progress > 80) {
            if (MimeTypeMap.getFileExtensionFromUrl(new File(str).toString()).equals(d.a.a.a.a(3269192891769225509L))) {
                new com.e39.ak.e39ibus.app.t1.b(this.f5975a, false).execute(str);
                return;
            }
            if (Build.VERSION.SDK_INT >= 24) {
                try {
                    StrictMode.class.getMethod(d.a.a.a.a(3269192874589356325L), new Class[0]).invoke(null, new Object[0]);
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
            try {
                int i2 = Build.VERSION.SDK_INT;
                if (i2 < 24) {
                    Intent intent = new Intent(d.a.a.a.a(3269192028480799013L));
                    intent.setDataAndType(Uri.fromFile(new File(str)), d.a.a.a.a(3269191912516682021L));
                    this.f5975a.startActivity(intent);
                    return;
                }
                Uri uriF = FileProvider.f(this.f5975a, d.a.a.a.a(3269191663408578853L), new File(str));
                Intent intent2 = new Intent(d.a.a.a.a(3269191525969625381L));
                intent2.setData(uriF);
                intent2.setFlags(1);
                if (i2 < 26) {
                    this.f5975a.startActivity(intent2);
                    return;
                }
                if (this.f5975a.getPackageManager().canRequestPackageInstalls()) {
                    this.f5975a.startActivity(intent2);
                    return;
                }
                Intent intent3 = new Intent(d.a.a.a.a(3269191345580998949L));
                try {
                    intent3.setData(Uri.parse(d.a.a.a.a(3269191156602437925L) + this.f5975a.getPackageName()));
                    this.f5975a.startActivity(intent3);
                } catch (Error | Exception unused) {
                    this.f5975a.startActivity(new Intent(d.a.a.a.a(3269191117947732261L)));
                }
                AlertDialog.Builder builder = new AlertDialog.Builder(this.f5975a);
                builder.setMessage(this.f5975a.getString(R.string.InstallUnknownSources));
                builder.setTitle(this.f5975a.getString(R.string.update));
                builder.setPositiveButton(this.f5975a.getString(R.string.ok), new d(intent2));
                builder.show();
            } catch (Exception e3) {
                e3.printStackTrace();
                System.out.println(d.a.a.a.a(3269191740717990181L) + e3);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public void onProgressUpdate(String... strArr) {
        this.f5976b.setProgress(Integer.parseInt(strArr[0]));
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        this.f5976b.setMessage(MainActivity.v.getString(R.string.download) + d.a.a.a.a(3269193059272950053L));
        this.f5976b.setIndeterminate(false);
        this.f5976b.setMax(100);
        this.f5976b.setProgressStyle(1);
        this.f5976b.setCancelable(true);
        this.f5976b.setOnCancelListener(new a());
        this.f5976b.setButton(-2, this.f5975a.getString(android.R.string.cancel), new b());
        this.f5976b.show();
    }
}
