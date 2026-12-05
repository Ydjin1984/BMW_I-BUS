package org.acra.interaction;

import android.content.Context;
import android.content.Intent;
import e.t.d.g;
import java.io.File;
import org.acra.config.f;
import org.acra.config.i;
import org.acra.plugins.HasConfigPlugin;

/* JADX INFO: compiled from: DialogInteraction.kt */
/* JADX INFO: loaded from: classes.dex */
public class DialogInteraction extends HasConfigPlugin implements ReportInteraction {
    public static final a Companion = new a(null);
    public static final String EXTRA_REPORT_CONFIG = "REPORT_CONFIG";
    public static final String EXTRA_REPORT_FILE = "REPORT_FILE";

    /* JADX INFO: compiled from: DialogInteraction.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }
    }

    public DialogInteraction() {
        super(i.class);
    }

    private Intent createCrashReportDialogIntent(Context context, f fVar, File file) {
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Creating DialogIntent for " + file);
        }
        Intent intent = new Intent(context, ((i) org.acra.config.b.b(fVar, i.class)).g());
        intent.putExtra(EXTRA_REPORT_FILE, file);
        intent.putExtra(EXTRA_REPORT_CONFIG, fVar);
        return intent;
    }

    @Override // org.acra.interaction.ReportInteraction
    public boolean performInteraction(Context context, f fVar, File file) {
        e.t.d.i.f(context, "context");
        e.t.d.i.f(fVar, "config");
        e.t.d.i.f(file, "reportFile");
        if (new org.acra.g.a(context, fVar).a().getBoolean("acra.alwaysaccept", false)) {
            return true;
        }
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Creating CrashReportDialog for " + file);
        }
        Intent intentCreateCrashReportDialogIntent = createCrashReportDialogIntent(context, fVar, file);
        intentCreateCrashReportDialogIntent.setFlags(268435456);
        context.startActivity(intentCreateCrashReportDialogIntent);
        return false;
    }
}
