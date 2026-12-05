package org.acra.file;

import e.t.d.i;
import e.y.o;
import e.y.p;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: compiled from: CrashReportFileNameParser.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b {
    public final Calendar a(String str) {
        i.f(str, "reportFileName");
        String strH = o.h(o.h(str, ".stacktrace", "", false, 4, null), org.acra.b.f7695b, "", false, 4, null);
        Calendar calendar = Calendar.getInstance();
        try {
            Date date = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSSZZZZZ", Locale.ENGLISH).parse(strH);
            i.c(date);
            calendar.setTime(date);
        } catch (ParseException unused) {
        }
        i.e(calendar, "calendar");
        return calendar;
    }

    public final boolean b(String str) {
        i.f(str, "reportFileName");
        return p.m(str, org.acra.b.f7695b, false, 2, null);
    }
}
