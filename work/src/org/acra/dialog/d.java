package org.acra.dialog;

import android.content.Context;
import android.content.Intent;
import e.t.d.i;
import e.t.d.j;
import java.io.File;
import java.io.IOException;
import java.io.Serializable;
import org.acra.ReportField;
import org.acra.config.f;
import org.acra.interaction.DialogInteraction;
import org.json.JSONException;

/* JADX INFO: compiled from: CrashReportDialogHelper.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7862a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final File f7863b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final f f7864c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final e.d f7865d;

    /* JADX INFO: compiled from: CrashReportDialogHelper.kt */
    static final class a extends j implements e.t.c.a<org.acra.data.b> {
        a() {
            super(0);
        }

        @Override // e.t.c.a
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public final org.acra.data.b a() throws IOException {
            try {
                return new org.acra.file.c().a(d.this.f7863b);
            } catch (JSONException e2) {
                throw new IOException(e2);
            }
        }
    }

    public d(Context context, Intent intent) {
        i.f(context, "context");
        i.f(intent, "intent");
        this.f7862a = context;
        Serializable serializableExtra = intent.getSerializableExtra(DialogInteraction.EXTRA_REPORT_CONFIG);
        Serializable serializableExtra2 = intent.getSerializableExtra(DialogInteraction.EXTRA_REPORT_FILE);
        if ((serializableExtra instanceof f) && (serializableExtra2 instanceof File)) {
            this.f7864c = (f) serializableExtra;
            this.f7863b = (File) serializableExtra2;
            this.f7865d = e.f.a(new a());
            return;
        }
        org.acra.a.f7689d.c(org.acra.a.f7688c, "Illegal or incomplete call of " + d.class.getSimpleName());
        throw new IllegalArgumentException();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void c(d dVar) {
        i.f(dVar, "this$0");
        new org.acra.file.a(dVar.f7862a).a(false, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void i(d dVar, String str, String str2) {
        i.f(dVar, "this$0");
        try {
            if (org.acra.a.f7687b) {
                org.acra.a.f7689d.g(org.acra.a.f7688c, "Add user comment to " + dVar.f7863b);
            }
            org.acra.data.b bVarE = dVar.e();
            ReportField reportField = ReportField.USER_COMMENT;
            if (str == null) {
                str = "";
            }
            bVarE.j(reportField, str);
            ReportField reportField2 = ReportField.USER_EMAIL;
            if (str2 == null) {
                str2 = "";
            }
            bVarE.j(reportField2, str2);
            new org.acra.file.c().b(bVarE, dVar.f7863b);
        } catch (IOException e2) {
            org.acra.a.f7689d.a(org.acra.a.f7688c, "User comment not added: ", e2);
        } catch (JSONException e3) {
            org.acra.a.f7689d.a(org.acra.a.f7688c, "User comment not added: ", e3);
        }
        new org.acra.scheduler.b(dVar.f7862a, dVar.f7864c).a(dVar.f7863b, false);
    }

    public final void b() {
        new Thread(new Runnable() { // from class: org.acra.dialog.b
            @Override // java.lang.Runnable
            public final void run() {
                d.c(this.f7858b);
            }
        }).start();
    }

    public final f d() {
        return this.f7864c;
    }

    public final org.acra.data.b e() {
        return (org.acra.data.b) this.f7865d.getValue();
    }

    public final void h(final String str, final String str2) {
        new Thread(new Runnable() { // from class: org.acra.dialog.c
            @Override // java.lang.Runnable
            public final void run() {
                d.i(this.f7859b, str, str2);
            }
        }).start();
    }
}
