package androidx.test.internal.util;

import androidx.test.internal.platform.ServiceLoaderWrapper;
import androidx.test.internal.platform.ThreadChecker;
import java.util.List;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class Checks {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final ThreadChecker f2389a;

    static {
        List listA = ServiceLoaderWrapper.a(ThreadChecker.class);
        if (listA.isEmpty()) {
            f2389a = new ThreadChecker() { // from class: androidx.test.internal.util.Checks.1
            };
        } else {
            if (listA.size() != 1) {
                throw new IllegalStateException(String.format("Found more than one %s implementations.", ThreadChecker.class.getName()));
            }
            f2389a = (ThreadChecker) listA.get(0);
        }
    }

    public static <T> T a(T t) {
        Objects.requireNonNull(t);
        return t;
    }
}
