package i.b.b.b.a.f;

/* JADX INFO: compiled from: Yytoken.java */
/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f7582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f7583b;

    public e(int i2, Object obj) {
        this.f7582a = 0;
        this.f7583b = null;
        this.f7582a = i2;
        this.f7583b = obj;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        switch (this.f7582a) {
            case -1:
                sb.append("END OF FILE");
                break;
            case 0:
                sb.append("VALUE(");
                sb.append(this.f7583b);
                sb.append(")");
                break;
            case 1:
                sb.append("LEFT BRACE({)");
                break;
            case 2:
                sb.append("RIGHT BRACE(})");
                break;
            case 3:
                sb.append("LEFT SQUARE([)");
                break;
            case 4:
                sb.append("RIGHT SQUARE(])");
                break;
            case 5:
                sb.append("COMMA(,)");
                break;
            case 6:
                sb.append("COLON(:)");
                break;
        }
        return sb.toString();
    }
}
