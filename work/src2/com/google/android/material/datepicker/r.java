package com.google.android.material.datepicker;

import java.util.Calendar;
import java.util.TimeZone;

/* JADX INFO: compiled from: TimeSource.java */
/* JADX INFO: loaded from: classes.dex */
class r {
    private static final r f6708a = new r(null, null);
    private final Long f6709b;
    private final TimeZone f6710c;

    private r(Long l, TimeZone timeZone) {
        this.f6709b = l;
        this.f6710c = timeZone;
    }

    static r c() {
        return f6708a;
    }

    Calendar a() {
        return b(this.f6710c);
    }

    Calendar b(TimeZone timeZone) {
        Calendar calendar = timeZone == null ? Calendar.getInstance() : Calendar.getInstance(timeZone);
        Long l = this.f6709b;
        if (l != null) {
            calendar.setTimeInMillis(l.longValue());
        }
        return calendar;
    }
}
