package org.acra.file;

import android.content.Context;
import e.p.f;
import e.t.d.g;
import e.t.d.i;
import java.io.File;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: ReportLocator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f7877a = new a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f7878b;

    /* JADX INFO: compiled from: ReportLocator.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }
    }

    /* JADX INFO: compiled from: Comparisons.kt */
    public static final class b<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return e.q.b.a(Long.valueOf(((File) t).lastModified()), Long.valueOf(((File) t2).lastModified()));
        }
    }

    public d(Context context) {
        i.f(context, "context");
        this.f7878b = context;
    }

    public final File a() {
        File dir = this.f7878b.getDir("ACRA-approved", 0);
        i.e(dir, "context.getDir(APPROVED_…ME, Context.MODE_PRIVATE)");
        return dir;
    }

    public final File[] b() {
        List listH;
        File[] fileArrListFiles = a().listFiles();
        if (fileArrListFiles != null && (listH = f.h(fileArrListFiles, new b())) != null) {
            Object[] array = listH.toArray(new File[0]);
            i.d(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
            File[] fileArr = (File[]) array;
            if (fileArr != null) {
                return fileArr;
            }
        }
        return new File[0];
    }

    public final File c() {
        File dir = this.f7878b.getDir("ACRA-unapproved", 0);
        i.e(dir, "context.getDir(UNAPPROVE…ME, Context.MODE_PRIVATE)");
        return dir;
    }

    public final File[] d() {
        File[] fileArrListFiles = c().listFiles();
        return fileArrListFiles == null ? new File[0] : fileArrListFiles;
    }
}
