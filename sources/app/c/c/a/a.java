package c.c.a;

import java.util.Calendar;
import java.util.TimeZone;

/* JADX INFO: compiled from: SunriseSunsetCalculator.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private c.c.a.d.a f4228a;
    private c.c.a.c.a f4229b;

    public a(c.c.a.d.a aVar, TimeZone timeZone) {
        this.f4228a = aVar;
        this.f4229b = new c.c.a.c.a(aVar, timeZone);
    }

    public String a(Calendar calendar) {
        return this.f4229b.c(b.f4233d, calendar);
    }

    public String b(Calendar calendar) {
        return this.f4229b.d(b.f4233d, calendar);
    }
}
