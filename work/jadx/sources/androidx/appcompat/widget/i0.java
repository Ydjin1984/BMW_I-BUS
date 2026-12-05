package androidx.appcompat.widget;

import android.R;
import android.graphics.Insets;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableContainer;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.ScaleDrawable;
import android.os.Build;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: DrawableUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int[] f690a = {R.attr.state_checked};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f691b = new int[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Rect f692c = new Rect();

    /* JADX INFO: compiled from: DrawableUtils.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final boolean f693a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final Method f694b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final Field f695c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final Field f696d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private static final Field f697e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private static final Field f698f;

        /* JADX WARN: Code duplicated, block: B:25:0x004b  */
        /* JADX WARN: Code duplicated, block: B:26:0x0058  */
        static {
            Method method;
            Field field;
            Field field2;
            Field field3;
            Field field4;
            boolean z;
            try {
                Class<?> cls = Class.forName("android.graphics.Insets");
                method = Drawable.class.getMethod("getOpticalInsets", new Class[0]);
                try {
                    field = cls.getField("left");
                    try {
                        field2 = cls.getField("top");
                        try {
                            field3 = cls.getField("right");
                            try {
                                field4 = cls.getField("bottom");
                                z = true;
                            } catch (ClassNotFoundException | NoSuchFieldException | NoSuchMethodException unused) {
                                field4 = null;
                                z = false;
                            }
                        } catch (ClassNotFoundException | NoSuchFieldException | NoSuchMethodException unused2) {
                            field3 = null;
                        }
                    } catch (ClassNotFoundException unused3) {
                        field2 = null;
                        field3 = field2;
                        field4 = null;
                        z = false;
                        if (z) {
                            f694b = method;
                            f695c = field;
                            f696d = field2;
                            f697e = field3;
                            f698f = field4;
                            f693a = true;
                            return;
                        }
                        f694b = null;
                        f695c = null;
                        f696d = null;
                        f697e = null;
                        f698f = null;
                        f693a = false;
                    } catch (NoSuchFieldException unused4) {
                        field2 = null;
                        field3 = field2;
                        field4 = null;
                        z = false;
                        if (z) {
                            f694b = method;
                            f695c = field;
                            f696d = field2;
                            f697e = field3;
                            f698f = field4;
                            f693a = true;
                            return;
                        }
                        f694b = null;
                        f695c = null;
                        f696d = null;
                        f697e = null;
                        f698f = null;
                        f693a = false;
                    } catch (NoSuchMethodException unused5) {
                        field2 = null;
                        field3 = field2;
                        field4 = null;
                        z = false;
                        if (z) {
                            f694b = method;
                            f695c = field;
                            f696d = field2;
                            f697e = field3;
                            f698f = field4;
                            f693a = true;
                            return;
                        }
                        f694b = null;
                        f695c = null;
                        f696d = null;
                        f697e = null;
                        f698f = null;
                        f693a = false;
                    }
                } catch (ClassNotFoundException unused6) {
                    field = null;
                    field2 = field;
                    field3 = field2;
                    field4 = null;
                    z = false;
                    if (z) {
                        f694b = method;
                        f695c = field;
                        f696d = field2;
                        f697e = field3;
                        f698f = field4;
                        f693a = true;
                        return;
                    }
                    f694b = null;
                    f695c = null;
                    f696d = null;
                    f697e = null;
                    f698f = null;
                    f693a = false;
                } catch (NoSuchFieldException unused7) {
                    field = null;
                    field2 = field;
                    field3 = field2;
                    field4 = null;
                    z = false;
                    if (z) {
                        f694b = method;
                        f695c = field;
                        f696d = field2;
                        f697e = field3;
                        f698f = field4;
                        f693a = true;
                        return;
                    }
                    f694b = null;
                    f695c = null;
                    f696d = null;
                    f697e = null;
                    f698f = null;
                    f693a = false;
                } catch (NoSuchMethodException unused8) {
                    field = null;
                    field2 = field;
                    field3 = field2;
                    field4 = null;
                    z = false;
                    if (z) {
                        f694b = method;
                        f695c = field;
                        f696d = field2;
                        f697e = field3;
                        f698f = field4;
                        f693a = true;
                        return;
                    }
                    f694b = null;
                    f695c = null;
                    f696d = null;
                    f697e = null;
                    f698f = null;
                    f693a = false;
                }
            } catch (ClassNotFoundException unused9) {
                method = null;
                field = null;
            } catch (NoSuchFieldException unused10) {
                method = null;
                field = null;
            } catch (NoSuchMethodException unused11) {
                method = null;
                field = null;
            }
            if (z) {
                f694b = method;
                f695c = field;
                f696d = field2;
                f697e = field3;
                f698f = field4;
                f693a = true;
                return;
            }
            f694b = null;
            f695c = null;
            f696d = null;
            f697e = null;
            f698f = null;
            f693a = false;
        }

        static Rect a(Drawable drawable) {
            if (Build.VERSION.SDK_INT < 29 && f693a) {
                try {
                    Object objInvoke = f694b.invoke(drawable, new Object[0]);
                    if (objInvoke != null) {
                        return new Rect(f695c.getInt(objInvoke), f696d.getInt(objInvoke), f697e.getInt(objInvoke), f698f.getInt(objInvoke));
                    }
                } catch (IllegalAccessException | InvocationTargetException unused) {
                }
            }
            return i0.f692c;
        }
    }

    /* JADX INFO: compiled from: DrawableUtils.java */
    static class b {
        static Insets a(Drawable drawable) {
            return drawable.getOpticalInsets();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static boolean a(Drawable drawable) {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 < 15 && (drawable instanceof InsetDrawable)) {
            return false;
        }
        if (i2 < 15 && (drawable instanceof GradientDrawable)) {
            return false;
        }
        if (i2 < 17 && (drawable instanceof LayerDrawable)) {
            return false;
        }
        if (!(drawable instanceof DrawableContainer)) {
            if (drawable instanceof androidx.core.graphics.drawable.c) {
                return a(((androidx.core.graphics.drawable.c) drawable).a());
            }
            if (drawable instanceof b.a.l.a.c) {
                return a(((b.a.l.a.c) drawable).a());
            }
            if (drawable instanceof ScaleDrawable) {
                return a(((ScaleDrawable) drawable).getDrawable());
            }
            return true;
        }
        Drawable.ConstantState constantState = drawable.getConstantState();
        if (!(constantState instanceof DrawableContainer.DrawableContainerState)) {
            return true;
        }
        for (Drawable drawable2 : ((DrawableContainer.DrawableContainerState) constantState).getChildren()) {
            if (!a(drawable2)) {
                return false;
            }
        }
        return true;
    }

    static void b(Drawable drawable) {
        String name = drawable.getClass().getName();
        int i2 = Build.VERSION.SDK_INT;
        if (i2 == 21 && "android.graphics.drawable.VectorDrawable".equals(name)) {
            c(drawable);
        } else {
            if (i2 < 29 || i2 >= 31 || !"android.graphics.drawable.ColorStateListDrawable".equals(name)) {
                return;
            }
            c(drawable);
        }
    }

    private static void c(Drawable drawable) {
        int[] state = drawable.getState();
        if (state == null || state.length == 0) {
            drawable.setState(f690a);
        } else {
            drawable.setState(f691b);
        }
        drawable.setState(state);
    }

    public static Rect d(Drawable drawable) {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 < 29) {
            return i2 >= 18 ? a.a(androidx.core.graphics.drawable.a.q(drawable)) : f692c;
        }
        Insets insetsA = b.a(drawable);
        return new Rect(insetsA.left, insetsA.top, insetsA.right, insetsA.bottom);
    }

    public static PorterDuff.Mode e(int i2, PorterDuff.Mode mode) {
        if (i2 == 3) {
            return PorterDuff.Mode.SRC_OVER;
        }
        if (i2 == 5) {
            return PorterDuff.Mode.SRC_IN;
        }
        if (i2 == 9) {
            return PorterDuff.Mode.SRC_ATOP;
        }
        switch (i2) {
            case 14:
                return PorterDuff.Mode.MULTIPLY;
            case 15:
                return PorterDuff.Mode.SCREEN;
            case 16:
                return PorterDuff.Mode.ADD;
            default:
                return mode;
        }
    }
}
