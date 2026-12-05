package e.y;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: compiled from: Strings.kt */
/* JADX INFO: loaded from: classes.dex */
final class d implements e.x.b<e.v.c> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final CharSequence f7323a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f7324b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f7325c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final e.t.c.p<CharSequence, Integer, e.i<Integer, Integer>> f7326d;

    /* JADX INFO: compiled from: Strings.kt */
    public static final class a implements Iterator<e.v.c> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f7327b = -1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f7328c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f7329d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private e.v.c f7330e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private int f7331f;

        a() {
            int iC = e.v.f.c(d.this.f7324b, 0, d.this.f7323a.length());
            this.f7328c = iC;
            this.f7329d = iC;
        }

        /* JADX WARN: Code duplicated, block: B:11:0x0031 A[ADDED_TO_REGION, REMOVE] */
        /* JADX WARN: Code duplicated, block: B:17:0x0098  */
        /* JADX WARN: Code duplicated, block: B:9:0x0023  */
        private final void a() {
            e.i iVar;
            if (this.f7329d < 0) {
                this.f7327b = 0;
                this.f7330e = null;
                return;
            }
            if (d.this.f7325c > 0) {
                int i2 = this.f7331f + 1;
                this.f7331f = i2;
                if (i2 >= d.this.f7325c) {
                    this.f7330e = new e.v.c(this.f7328c, p.o(d.this.f7323a));
                    this.f7329d = -1;
                } else if (this.f7329d > d.this.f7323a.length() && (iVar = (e.i) d.this.f7326d.c(d.this.f7323a, Integer.valueOf(this.f7329d))) != null) {
                    int iIntValue = ((Number) iVar.a()).intValue();
                    int iIntValue2 = ((Number) iVar.c()).intValue();
                    this.f7330e = e.v.f.e(this.f7328c, iIntValue);
                    int i3 = iIntValue + iIntValue2;
                    this.f7328c = i3;
                    this.f7329d = i3 + (iIntValue2 == 0 ? 1 : 0);
                } else {
                    this.f7330e = new e.v.c(this.f7328c, p.o(d.this.f7323a));
                    this.f7329d = -1;
                }
            } else if (this.f7329d > d.this.f7323a.length()) {
                this.f7330e = new e.v.c(this.f7328c, p.o(d.this.f7323a));
                this.f7329d = -1;
            } else {
                int iIntValue3 = ((Number) iVar.a()).intValue();
                int iIntValue4 = ((Number) iVar.c()).intValue();
                this.f7330e = e.v.f.e(this.f7328c, iIntValue3);
                int i4 = iIntValue3 + iIntValue4;
                this.f7328c = i4;
                this.f7329d = i4 + (iIntValue4 == 0 ? 1 : 0);
            }
            this.f7327b = 1;
        }

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public e.v.c next() {
            if (this.f7327b == -1) {
                a();
            }
            if (this.f7327b == 0) {
                throw new NoSuchElementException();
            }
            e.v.c cVar = this.f7330e;
            e.t.d.i.d(cVar, "null cannot be cast to non-null type kotlin.ranges.IntRange");
            this.f7330e = null;
            this.f7327b = -1;
            return cVar;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.f7327b == -1) {
                a();
            }
            return this.f7327b == 1;
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public d(CharSequence charSequence, int i2, int i3, e.t.c.p<? super CharSequence, ? super Integer, e.i<Integer, Integer>> pVar) {
        e.t.d.i.f(charSequence, "input");
        e.t.d.i.f(pVar, "getNextMatch");
        this.f7323a = charSequence;
        this.f7324b = i2;
        this.f7325c = i3;
        this.f7326d = pVar;
    }

    @Override // e.x.b
    public Iterator<e.v.c> iterator() {
        return new a();
    }
}
