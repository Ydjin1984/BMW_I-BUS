package org.acra.interaction;

import android.content.Context;
import e.p.k;
import e.t.d.i;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import org.acra.config.f;

/* JADX INFO: compiled from: ReportInteractionExecutor.kt */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7909a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final f f7910b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final List<ReportInteraction> f7911c;

    public c(Context context, f fVar) {
        i.f(context, "context");
        i.f(fVar, "config");
        this.f7909a = context;
        this.f7910b = fVar;
        this.f7911c = fVar.v().e(fVar, ReportInteraction.class);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Boolean d(ReportInteraction reportInteraction, c cVar, File file) {
        i.f(reportInteraction, "$it");
        i.f(cVar, "this$0");
        i.f(file, "$reportFile");
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Calling ReportInteraction of class " + reportInteraction.getClass().getName());
        }
        return Boolean.valueOf(reportInteraction.performInteraction(cVar.f7909a, cVar.f7910b, file));
    }

    public final boolean a() {
        return !this.f7911c.isEmpty();
    }

    public final boolean c(final File file) {
        i.f(file, "reportFile");
        ExecutorService executorServiceNewCachedThreadPool = Executors.newCachedThreadPool();
        List<ReportInteraction> list = this.f7911c;
        ArrayList<Future> arrayList = new ArrayList(k.i(list, 10));
        for (final ReportInteraction reportInteraction : list) {
            arrayList.add(executorServiceNewCachedThreadPool.submit(new Callable() { // from class: org.acra.interaction.a
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return c.d(reportInteraction, this, file);
                }
            }));
        }
        boolean zBooleanValue = true;
        for (Future future : arrayList) {
            do {
                try {
                    Object obj = future.get();
                    i.e(obj, "future.get()");
                    zBooleanValue &= ((Boolean) obj).booleanValue();
                } catch (InterruptedException unused) {
                } catch (ExecutionException e2) {
                    org.acra.a.f7689d.a(org.acra.a.f7688c, "Report interaction threw exception, will be ignored.", e2);
                }
            } while (!future.isDone());
        }
        return zBooleanValue;
    }
}
