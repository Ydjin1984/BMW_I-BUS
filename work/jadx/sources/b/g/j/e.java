package b.g.j;

import java.util.Locale;

/* JADX INFO: compiled from: TextDirectionHeuristicsCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b.g.j.d f3122a = new C0054e(null, false);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b.g.j.d f3123b = new C0054e(null, true);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b.g.j.d f3124c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b.g.j.d f3125d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b.g.j.d f3126e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b.g.j.d f3127f;

    /* JADX INFO: compiled from: TextDirectionHeuristicsCompat.java */
    private static class a implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final a f3128a = new a(true);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final boolean f3129b;

        private a(boolean z) {
            this.f3129b = z;
        }

        @Override // b.g.j.e.c
        public int a(CharSequence charSequence, int i2, int i3) {
            int i4 = i3 + i2;
            boolean z = false;
            while (i2 < i4) {
                int iA = e.a(Character.getDirectionality(charSequence.charAt(i2)));
                if (iA != 0) {
                    if (iA != 1) {
                        continue;
                    } else if (!this.f3129b) {
                        return 1;
                    }
                    i2++;
                } else if (this.f3129b) {
                    return 0;
                }
                z = true;
                i2++;
            }
            if (z) {
                return this.f3129b ? 1 : 0;
            }
            return 2;
        }
    }

    /* JADX INFO: compiled from: TextDirectionHeuristicsCompat.java */
    private static class b implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final b f3130a = new b();

        private b() {
        }

        @Override // b.g.j.e.c
        public int a(CharSequence charSequence, int i2, int i3) {
            int i4 = i3 + i2;
            int iB = 2;
            while (i2 < i4 && iB == 2) {
                iB = e.b(Character.getDirectionality(charSequence.charAt(i2)));
                i2++;
            }
            return iB;
        }
    }

    /* JADX INFO: compiled from: TextDirectionHeuristicsCompat.java */
    private interface c {
        int a(CharSequence charSequence, int i2, int i3);
    }

    /* JADX INFO: compiled from: TextDirectionHeuristicsCompat.java */
    private static abstract class d implements b.g.j.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final c f3131a;

        d(c cVar) {
            this.f3131a = cVar;
        }

        private boolean c(CharSequence charSequence, int i2, int i3) {
            int iA = this.f3131a.a(charSequence, i2, i3);
            if (iA == 0) {
                return true;
            }
            if (iA != 1) {
                return b();
            }
            return false;
        }

        @Override // b.g.j.d
        public boolean a(CharSequence charSequence, int i2, int i3) {
            if (charSequence == null || i2 < 0 || i3 < 0 || charSequence.length() - i3 < i2) {
                throw new IllegalArgumentException();
            }
            return this.f3131a == null ? b() : c(charSequence, i2, i3);
        }

        protected abstract boolean b();
    }

    /* JADX INFO: renamed from: b.g.j.e$e, reason: collision with other inner class name */
    /* JADX INFO: compiled from: TextDirectionHeuristicsCompat.java */
    private static class C0054e extends d {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final boolean f3132b;

        C0054e(c cVar, boolean z) {
            super(cVar);
            this.f3132b = z;
        }

        @Override // b.g.j.e.d
        protected boolean b() {
            return this.f3132b;
        }
    }

    /* JADX INFO: compiled from: TextDirectionHeuristicsCompat.java */
    private static class f extends d {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final f f3133b = new f();

        f() {
            super(null);
        }

        @Override // b.g.j.e.d
        protected boolean b() {
            return b.g.j.f.b(Locale.getDefault()) == 1;
        }
    }

    static {
        b bVar = b.f3130a;
        f3124c = new C0054e(bVar, false);
        f3125d = new C0054e(bVar, true);
        f3126e = new C0054e(a.f3128a, false);
        f3127f = f.f3133b;
    }

    static int a(int i2) {
        if (i2 != 0) {
            return (i2 == 1 || i2 == 2) ? 0 : 2;
        }
        return 1;
    }

    static int b(int i2) {
        if (i2 != 0) {
            if (i2 == 1 || i2 == 2) {
                return 0;
            }
            switch (i2) {
                case 14:
                case 15:
                    break;
                case 16:
                case 17:
                    return 0;
                default:
                    return 2;
            }
        }
        return 1;
    }
}
