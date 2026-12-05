package i.b.b.b.a.f;

/* JADX INFO: compiled from: ParseException.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends Exception {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7570b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Object f7571c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7572d;

    public c(int i2, int i3, Object obj) {
        this.f7572d = i2;
        this.f7570b = i3;
        this.f7571c = obj;
    }

    @Override // java.lang.Throwable
    public String getMessage() {
        StringBuilder sb = new StringBuilder();
        int i2 = this.f7570b;
        if (i2 == 0) {
            sb.append("Unexpected character (");
            sb.append(this.f7571c);
            sb.append(") at position ");
            sb.append(this.f7572d);
            sb.append(".");
        } else if (i2 == 1) {
            sb.append("Unexpected token ");
            sb.append(this.f7571c);
            sb.append(" at position ");
            sb.append(this.f7572d);
            sb.append(".");
        } else if (i2 != 2) {
            sb.append("Unknown error at position ");
            sb.append(this.f7572d);
            sb.append(".");
        } else {
            sb.append("Unexpected exception at position ");
            sb.append(this.f7572d);
            sb.append(": ");
            sb.append(this.f7571c);
        }
        return sb.toString();
    }
}
