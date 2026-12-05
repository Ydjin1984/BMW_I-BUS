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
            externalFilesDir = new File(Environment.getExternalStorageDirectory().toString() + "/Android/data/" + this.f5455a.getPackageName() + "/files/");
        }
        if (!externalFilesDir.exists()) {
            try {
                if (externalFilesDir.mkdir()) {
                    Log.d("Application", "folder created:" + externalFilesDir.toString());
                } else {
                    Log.d("Application", "create folder fails:" + externalFilesDir.toString());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        File file = new File(externalFilesDir + "/logs");
        File file2 = new File(file, "settings.txt");
        if (!file.exists()) {
            Log.i("Application", "make log folder");
            file.mkdir();
        }
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        StringBuilder sb = new StringBuilder();
        sb.append("SETTINGS\n");
        for (Map.Entry<String, ?> entry : PreferenceManager.getDefaultSharedPreferences(this.f5455a).getAll().entrySet()) {
            sb.append(entry.getKey() + ": " + entry.getValue().toString());
            sb.append("\n");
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
            new e1(this.f5455a).d("Upload failed");
            Looper.loop();
            e2.printStackTrace();
            iF = 400;
        }
        return String.valueOf(iF);
    }

    public TrustManagerFactory c() throws NoSuchAlgorithmException, IOException, CertificateException, KeyStoreException {
        Certificate certificateGenerateCertificate = CertificateFactory.getInstance("X.509").generateCertificate(new ByteArrayInputStream("-----BEGIN CERTIFICATE-----\nMIIFazCCA1OgAwIBAgIRAIIQz7DSQONZRGPgu2OCiwAwDQYJKoZIhvcNAQELBQAw\nTzELMAkGA1UEBhMCVVMxKTAnBgNVBAoTIEludGVybmV0IFNlY3VyaXR5IFJlc2Vh\ncmNoIEdyb3VwMRUwEwYDVQQDEwxJU1JHIFJvb3QgWDEwHhcNMTUwNjA0MTEwNDM4\nWhcNMzUwNjA0MTEwNDM4WjBPMQswCQYDVQQGEwJVUzEpMCcGA1UEChMgSW50ZXJu\nZXQgU2VjdXJpdHkgUmVzZWFyY2ggR3JvdXAxFTATBgNVBAMTDElTUkcgUm9vdCBY\nMTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAK3oJHP0FDfzm54rVygc\nh77ct984kIxuPOZXoHj3dcKi/vVqbvYATyjb3miGbESTtrFj/RQSa78f0uoxmyF+\n0TM8ukj13Xnfs7j/EvEhmkvBioZxaUpmZmyPfjxwv60pIgbz5MDmgK7iS4+3mX6U\nA5/TR5d8mUgjU+g4rk8Kb4Mu0UlXjIB0ttov0DiNewNwIRt18jA8+o+u3dpjq+sW\nT8KOEUt+zwvo/7V3LvSye0rgTBIlDHCNAymg4VMk7BPZ7hm/ELNKjD+Jo2FR3qyH\nB5T0Y3HsLuJvW5iB4YlcNHlsdu87kGJ55tukmi8mxdAQ4Q7e2RCOFvu396j3x+UC\nB5iPNgiV5+I3lg02dZ77DnKxHZu8A/lJBdiB3QW0KtZB6awBdpUKD9jf1b0SHzUv\nKBds0pjBqAlkd25HN7rOrFleaJ1/ctaJxQZBKT5ZPt0m9STJEadao0xAH0ahmbWn\nOlFuhjuefXKnEgV4We0+UXgVCwOPjdAvBbI+e0ocS3MFEvzG6uBQE3xDk3SzynTn\njh8BCNAw1FtxNrQHusEwMFxIt4I7mKZ9YIqioymCzLq9gwQbooMDQaHWBfEbwrbw\nqHyGO0aoSCqI3Haadr8faqU9GY/rOPNk3sgrDQoo//fb4hVC1CLQJ13hef4Y53CI\nrU7m2Ys6xt0nUW7/vGT1M0NPAgMBAAGjQjBAMA4GA1UdDwEB/wQEAwIBBjAPBgNV\nHRMBAf8EBTADAQH/MB0GA1UdDgQWBBR5tFnme7bl5AFzgAiIyBpY9umbbjANBgkq\nhkiG9w0BAQsFAAOCAgEAVR9YqbyyqFDQDLHYGmkgJykIrGF1XIpu+ILlaS/V9lZL\nubhzEFnTIZd+50xx+7LSYK05qAvqFyFWhfFQDlnrzuBZ6brJFe+GnY+EgPbk6ZGQ\n3BebYhtF8GaV0nxvwuo77x/Py9auJ/GpsMiu/X1+mvoiBOv/2X/qkSsisRcOj/KK\nNFtY2PwByVS5uCbMiogziUwthDyC3+6WVwW6LLv3xLfHTjuCvjHIInNzktHCgKQ5\nORAzI4JMPJ+GslWYHb4phowim57iaztXOoJwTdwJx4nLCgdNbOhdjsnvzqvHu7Ur\nTkXWStAmzOVyyghqpZXjFaH3pO3JLF+l+/+sKAIuvtd7u+Nxe5AW0wdeRlN8NwdC\njNPElpzVmbUq4JUagEiuTDkHzsxHpFKVK7q4+63SM1N95R1NbdWhscdCb+ZAJzVc\noyi3B43njTOQ5yOf+1CceWxG1bQVs5ZufpsMljq4Ui0/1lvh+wjChP4kqKOJ2qxq\n4RgqsahDYVvTH9w7jXbyLeiNdd8XM2w9U/t7y0Ff/9yi0GE44Za4rF2LN9d11TPA\nmRGunUHBcnWEvgJBQl9nJEiU0Zsnvgc/ubhPgXRR4Xq37Z0j4r7g1SgEEzwxA57d\nemyPxgcYxn/eR44/KJ4EBs+lVDR3veyJm+kXQ99b21/+jh5Xos1AnX5iItreGCc=\n-----END CERTIFICATE-----".getBytes(StandardCharsets.UTF_8)));
        KeyStore keyStore = KeyStore.getInstance(KeyStore.getDefaultType());
        keyStore.load(null, null);
        keyStore.setCertificateEntry("isrg_root", certificateGenerateCertificate);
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
        String strA = "https://vin.ibus-app.de/request/send_log.php";
        String strA2 = "";
        Authenticator.setDefault(new C0138b("ibusapp", "LWTXV5z58av4JYb4"));
        try {
            URL url = new URL(strA);
            String strA3 = "\r\n";
            "\r\n";
            String strA4 = "--";
            String strA5 = "*****";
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
                    Log.i("SendLogFile", "Response: " + responseCode + " " + strA2);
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
                            Log.i("filelength", fileArr[i3].length() + " " + length2);
                            fileInputStreamArr[i3] = new FileInputStream(fileArr[i3]);
                            sb2.append(strA4);
                            sb2.append(strA5);
                            sb2.append(strA3);
                            sb2.append("Content-Disposition: form-data; name=uploaded_file[];filename=" + strArr3[i3] + "" + strA3);
                            StringBuilder sb3 = new StringBuilder();
                            sb3.append("Content-Type: text/plain");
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
                            Log.i("SendLogFile", "Response: " + responseCode2 + " " + strA2);
                            return responseCode2;
                        }
                    } catch (Exception e4) {
                        e = e4;
                    }
                }
                try {
                    StringBuilder sb4 = new StringBuilder();
                    sb4.append(strA4 + strA5 + strA3);
                    sb4.append("Content-Disposition: form-data; name=from");
                    sb4.append(strA3);
                    sb4.append(strA3);
                    Log.i("write byte", strArr[0] + " " + strArr[1]);
                    sb4.append(strArr[0]);
                    sb4.append(strA3);
                    sb4.append(strA4 + strA5 + strA3);
                    sb4.append("Content-Disposition: form-data; name=message");
                    sb4.append(strA3);
                    sb4.append(strA3);
                    sb4.append(strArr[1]);
                    sb4.append(strA3);
                    sb4.append(strA4 + strA5 + strA4);
                    TrustManagerFactory trustManagerFactoryC = c();
                    if (Build.VERSION.SDK_INT <= 25) {
                        SSLContext sSLContext = SSLContext.getInstance("TLS");
                        sSLContext.init(null, trustManagerFactoryC.getTrustManagers(), null);
                        HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext.getSocketFactory());
                    }
                    String strA6 = "bytecount";
                    StringBuilder sb5 = new StringBuilder();
                    long j = length2;
                    try {
                        sb5.append(((long) sb2.toString().getBytes(StandardCharsets.UTF_8).length) + length2 + ((long) sb4.toString().getBytes(StandardCharsets.UTF_8).length));
                        sb5.append("");
                        Log.i(strA6, sb5.toString());
                        httpURLConnection2 = httpURLConnection2;
                        try {
                            try {
                                httpURLConnection2.setRequestProperty("User-Agent", "Mozilla/4.76");
                                httpURLConnection2.setRequestProperty("Accept", "*/*");
                                httpURLConnection2.setRequestProperty("Connection", "Keep-Alive");
                                httpURLConnection2.setRequestProperty("Content-Type", "multipart/form-data;boundary=" + strA5);
                                httpURLConnection2.setRequestMethod("POST");
                                httpURLConnection2.setDoOutput(true);
                                httpURLConnection2.setDoInput(true);
                                try {
                                    dataOutputStream = new DataOutputStream(httpURLConnection2.getOutputStream());
                                    while (true) {
                                        String line = bufferedReader.readLine();
                                        if (line == null) {
                                            break;
                                        }
                                        sb.append(line + "\n");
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
                                    dataOutputStream.writeBytes("Content-Disposition: form-data; name=uploaded_file[];filename=" + strArr3[i4] + "" + strA3);
                                    StringBuilder sb6 = new StringBuilder();
                                    sb6.append("Content-Type: text/plain");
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
                                        publishProgress("" + (((long) (i9 * 100)) / j2));
                                        fileInputStreamArr[i4].available();
                                        i8 = fileInputStreamArr[i4].read(bArr, 0, i6);
                                        i5 = i9;
                                        strA5 = strA5;
                                        i7 = 0;
                                    }
                                    int i10 = i5;
                                    Log.i("sentBytes", "" + i10);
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
                                "";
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
                    Log.i("SendLogFile", "Response: " + responseCode3 + " " + strA2);
                    return responseCode3;
                }
            } catch (Exception e10) {
                e = e10;
            }
        } catch (Exception e11) {
            e = e11;
        }
        int responseCode4 = httpURLConnection2.getResponseCode();
        Log.i("SendLogFile", "Response: " + responseCode4 + " " + strA2);
        return responseCode4;
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        this.f5457c.setMessage(this.f5455a.getString(R.string.LogIsSent) + "...");
        this.f5457c.setIndeterminate(true);
        this.f5457c.setMax(100);
        this.f5457c.setProgressStyle(1);
        this.f5457c.setCancelable(true);
        this.f5457c.setButton(-2, this.f5455a.getString(android.R.string.cancel), new a());
        this.f5457c.show();
    }
}
