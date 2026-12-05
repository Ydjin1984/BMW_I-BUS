package org.acra.file;

import android.content.Context;
import android.os.Build;
import android.os.Environment;
import e.t.d.i;
import e.y.o;
import e.y.p;
import java.io.File;
import java.util.List;

/* JADX INFO: compiled from: Directory.kt */
/* JADX INFO: loaded from: classes.dex */
public enum Directory {
    FILES_LEGACY { // from class: org.acra.file.Directory.f
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            i.f(context, "context");
            i.f(str, "fileName");
            return (o.j(str, "/", false, 2, null) ? Directory.ROOT : Directory.FILES).getFile(context, str);
        }
    },
    FILES { // from class: org.acra.file.Directory.e
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            i.f(context, "context");
            i.f(str, "fileName");
            return new File(context.getFilesDir(), str);
        }
    },
    EXTERNAL_FILES { // from class: org.acra.file.Directory.c
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            i.f(context, "context");
            i.f(str, "fileName");
            return new File(context.getExternalFilesDir(null), str);
        }
    },
    CACHE { // from class: org.acra.file.Directory.a
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            i.f(context, "context");
            i.f(str, "fileName");
            return new File(context.getCacheDir(), str);
        }
    },
    EXTERNAL_CACHE { // from class: org.acra.file.Directory.b
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            i.f(context, "context");
            i.f(str, "fileName");
            return new File(context.getExternalCacheDir(), str);
        }
    },
    NO_BACKUP_FILES { // from class: org.acra.file.Directory.g
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            File file;
            i.f(context, "context");
            i.f(str, "fileName");
            if (Build.VERSION.SDK_INT >= 21) {
                file = context.getNoBackupFilesDir();
                i.e(file, "{\n                contex…kupFilesDir\n            }");
            } else {
                file = new File(context.getApplicationInfo().dataDir, "no_backup");
            }
            return new File(file, str);
        }
    },
    EXTERNAL_STORAGE { // from class: org.acra.file.Directory.d
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            i.f(context, "context");
            i.f(str, "fileName");
            return new File(Environment.getExternalStorageDirectory(), str);
        }
    },
    ROOT { // from class: org.acra.file.Directory.h
        @Override // org.acra.file.Directory
        public File getFile(Context context, String str) {
            i.f(context, "context");
            i.f(str, "fileName");
            String str2 = File.separator;
            i.e(str2, "separator");
            List listH = p.H(str, new String[]{str2}, false, 2, 2, null);
            if (listH.size() == 1) {
                return new File(str);
            }
            File[] fileArrListRoots = File.listRoots();
            i.e(fileArrListRoots, "roots");
            for (File file : fileArrListRoots) {
                Object obj = listH.get(0);
                String path = file.getPath();
                i.e(path, "root.path");
                String str3 = File.separator;
                i.e(str3, "separator");
                if (i.a(obj, o.h(path, str3, "", false, 4, null))) {
                    return new File(file, (String) listH.get(1));
                }
            }
            return new File(fileArrListRoots[0], str);
        }
    };

    /* synthetic */ Directory(e.t.d.g gVar) {
        this();
    }

    public abstract File getFile(Context context, String str);
}
