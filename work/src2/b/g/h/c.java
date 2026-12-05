package b.g.h;

import android.os.Build;
import android.os.Environment;
import android.util.Log;
import java.io.File;
import java.io.IOException;

/* JADX INFO: compiled from: EnvironmentCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: compiled from: EnvironmentCompat.java */
    static class a {
        static String a(File file) {
            return Environment.getStorageState(file);
        }
    }

    /* JADX INFO: compiled from: EnvironmentCompat.java */
    static class b {
        static String a(File file) {
            return Environment.getExternalStorageState(file);
        }
    }

    public static String a(File file) {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 21) {
            return b.a(file);
        }
        if (i2 >= 19) {
            return a.a(file);
        }
        try {
            return file.getCanonicalPath().startsWith(Environment.getExternalStorageDirectory().getCanonicalPath()) ? Environment.getExternalStorageState() : "unknown";
        } catch (IOException e2) {
            Log.w("EnvironmentCompat", "Failed to resolve canonical path: " + e2);
            return "unknown";
        }
    }
}
