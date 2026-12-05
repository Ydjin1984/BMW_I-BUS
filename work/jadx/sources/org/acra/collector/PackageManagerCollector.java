package org.acra.collector;

import android.content.Context;
import android.content.pm.PackageInfo;
import e.t.d.i;
import org.acra.ReportField;
import org.acra.config.f;
import org.acra.i.g;

/* JADX INFO: compiled from: PackageManagerCollector.kt */
/* JADX INFO: loaded from: classes.dex */
public class PackageManagerCollector extends BaseReportFieldCollector {

    /* JADX INFO: compiled from: PackageManagerCollector.kt */
    public /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f7724a;

        static {
            int[] iArr = new int[ReportField.values().length];
            iArr[ReportField.APP_VERSION_NAME.ordinal()] = 1;
            iArr[ReportField.APP_VERSION_CODE.ordinal()] = 2;
            f7724a = iArr;
        }
    }

    public PackageManagerCollector() {
        super(ReportField.APP_VERSION_NAME, ReportField.APP_VERSION_CODE);
    }

    @Override // org.acra.collector.BaseReportFieldCollector
    public void collect(ReportField reportField, Context context, f fVar, org.acra.c.c cVar, org.acra.data.b bVar) throws c {
        i.f(reportField, "reportField");
        i.f(context, "context");
        i.f(fVar, "config");
        i.f(cVar, "reportBuilder");
        i.f(bVar, "target");
        PackageInfo packageInfoA = new g(context).a();
        if (packageInfoA == null) {
            throw new c("Failed to get package info");
        }
        int i2 = a.f7724a[reportField.ordinal()];
        if (i2 == 1) {
            bVar.j(ReportField.APP_VERSION_NAME, packageInfoA.versionName);
        } else {
            if (i2 != 2) {
                throw new IllegalArgumentException();
            }
            bVar.h(ReportField.APP_VERSION_CODE, packageInfoA.versionCode);
        }
    }

    @Override // org.acra.collector.BaseReportFieldCollector, org.acra.collector.Collector, org.acra.plugins.b
    public /* bridge */ /* synthetic */ boolean enabled(f fVar) {
        return org.acra.plugins.a.a(this, fVar);
    }
}
