package com.e39.ak.e39ibus.app.m1;

import android.app.Activity;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.AsyncTask;
import android.os.Build;
import android.os.Environment;
import android.os.Looper;
import android.preference.PreferenceManager;
import android.util.Log;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.p028.f;
import com.e39.ak.e39ibus.app.p028.g;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.Authenticator;
import java.net.HttpURLConnection;
import java.net.PasswordAuthentication;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.Map;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: compiled from: LogUploadAsyncTask.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends AsyncTask<String, String, String> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f5455a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Activity f5456b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ProgressDialog f5457c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String[] f5458d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f5459e;

    /* JADX INFO: compiled from: LogUploadAsyncTask.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.m1.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: LogUploadAsyncTask.java */
    class C0138b extends Authenticator {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f5461a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5462b;

        C0138b(String str, String str2) {
            this.f5461a = str;
            this.f5462b = str2;
        }

        @Override // java.net.Authenticator
        protected PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(this.f5461a, this.f5462b.toCharArray());
        }
    }

    public b(Activity activity, String[] strArr, boolean z) {
        this.f5455a = activity;
        this.f5456b = activity;
        this.f5459e = z;
        this.f5458d = strArr;
        this.f5457c = new ProgressDialog(this.f5455a);
    }

    public String a() throws IOException {
        File externalFilesDir = this.f5455a.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = new File(Environment.getExternalStorageDirectory().toString() + d.a.a.a.a(3269225366016950565L) + this.f5455a.getPackageName() + d.a.a.a.a(3269225301592441125L));
        }
        if (!externalFilesDir.exists()) {
            try {
                if (externalFilesDir.mkdir()) {
                    Log.d(d.a.a.a.a(3269225267232702757L), d.a.a.a.a(3269225215693095205L) + externalFilesDir.toString());
                } else {
                    Log.d(d.a.a.a.a(3269226246485246245L), d.a.a.a.a(3269226194945638693L) + externalFilesDir.toString());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        File file = new File(externalFilesDir + d.a.a.a.a(3269226104751325477L));
        File file2 = new File(file, d.a.a.a.a(3269226061801652517L));
        if (!file.exists()) {
            Log.i(d.a.a.a.a(3269226023146946853L), d.a.a.a.a(3269225971607339301L));
            file.mkdir();
        }
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        StringBuilder sb = new StringBuilder();
        sb.append(d.a.a.a.a(3269225902887862565L));
        for (Map.Entry<String, ?> entry : PreferenceManager.getDefaultSharedPreferences(this.f5455a).getAll().entrySet()) {
            sb.append(entry.getKey() + d.a.a.a.a(3269225842758320421L) + entry.getValue().toString());
            sb.append(d.a.a.a.a(3269225847053287717L));
        }
        fileOutputStream.write(sb.toString().getBytes());
        return file2.getPath();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public String doInBackground(String... strArr) {
        int iF;
        try {
            iF = f(this.f5458d, false, strArr);
        } catch (Exception e2) {
            Looper.prepare();
            new e1(this.f5455a).d(d.a.a.a.a(3269218919271039269L));
            Looper.loop();
            e2.printStackTrace();
            iF = 400;
        }
        return String.valueOf(iF);
    }

    public TrustManagerFactory c() throws NoSuchAlgorithmException, IOException, CertificateException, KeyStoreException {
        Certificate certificateGenerateCertificate = CertificateFactory.getInstance(d.a.a.a.a(3269235085527941413L)).generateCertificate(new ByteArrayInputStream(d.a.a.a.a(3269225821283483941L).getBytes(StandardCharsets.UTF_8)));
        KeyStore keyStore = KeyStore.getInstance(KeyStore.getDefaultType());
        keyStore.load(null, null);
        keyStore.setCertificateEntry(d.a.a.a.a(3269235076938006821L), certificateGenerateCertificate);
        TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trustManagerFactory.init((KeyStore) null);
        int i2 = 0;
        for (X509Certificate x509Certificate : ((X509TrustManager) trustManagerFactory.getTrustManagers()[0]).getAcceptedIssuers()) {
            keyStore.setCertificateEntry(Integer.toString(i2), x509Certificate);
            i2++;
        }
        TrustManagerFactory trustManagerFactory2 = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trustManagerFactory2.init(keyStore);
        return trustManagerFactory2;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(String str) {
        super.onPostExecute(str);
        this.f5457c.getProgress();
        this.f5457c.dismiss();
        if (Integer.parseInt(str) != f.f5649a && Integer.parseInt(str) != f.f5650b) {
            new e1(this.f5455a).c(this.f5455a.getString(R.string.ConnectionProblem));
            return;
        }
        new e1(this.f5455a).c(this.f5455a.getString(R.string.AppLog_success));
        if (this.f5459e) {
            return;
        }
        this.f5456b.finish();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public void onProgressUpdate(String... strArr) {
        this.f5457c.setProgress(Integer.parseInt(strArr[0]));
    }

    public int f(String[] strArr, boolean z, String[] strArr2) throws IOException {
        HttpURLConnection httpURLConnection;
        HttpURLConnection httpURLConnection2;
        String[] strArr3;
        DataOutputStream dataOutputStream;
        BufferedReader bufferedReader;
        StringBuilder sb;
        String strA = d.a.a.a.a(3269218876321366309L);
        String strA2 = d.a.a.a.a(3269218683047837989L);
        Authenticator.setDefault(new C0138b(d.a.a.a.a(3269218661573001509L), d.a.a.a.a(3269218627213263141L)));
        try {
            URL url = new URL(strA);
            String strA3 = d.a.a.a.a(3269219653710446885L);
            d.a.a.a.a(3269219640825544997L);
            String strA4 = d.a.a.a.a(3269219645120512293L);
            String strA5 = d.a.a.a.a(3269219632235610405L);
            if (this.f5459e) {
                strArr3 = strArr2;
            } else {
                try {
                    int length = strArr2.length + 1;
                    strArr3 = new String[length];
                    for (int i2 = 0; i2 < strArr2.length; i2++) {
                        strArr3[i2] = strArr2[i2];
                    }
                    strArr3[length - 1] = a();
                } catch (Exception e2) {
                    e = e2;
                    httpURLConnection = null;
                    e.printStackTrace();
                    httpURLConnection2 = httpURLConnection;
                    int responseCode = httpURLConnection2.getResponseCode();
                    Log.i(d.a.a.a.a(3269225473391132965L), d.a.a.a.a(3269225421851525413L) + responseCode + d.a.a.a.a(3269225357427015973L) + strA2);
                    return responseCode;
                }
            }
            File[] fileArr = new File[strArr3.length];
            FileInputStream[] fileInputStreamArr = new FileInputStream[strArr3.length];
            httpURLConnection2 = (HttpURLConnection) url.openConnection();
            try {
                StringBuilder sb2 = new StringBuilder();
                long length2 = 0;
                for (int i3 = 0; i3 < strArr3.length; i3++) {
                    try {
                        try {
                            fileArr[i3] = new File(strArr3[i3]);
                            length2 += fileArr[i3].length();
                            Log.i(d.a.a.a.a(3269219589285937445L), fileArr[i3].length() + d.a.a.a.a(3269219559221166373L) + length2);
                            fileInputStreamArr[i3] = new FileInputStream(fileArr[i3]);
                            sb2.append(strA4);
                            sb2.append(strA5);
                            sb2.append(strA3);
                            sb2.append(d.a.a.a.a(3269219533451362597L) + strArr3[i3] + d.a.a.a.a(3269219262868422949L) + strA3);
                            StringBuilder sb3 = new StringBuilder();
                            sb3.append(d.a.a.a.a(3269219258573455653L));
                            sb3.append(strA3);
                            sb2.append(sb3.toString());
                            sb2.append(strA3);
                            sb2.append(strA3);
                        } catch (Exception e3) {
                            e = e3;
                            httpURLConnection = httpURLConnection2;
                            e.printStackTrace();
                            httpURLConnection2 = httpURLConnection;
                            int responseCode2 = httpURLConnection2.getResponseCode();
                            Log.i(d.a.a.a.a(3269225473391132965L), d.a.a.a.a(3269225421851525413L) + responseCode2 + d.a.a.a.a(3269225357427015973L) + strA2);
                            return responseCode2;
                        }
                    } catch (Exception e4) {
                        e = e4;
                    }
                }
                try {
                    StringBuilder sb4 = new StringBuilder();
                    sb4.append(strA4 + strA5 + strA3);
                    sb4.append(d.a.a.a.a(3269219168379142437L));
                    sb4.append(strA3);
                    sb4.append(strA3);
                    Log.i(d.a.a.a.a(3269217871299019045L), strArr[0] + d.a.a.a.a(3269217841234247973L) + strArr[1]);
                    sb4.append(strArr[0]);
                    sb4.append(strA3);
                    sb4.append(strA4 + strA5 + strA3);
                    sb4.append(d.a.a.a.a(3269217815464444197L));
                    sb4.append(strA3);
                    sb4.append(strA3);
                    sb4.append(strArr[1]);
                    sb4.append(strA3);
                    sb4.append(strA4 + strA5 + strA4);
                    TrustManagerFactory trustManagerFactoryC = c();
                    if (Build.VERSION.SDK_INT <= 25) {
                        SSLContext sSLContext = SSLContext.getInstance(d.a.a.a.a(3269217639370785061L));
                        sSLContext.init(null, trustManagerFactoryC.getTrustManagers(), null);
                        HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext.getSocketFactory());
                    }
                    String strA6 = d.a.a.a.a(3269217622190915877L);
                    StringBuilder sb5 = new StringBuilder();
                    long j = length2;
                    try {
                        sb5.append(((long) sb2.toString().getBytes(StandardCharsets.UTF_8).length) + length2 + ((long) sb4.toString().getBytes(StandardCharsets.UTF_8).length));
                        sb5.append(d.a.a.a.a(3269217562061373733L));
                        Log.i(strA6, sb5.toString());
                        httpURLConnection2 = httpURLConnection2;
                        try {
                            try {
                                httpURLConnection2.setRequestProperty(d.a.a.a.a(3269217557766406437L), d.a.a.a.a(3269217510521766181L));
                                httpURLConnection2.setRequestProperty(d.a.a.a.a(3269218554198819109L), d.a.a.a.a(3269218524134048037L));
                                httpURLConnection2.setRequestProperty(d.a.a.a.a(3269218506954178853L), d.a.a.a.a(3269218476889407781L));
                                httpURLConnection2.setRequestProperty(d.a.a.a.a(3269218429644767525L), d.a.a.a.a(3269218373810192677L) + strA5);
                                httpURLConnection2.setRequestMethod(d.a.a.a.a(3269218227781304613L));
                                httpURLConnection2.setDoOutput(true);
                                httpURLConnection2.setDoInput(true);
                                try {
                                    dataOutputStream = new DataOutputStream(httpURLConnection2.getOutputStream());
                                    while (true) {
                                        String line = bufferedReader.readLine();
                                        if (line == null) {
                                            break;
                                        }
                                        sb.append(line + d.a.a.a.a(3269225464801198373L));
                                    }
                                } catch (SSLHandshakeException unused) {
                                    if (!z) {
                                        HttpsURLConnection.setDefaultSSLSocketFactory(new g(trustManagerFactoryC));
                                        return f(strArr, true, strArr3);
                                    }
                                    dataOutputStream = null;
                                }
                                int i4 = 0;
                                int i5 = 0;
                                while (i4 < strArr3.length) {
                                    dataOutputStream.writeBytes(strA4 + strA5 + strA3);
                                    dataOutputStream.writeBytes(d.a.a.a.a(3269218223486337317L) + strArr3[i4] + d.a.a.a.a(3269225632304922917L) + strA3);
                                    StringBuilder sb6 = new StringBuilder();
                                    sb6.append(d.a.a.a.a(3269225645189824805L));
                                    sb6.append(strA3);
                                    dataOutputStream.writeBytes(sb6.toString());
                                    dataOutputStream.writeBytes(strA3);
                                    fileInputStreamArr[i4].available();
                                    long j2 = j;
                                    int i6 = ((int) j2) / 200;
                                    byte[] bArr = new byte[i6];
                                    String str = strA4;
                                    int i7 = 0;
                                    int i8 = fileInputStreamArr[i4].read(bArr, 0, i6);
                                    while (i8 > 0) {
                                        dataOutputStream.write(bArr, i7, i6);
                                        int i9 = i5 + i6;
                                        publishProgress(d.a.a.a.a(3269225537815642405L) + (((long) (i9 * 100)) / j2));
                                        fileInputStreamArr[i4].available();
                                        i8 = fileInputStreamArr[i4].read(bArr, 0, i6);
                                        i5 = i9;
                                        strA5 = strA5;
                                        i7 = 0;
                                    }
                                    int i10 = i5;
                                    Log.i(d.a.a.a.a(3269225516340805925L), d.a.a.a.a(3269225490571002149L) + i10);
                                    dataOutputStream.writeBytes(strA3);
                                    i4++;
                                    i5 = i10;
                                    j = j2;
                                    strA4 = str;
                                    strA5 = strA5;
                                }
                                dataOutputStream.writeBytes(sb4.toString());
                                dataOutputStream.flush();
                                dataOutputStream.close();
                                d.a.a.a.a(3269225486276034853L);
                                InputStreamReader inputStreamReader = new InputStreamReader(httpURLConnection2.getInputStream());
                                bufferedReader = new BufferedReader(inputStreamReader);
                                sb = new StringBuilder();
                                strA2 = sb.toString();
                                try {
                                    inputStreamReader.close();
                                    bufferedReader.close();
                                } catch (Exception e5) {
                                    e = e5;
                                    httpURLConnection = httpURLConnection2;
                                    e.printStackTrace();
                                    httpURLConnection2 = httpURLConnection;
                                }
                            } catch (Exception e6) {
                                e = e6;
                                httpURLConnection = httpURLConnection2;
                                strA2 = strA2;
                                e.printStackTrace();
                                httpURLConnection2 = httpURLConnection;
                            }
                        } catch (Exception e7) {
                            e = e7;
                            httpURLConnection = httpURLConnection2;
                            strA2 = strA2;
                            e.printStackTrace();
                            httpURLConnection2 = httpURLConnection;
                        }
                    } catch (Exception e8) {
                        e = e8;
                        httpURLConnection2 = httpURLConnection2;
                    }
                } catch (Exception e9) {
                    e = e9;
                    httpURLConnection2 = httpURLConnection2;
                    httpURLConnection = httpURLConnection2;
                    e.printStackTrace();
                    httpURLConnection2 = httpURLConnection;
                    int responseCode3 = httpURLConnection2.getResponseCode();
                    Log.i(d.a.a.a.a(3269225473391132965L), d.a.a.a.a(3269225421851525413L) + responseCode3 + d.a.a.a.a(3269225357427015973L) + strA2);
                    return responseCode3;
                }
            } catch (Exception e10) {
                e = e10;
            }
        } catch (Exception e11) {
            e = e11;
        }
        int responseCode4 = httpURLConnection2.getResponseCode();
        Log.i(d.a.a.a.a(3269225473391132965L), d.a.a.a.a(3269225421851525413L) + responseCode4 + d.a.a.a.a(3269225357427015973L) + strA2);
        return responseCode4;
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        this.f5457c.setMessage(this.f5455a.getString(R.string.LogIsSent) + d.a.a.a.a(3269218936450908453L));
        this.f5457c.setIndeterminate(true);
        this.f5457c.setMax(100);
        this.f5457c.setProgressStyle(1);
        this.f5457c.setCancelable(true);
        this.f5457c.setButton(-2, this.f5455a.getString(android.R.string.cancel), new a());
        this.f5457c.show();
    }
}
