package b.d;

import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: LruCache.java */
/* JADX INFO: loaded from: classes.dex */
public class e<K, V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final LinkedHashMap<K, V> f2662a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f2663b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f2664c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f2665d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f2666e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f2667f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f2668g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f2669h;

    public e(int i2) {
        if (i2 <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        this.f2664c = i2;
        this.f2662a = new LinkedHashMap<>(0, 0.75f, true);
    }

    private int e(K k, V v) {
        int iF = f(k, v);
        if (iF >= 0) {
            return iF;
        }
        throw new IllegalStateException("Negative size: " + k + "=" + v);
    }

    protected V a(K k) {
        return null;
    }

    protected void b(boolean z, K k, V v, V v2) {
    }

    public final V c(K k) {
        V vPut;
        Objects.requireNonNull(k, "key == null");
        synchronized (this) {
            V v = this.f2662a.get(k);
            if (v != null) {
                this.f2668g++;
                return v;
            }
            this.f2669h++;
            V vA = a(k);
            if (vA == null) {
                return null;
            }
            synchronized (this) {
                this.f2666e++;
                vPut = this.f2662a.put(k, vA);
                if (vPut != null) {
                    this.f2662a.put(k, vPut);
                } else {
                    this.f2663b += e(k, vA);
                }
            }
            if (vPut != null) {
                b(false, k, vA, vPut);
                return vPut;
            }
            g(this.f2664c);
            return vA;
        }
    }

    public final V d(K k, V v) {
        V vPut;
        if (k == null || v == null) {
            throw new NullPointerException("key == null || value == null");
        }
        synchronized (this) {
            this.f2665d++;
            this.f2663b += e(k, v);
            vPut = this.f2662a.put(k, v);
            if (vPut != null) {
                this.f2663b -= e(k, vPut);
            }
        }
        if (vPut != null) {
            b(false, k, vPut, v);
        }
        g(this.f2664c);
        return vPut;
    }

    protected int f(K k, V v) {
        return 1;
    }

    public void g(int i2) {
        K key;
        V value;
        while (true) {
            synchronized (this) {
                if (this.f2663b < 0 || (this.f2662a.isEmpty() && this.f2663b != 0)) {
                    break;
                }
                if (this.f2663b > i2 && !this.f2662a.isEmpty()) {
                    Map.Entry<K, V> next = this.f2662a.entrySet().iterator().next();
                    key = next.getKey();
                    value = next.getValue();
                    this.f2662a.remove(key);
                    this.f2663b -= e(key, value);
                    this.f2667f++;
                }
                return;
            }
            b(true, key, value, null);
        }
        throw new IllegalStateException(getClass().getName() + ".sizeOf() is reporting inconsistent results!");
    }

    public final synchronized String toString() {
        int i2;
        int i3;
        i2 = this.f2668g;
        i3 = this.f2669h + i2;
        return String.format(Locale.US, "LruCache[maxSize=%d,hits=%d,misses=%d,hitRate=%d%%]", Integer.valueOf(this.f2664c), Integer.valueOf(this.f2668g), Integer.valueOf(this.f2669h), Integer.valueOf(i3 != 0 ? (i2 * 100) / i3 : 0));
    }
}
