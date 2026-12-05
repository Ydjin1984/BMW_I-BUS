package b.o.a;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Set;

/* JADX INFO: compiled from: LocalBroadcastManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Object f3407a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static a f3408b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Context f3409c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final HashMap<BroadcastReceiver, ArrayList<c>> f3410d = new HashMap<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final HashMap<String, ArrayList<c>> f3411e = new HashMap<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final ArrayList<b> f3412f = new ArrayList<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Handler f3413g;

    /* JADX INFO: renamed from: b.o.a.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: LocalBroadcastManager.java */
    class HandlerC0070a extends Handler {
        HandlerC0070a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (message.what != 1) {
                super.handleMessage(message);
            } else {
                a.this.a();
            }
        }
    }

    /* JADX INFO: compiled from: LocalBroadcastManager.java */
    private static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final Intent f3415a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final ArrayList<c> f3416b;

        b(Intent intent, ArrayList<c> arrayList) {
            this.f3415a = intent;
            this.f3416b = arrayList;
        }
    }

    /* JADX INFO: compiled from: LocalBroadcastManager.java */
    private static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final IntentFilter f3417a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final BroadcastReceiver f3418b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f3419c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        boolean f3420d;

        c(IntentFilter intentFilter, BroadcastReceiver broadcastReceiver) {
            this.f3417a = intentFilter;
            this.f3418b = broadcastReceiver;
        }

        public String toString() {
            StringBuilder sb = new StringBuilder(128);
            sb.append("Receiver{");
            sb.append(this.f3418b);
            sb.append(" filter=");
            sb.append(this.f3417a);
            if (this.f3420d) {
                sb.append(" DEAD");
            }
            sb.append("}");
            return sb.toString();
        }
    }

    private a(Context context) {
        this.f3409c = context;
        this.f3413g = new HandlerC0070a(context.getMainLooper());
    }

    public static a b(Context context) {
        a aVar;
        synchronized (f3407a) {
            if (f3408b == null) {
                f3408b = new a(context.getApplicationContext());
            }
            aVar = f3408b;
        }
        return aVar;
    }

    void a() {
        int size;
        b[] bVarArr;
        while (true) {
            synchronized (this.f3410d) {
                size = this.f3412f.size();
                if (size <= 0) {
                    return;
                }
                bVarArr = new b[size];
                this.f3412f.toArray(bVarArr);
                this.f3412f.clear();
            }
            for (int i2 = 0; i2 < size; i2++) {
                b bVar = bVarArr[i2];
                int size2 = bVar.f3416b.size();
                for (int i3 = 0; i3 < size2; i3++) {
                    c cVar = bVar.f3416b.get(i3);
                    if (!cVar.f3420d) {
                        cVar.f3418b.onReceive(this.f3409c, bVar.f3415a);
                    }
                }
            }
        }
    }

    public void c(BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        synchronized (this.f3410d) {
            c cVar = new c(intentFilter, broadcastReceiver);
            ArrayList<c> arrayList = this.f3410d.get(broadcastReceiver);
            if (arrayList == null) {
                arrayList = new ArrayList<>(1);
                this.f3410d.put(broadcastReceiver, arrayList);
            }
            arrayList.add(cVar);
            for (int i2 = 0; i2 < intentFilter.countActions(); i2++) {
                String action = intentFilter.getAction(i2);
                ArrayList<c> arrayList2 = this.f3411e.get(action);
                if (arrayList2 == null) {
                    arrayList2 = new ArrayList<>(1);
                    this.f3411e.put(action, arrayList2);
                }
                arrayList2.add(cVar);
            }
        }
    }

    public boolean d(Intent intent) {
        int i2;
        String str;
        ArrayList arrayList;
        ArrayList<c> arrayList2;
        String str2;
        String str3;
        synchronized (this.f3410d) {
            String action = intent.getAction();
            String strResolveTypeIfNeeded = intent.resolveTypeIfNeeded(this.f3409c.getContentResolver());
            Uri data = intent.getData();
            String scheme = intent.getScheme();
            Set<String> categories = intent.getCategories();
            boolean z = (intent.getFlags() & 8) != 0;
            if (z) {
                Log.v("LocalBroadcastManager", "Resolving type " + strResolveTypeIfNeeded + " scheme " + scheme + " of intent " + intent);
            }
            ArrayList<c> arrayList3 = this.f3411e.get(intent.getAction());
            if (arrayList3 != null) {
                if (z) {
                    Log.v("LocalBroadcastManager", "Action list: " + arrayList3);
                }
                ArrayList arrayList4 = null;
                int i3 = 0;
                while (i3 < arrayList3.size()) {
                    c cVar = arrayList3.get(i3);
                    if (z) {
                        Log.v("LocalBroadcastManager", "Matching against filter " + cVar.f3417a);
                    }
                    if (cVar.f3419c) {
                        if (z) {
                            Log.v("LocalBroadcastManager", "  Filter's target already added");
                        }
                        i2 = i3;
                        arrayList2 = arrayList3;
                        str = action;
                        str2 = strResolveTypeIfNeeded;
                        arrayList = arrayList4;
                    } else {
                        i2 = i3;
                        str = action;
                        arrayList = arrayList4;
                        arrayList2 = arrayList3;
                        str2 = strResolveTypeIfNeeded;
                        int iMatch = cVar.f3417a.match(action, strResolveTypeIfNeeded, scheme, data, categories, "LocalBroadcastManager");
                        if (iMatch >= 0) {
                            if (z) {
                                Log.v("LocalBroadcastManager", "  Filter matched!  match=0x" + Integer.toHexString(iMatch));
                            }
                            arrayList4 = arrayList == null ? new ArrayList() : arrayList;
                            arrayList4.add(cVar);
                            cVar.f3419c = true;
                        } else if (z) {
                            if (iMatch == -4) {
                                str3 = "category";
                            } else if (iMatch == -3) {
                                str3 = "action";
                            } else if (iMatch != -2) {
                                str3 = iMatch != -1 ? "unknown reason" : "type";
                            } else {
                                str3 = "data";
                            }
                            Log.v("LocalBroadcastManager", "  Filter did not match: " + str3);
                        }
                        i3 = i2 + 1;
                        action = str;
                        arrayList3 = arrayList2;
                        strResolveTypeIfNeeded = str2;
                    }
                    arrayList4 = arrayList;
                    i3 = i2 + 1;
                    action = str;
                    arrayList3 = arrayList2;
                    strResolveTypeIfNeeded = str2;
                }
                ArrayList arrayList5 = arrayList4;
                if (arrayList5 != null) {
                    for (int i4 = 0; i4 < arrayList5.size(); i4++) {
                        ((c) arrayList5.get(i4)).f3419c = false;
                    }
                    this.f3412f.add(new b(intent, arrayList5));
                    if (!this.f3413g.hasMessages(1)) {
                        this.f3413g.sendEmptyMessage(1);
                    }
                    return true;
                }
            }
            return false;
        }
    }

    public void e(BroadcastReceiver broadcastReceiver) {
        synchronized (this.f3410d) {
            ArrayList<c> arrayListRemove = this.f3410d.remove(broadcastReceiver);
            if (arrayListRemove == null) {
                return;
            }
            for (int size = arrayListRemove.size() - 1; size >= 0; size--) {
                c cVar = arrayListRemove.get(size);
                cVar.f3420d = true;
                for (int i2 = 0; i2 < cVar.f3417a.countActions(); i2++) {
                    String action = cVar.f3417a.getAction(i2);
                    ArrayList<c> arrayList = this.f3411e.get(action);
                    if (arrayList != null) {
                        for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
                            c cVar2 = arrayList.get(size2);
                            if (cVar2.f3418b == broadcastReceiver) {
                                cVar2.f3420d = true;
                                arrayList.remove(size2);
                            }
                        }
                        if (arrayList.size() <= 0) {
                            this.f3411e.remove(action);
                        }
                    }
                }
            }
        }
    }
}
