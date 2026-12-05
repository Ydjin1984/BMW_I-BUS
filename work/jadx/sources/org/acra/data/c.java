package org.acra.data;

import android.content.Context;
import e.p.a0;
import e.p.k;
import e.p.r;
import e.t.d.i;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import org.acra.collector.ApplicationStartupCollector;
import org.acra.collector.Collector;
import org.acra.config.f;

/* JADX INFO: compiled from: CrashReportDataFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7845a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final f f7846b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final List<Collector> f7847c;

    /* JADX INFO: compiled from: Comparisons.kt */
    public static final class a<T> implements Comparator {
        public a() {
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return e.q.b.a(c.this.f((Collector) t), c.this.f((Collector) t2));
        }
    }

    public c(Context context, f fVar) {
        i.f(context, "context");
        i.f(fVar, "config");
        this.f7845a = context;
        this.f7846b = fVar;
        this.f7847c = r.u(fVar.v().e(fVar, Collector.class), new a());
    }

    private final void b(List<? extends Collector> list, ExecutorService executorService, final org.acra.c.c cVar, final b bVar) {
        ArrayList<Future> arrayList = new ArrayList(k.i(list, 10));
        for (final Collector collector : list) {
            arrayList.add(executorService.submit(new Runnable() { // from class: org.acra.data.a
                @Override // java.lang.Runnable
                public final void run() {
                    c.c(collector, this, cVar, bVar);
                }
            }));
        }
        for (Future future : arrayList) {
            while (!future.isDone()) {
                try {
                    future.get();
                } catch (InterruptedException unused) {
                } catch (ExecutionException unused2) {
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void c(Collector collector, c cVar, org.acra.c.c cVar2, b bVar) {
        i.f(collector, "$collector");
        i.f(cVar, "this$0");
        i.f(cVar2, "$builder");
        i.f(bVar, "$crashReportData");
        try {
            if (org.acra.a.f7687b) {
                org.acra.a.f7689d.g(org.acra.a.f7688c, "Calling collector " + collector.getClass().getName());
            }
            collector.collect(cVar.f7845a, cVar.f7846b, cVar2, bVar);
            if (org.acra.a.f7687b) {
                org.acra.a.f7689d.g(org.acra.a.f7688c, "Collector " + collector.getClass().getName() + " completed");
            }
        } catch (org.acra.collector.c e2) {
            org.acra.a.f7689d.a(org.acra.a.f7688c, "", e2);
        } catch (Throwable th) {
            org.acra.a.f7689d.a(org.acra.a.f7688c, "Error in collector " + collector.getClass().getSimpleName(), th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Collector.Order f(Collector collector) {
        try {
            return collector.getOrder();
        } catch (Exception unused) {
            return Collector.Order.NORMAL;
        }
    }

    public final void d() {
        for (Collector collector : this.f7847c) {
            if (collector instanceof ApplicationStartupCollector) {
                try {
                    ((ApplicationStartupCollector) collector).collectApplicationStartUp(this.f7845a, this.f7846b);
                } catch (Throwable th) {
                    org.acra.a.f7689d.a(org.acra.a.f7688c, collector.getClass().getSimpleName() + " failed to collect its startup data", th);
                }
            }
        }
    }

    public final b e(org.acra.c.c cVar) {
        i.f(cVar, "builder");
        ExecutorService executorServiceNewCachedThreadPool = this.f7846b.t() ? Executors.newCachedThreadPool() : Executors.newSingleThreadExecutor();
        b bVar = new b();
        List<Collector> list = this.f7847c;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj : list) {
            Collector.Order orderF = f((Collector) obj);
            Object arrayList = linkedHashMap.get(orderF);
            if (arrayList == null) {
                arrayList = new ArrayList();
                linkedHashMap.put(orderF, arrayList);
            }
            ((List) arrayList).add(obj);
        }
        for (Map.Entry entry : a0.f(linkedHashMap).entrySet()) {
            Collector.Order order = (Collector.Order) entry.getKey();
            List<? extends Collector> list2 = (List) entry.getValue();
            if (org.acra.a.f7687b) {
                org.acra.a.f7689d.g(org.acra.a.f7688c, "Starting collectors with priority " + order.name());
            }
            i.e(list2, "collectors");
            i.e(executorServiceNewCachedThreadPool, "executorService");
            b(list2, executorServiceNewCachedThreadPool, cVar, bVar);
            if (org.acra.a.f7687b) {
                org.acra.a.f7689d.g(org.acra.a.f7688c, "Finished collectors with priority " + order.name());
            }
        }
        return bVar;
    }
}
