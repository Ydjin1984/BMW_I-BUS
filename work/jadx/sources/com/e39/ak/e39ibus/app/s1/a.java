package com.e39.ak.e39ibus.app.s1;

import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.x2;
import com.e39.ak.e39ibus.app.y0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;

/* JADX INFO: compiled from: AppListFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Fragment {
    public static boolean c0 = false;
    com.e39.ak.e39ibus.app.s1.b.a d0;
    GridView e0;

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.s1.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AppListFragment.java */
    class C0152a implements Comparator<c> {
        C0152a() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(c cVar, c cVar2) {
            return cVar.f5960b.compareTo(cVar2.f5960b);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        c0 = false;
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        c0 = true;
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        ArrayList arrayList;
        Exception e2;
        View viewInflate = layoutInflater.inflate(R.layout.fragment_applist, viewGroup, false);
        this.e0 = (GridView) viewInflate.findViewById(R.id.apps);
        try {
            arrayList = new ArrayList();
            try {
                Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
                intent.addCategory("android.intent.category.LAUNCHER");
                PackageManager packageManager = v().getPackageManager();
                for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(intent, 0)) {
                    c cVar = new c();
                    cVar.f5959a = resolveInfo.activityInfo.packageName;
                    cVar.f5960b = (String) resolveInfo.loadLabel(packageManager);
                    cVar.f5961c = resolveInfo.loadIcon(packageManager);
                    arrayList.add(cVar);
                }
                Collections.sort(arrayList, new C0152a());
            } catch (Exception e3) {
                e2 = e3;
                e2.printStackTrace();
            }
        } catch (Exception e4) {
            arrayList = null;
            e2 = e4;
        }
        Log.e("list", String.valueOf(arrayList.size()));
        try {
            this.d0 = new com.e39.ak.e39ibus.app.s1.b.a(o(), R.layout.item_app_grid, arrayList);
        } catch (Exception e5) {
            e5.printStackTrace();
        }
        this.e0.setAdapter((ListAdapter) this.d0);
        y0.U1(viewInflate, 0, x2.f0, 0, 0);
        return viewInflate;
    }
}
