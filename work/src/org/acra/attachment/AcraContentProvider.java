package org.acra.attachment;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.Build;
import android.os.ParcelFileDescriptor;
import android.text.TextUtils;
import android.webkit.MimeTypeMap;
import e.p.r;
import e.t.d.g;
import e.t.d.i;
import java.io.File;
import java.io.FileNotFoundException;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import org.acra.file.Directory;

/* JADX INFO: compiled from: AcraContentProvider.kt */
/* JADX INFO: loaded from: classes.dex */
public final class AcraContentProvider extends ContentProvider {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f7691b = new a(null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String[] f7692c = {"_display_name", "_size"};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f7693d;

    /* JADX INFO: compiled from: AcraContentProvider.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final String b(Context context) {
            return context.getPackageName() + ".acra";
        }

        public final String c(Uri uri) {
            String mimeTypeFromExtension;
            i.f(uri, "uri");
            String fileExtensionFromUrl = MimeTypeMap.getFileExtensionFromUrl(uri.toString());
            if (fileExtensionFromUrl != null) {
                MimeTypeMap singleton = MimeTypeMap.getSingleton();
                String lowerCase = fileExtensionFromUrl.toLowerCase(Locale.ROOT);
                i.e(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                mimeTypeFromExtension = singleton.getMimeTypeFromExtension(lowerCase);
                if (mimeTypeFromExtension == null && i.a("json", fileExtensionFromUrl)) {
                    mimeTypeFromExtension = "application/json";
                }
            } else {
                mimeTypeFromExtension = null;
            }
            return mimeTypeFromExtension == null ? "application/octet-stream" : mimeTypeFromExtension;
        }
    }

    private final File a(Uri uri) {
        if (!i.a("content", uri.getScheme()) || !i.a(this.f7693d, uri.getAuthority())) {
            return null;
        }
        List<String> pathSegments = uri.getPathSegments();
        i.e(pathSegments, "uri.pathSegments");
        List listZ = r.z(pathSegments);
        if (listZ.size() < 2) {
            return null;
        }
        Object objRemove = listZ.remove(0);
        i.e(objRemove, "segments.removeAt(0)");
        String upperCase = ((String) objRemove).toUpperCase(Locale.ROOT);
        i.e(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
        try {
            Directory directoryValueOf = Directory.valueOf(upperCase);
            Context context = getContext();
            i.c(context);
            String strJoin = TextUtils.join(File.separator, listZ);
            i.e(strJoin, "join(File.separator, segments)");
            return directoryValueOf.getFile(context, strJoin);
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        i.f(uri, "uri");
        throw new UnsupportedOperationException("No delete supported");
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        i.f(uri, "uri");
        return f7691b.c(uri);
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        i.f(uri, "uri");
        throw new UnsupportedOperationException("No insert supported");
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        a aVar = f7691b;
        Context context = getContext();
        i.c(context);
        String strB = aVar.b(context);
        this.f7693d = strB;
        if (!org.acra.a.f7687b) {
            return true;
        }
        org.acra.a.f7689d.g(org.acra.a.f7688c, "Registered content provider for authority " + strB);
        return true;
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        String str2;
        i.f(uri, "uri");
        i.f(str, "mode");
        File fileA = a(uri);
        if (fileA != null) {
            if (!fileA.exists()) {
                fileA = null;
            }
            if (fileA != null) {
                if (org.acra.a.f7687b) {
                    org.acra.f.a aVar = org.acra.a.f7689d;
                    String str3 = org.acra.a.f7688c;
                    if (Build.VERSION.SDK_INT >= 19) {
                        str2 = getCallingPackage() + " opened " + fileA.getPath();
                    } else {
                        str2 = fileA.getPath() + " was opened by an application";
                    }
                    aVar.g(str3, str2);
                }
                ParcelFileDescriptor parcelFileDescriptorOpen = ParcelFileDescriptor.open(fileA, 268435456);
                i.e(parcelFileDescriptorOpen, "open(file, ParcelFileDescriptor.MODE_READ_ONLY)");
                return parcelFileDescriptorOpen;
            }
        }
        throw new FileNotFoundException("File represented by uri " + uri + " could not be found");
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        i.f(uri, "uri");
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Query: " + uri);
        }
        File fileA = a(uri);
        if (fileA == null) {
            return null;
        }
        if (strArr == null) {
            strArr = f7692c;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator itA = e.t.d.b.a(strArr);
        while (itA.hasNext()) {
            String str3 = (String) itA.next();
            if (i.a(str3, "_display_name")) {
                linkedHashMap.put("_display_name", fileA.getName());
            } else if (i.a(str3, "_size")) {
                linkedHashMap.put("_size", Long.valueOf(fileA.length()));
            }
        }
        Object[] array = linkedHashMap.keySet().toArray(new String[0]);
        i.d(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
        MatrixCursor matrixCursor = new MatrixCursor((String[]) array, 1);
        matrixCursor.addRow(linkedHashMap.values());
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        i.f(uri, "uri");
        throw new UnsupportedOperationException("No update supported");
    }
}
