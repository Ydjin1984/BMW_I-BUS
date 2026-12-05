package i.b.c;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: compiled from: AlgorithmConstraints.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c f7585a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f7586b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c f7587c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final b f7588d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Set<String> f7589e;

    /* JADX INFO: compiled from: AlgorithmConstraints.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f7590a;

        static {
            int[] iArr = new int[b.values().length];
            f7590a = iArr;
            try {
                iArr[b.WHITELIST.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f7590a[b.BLACKLIST.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    /* JADX INFO: compiled from: AlgorithmConstraints.java */
    public enum b {
        WHITELIST,
        BLACKLIST
    }

    static {
        b bVar = b.BLACKLIST;
        f7585a = new c(bVar, new String[0]);
        f7586b = new c(bVar, "none");
        f7587c = new c(b.WHITELIST, "none");
    }

    public c(b bVar, String... strArr) {
        Objects.requireNonNull(bVar, "ConstraintType cannot be null");
        this.f7588d = bVar;
        this.f7589e = new HashSet(Arrays.asList(strArr));
    }

    public void a(String str) throws i.b.j.f {
        int i2 = a.f7590a[this.f7588d.ordinal()];
        if (i2 == 1) {
            if (this.f7589e.contains(str)) {
                return;
            }
            throw new i.b.j.f("'" + str + "' is not a whitelisted algorithm.");
        }
        if (i2 == 2 && this.f7589e.contains(str)) {
            throw new i.b.j.f("'" + str + "' is a blacklisted algorithm.");
        }
    }
}
