package androidx.core.graphics.drawable;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Shader;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Build;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import androidx.versionedparcelable.CustomVersionedParcelable;
import b.g.k.h;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public class IconCompat extends CustomVersionedParcelable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final PorterDuff.Mode f1206a = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1207b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Object f1208c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte[] f1209d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Parcelable f1210e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f1211f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f1212g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ColorStateList f1213h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    PorterDuff.Mode f1214i;
    public String j;
    public String k;

    static class a {
        static IconCompat a(Object obj) {
            h.f(obj);
            int iD = d(obj);
            if (iD == 2) {
                return IconCompat.g(null, c(obj), b(obj));
            }
            if (iD == 4) {
                return IconCompat.e(e(obj));
            }
            if (iD == 6) {
                return IconCompat.c(e(obj));
            }
            IconCompat iconCompat = new IconCompat(-1);
            iconCompat.f1208c = obj;
            return iconCompat;
        }

        static int b(Object obj) {
            if (Build.VERSION.SDK_INT >= 28) {
                return c.a(obj);
            }
            try {
                return ((Integer) obj.getClass().getMethod("getResId", new Class[0]).invoke(obj, new Object[0])).intValue();
            } catch (IllegalAccessException e2) {
                Log.e("IconCompat", "Unable to get icon resource", e2);
                return 0;
            } catch (NoSuchMethodException e3) {
                Log.e("IconCompat", "Unable to get icon resource", e3);
                return 0;
            } catch (InvocationTargetException e4) {
                Log.e("IconCompat", "Unable to get icon resource", e4);
                return 0;
            }
        }

        static String c(Object obj) {
            if (Build.VERSION.SDK_INT >= 28) {
                return c.b(obj);
            }
            try {
                return (String) obj.getClass().getMethod("getResPackage", new Class[0]).invoke(obj, new Object[0]);
            } catch (IllegalAccessException e2) {
                Log.e("IconCompat", "Unable to get icon package", e2);
                return null;
            } catch (NoSuchMethodException e3) {
                Log.e("IconCompat", "Unable to get icon package", e3);
                return null;
            } catch (InvocationTargetException e4) {
                Log.e("IconCompat", "Unable to get icon package", e4);
                return null;
            }
        }

        static int d(Object obj) {
            if (Build.VERSION.SDK_INT >= 28) {
                return c.c(obj);
            }
            try {
                return ((Integer) obj.getClass().getMethod("getType", new Class[0]).invoke(obj, new Object[0])).intValue();
            } catch (IllegalAccessException e2) {
                Log.e("IconCompat", "Unable to get icon type " + obj, e2);
                return -1;
            } catch (NoSuchMethodException e3) {
                Log.e("IconCompat", "Unable to get icon type " + obj, e3);
                return -1;
            } catch (InvocationTargetException e4) {
                Log.e("IconCompat", "Unable to get icon type " + obj, e4);
                return -1;
            }
        }

        static Uri e(Object obj) {
            if (Build.VERSION.SDK_INT >= 28) {
                return c.d(obj);
            }
            try {
                return (Uri) obj.getClass().getMethod("getUri", new Class[0]).invoke(obj, new Object[0]);
            } catch (IllegalAccessException e2) {
                Log.e("IconCompat", "Unable to get icon uri", e2);
                return null;
            } catch (NoSuchMethodException e3) {
                Log.e("IconCompat", "Unable to get icon uri", e3);
                return null;
            } catch (InvocationTargetException e4) {
                Log.e("IconCompat", "Unable to get icon uri", e4);
                return null;
            }
        }

        static Drawable f(Icon icon, Context context) {
            return icon.loadDrawable(context);
        }

        static Icon g(IconCompat iconCompat, Context context) {
            Icon iconCreateWithBitmap;
            switch (iconCompat.f1207b) {
                case -1:
                    return (Icon) iconCompat.f1208c;
                case 0:
                default:
                    throw new IllegalArgumentException("Unknown type");
                case 1:
                    iconCreateWithBitmap = Icon.createWithBitmap((Bitmap) iconCompat.f1208c);
                    break;
                case 2:
                    iconCreateWithBitmap = Icon.createWithResource(iconCompat.i(), iconCompat.f1211f);
                    break;
                case 3:
                    iconCreateWithBitmap = Icon.createWithData((byte[]) iconCompat.f1208c, iconCompat.f1211f, iconCompat.f1212g);
                    break;
                case 4:
                    iconCreateWithBitmap = Icon.createWithContentUri((String) iconCompat.f1208c);
                    break;
                case 5:
                    iconCreateWithBitmap = Build.VERSION.SDK_INT < 26 ? Icon.createWithBitmap(IconCompat.b((Bitmap) iconCompat.f1208c, false)) : b.b((Bitmap) iconCompat.f1208c);
                    break;
                case 6:
                    int i2 = Build.VERSION.SDK_INT;
                    if (i2 >= 30) {
                        iconCreateWithBitmap = d.a(iconCompat.j());
                    } else {
                        if (context == null) {
                            throw new IllegalArgumentException("Context is required to resolve the file uri of the icon: " + iconCompat.j());
                        }
                        InputStream inputStreamK = iconCompat.k(context);
                        if (inputStreamK == null) {
                            throw new IllegalStateException("Cannot load adaptive icon from uri: " + iconCompat.j());
                        }
                        if (i2 < 26) {
                            iconCreateWithBitmap = Icon.createWithBitmap(IconCompat.b(BitmapFactory.decodeStream(inputStreamK), false));
                        } else {
                            iconCreateWithBitmap = b.b(BitmapFactory.decodeStream(inputStreamK));
                        }
                    }
                    break;
            }
            ColorStateList colorStateList = iconCompat.f1213h;
            if (colorStateList != null) {
                iconCreateWithBitmap.setTintList(colorStateList);
            }
            PorterDuff.Mode mode = iconCompat.f1214i;
            if (mode != IconCompat.f1206a) {
                iconCreateWithBitmap.setTintMode(mode);
            }
            return iconCreateWithBitmap;
        }
    }

    static class b {
        static Drawable a(Drawable drawable, Drawable drawable2) {
            return new AdaptiveIconDrawable(drawable, drawable2);
        }

        static Icon b(Bitmap bitmap) {
            return Icon.createWithAdaptiveBitmap(bitmap);
        }
    }

    static class c {
        static int a(Object obj) {
            return ((Icon) obj).getResId();
        }

        static String b(Object obj) {
            return ((Icon) obj).getResPackage();
        }

        static int c(Object obj) {
            return ((Icon) obj).getType();
        }

        static Uri d(Object obj) {
            return ((Icon) obj).getUri();
        }
    }

    static class d {
        static Icon a(Uri uri) {
            return Icon.createWithAdaptiveBitmapContentUri(uri);
        }
    }

    public IconCompat() {
        this.f1207b = -1;
        this.f1209d = null;
        this.f1210e = null;
        this.f1211f = 0;
        this.f1212g = 0;
        this.f1213h = null;
        this.f1214i = f1206a;
        this.j = null;
    }

    public static IconCompat a(Icon icon) {
        return a.a(icon);
    }

    static Bitmap b(Bitmap bitmap, boolean z) {
        int iMin = (int) (Math.min(bitmap.getWidth(), bitmap.getHeight()) * 0.6666667f);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iMin, iMin, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint(3);
        float f2 = iMin;
        float f3 = 0.5f * f2;
        float f4 = 0.9166667f * f3;
        if (z) {
            float f5 = 0.010416667f * f2;
            paint.setColor(0);
            paint.setShadowLayer(f5, 0.0f, f2 * 0.020833334f, 1023410176);
            canvas.drawCircle(f3, f3, f4, paint);
            paint.setShadowLayer(f5, 0.0f, 0.0f, 503316480);
            canvas.drawCircle(f3, f3, f4, paint);
            paint.clearShadowLayer();
        }
        paint.setColor(-16777216);
        Shader.TileMode tileMode = Shader.TileMode.CLAMP;
        BitmapShader bitmapShader = new BitmapShader(bitmap, tileMode, tileMode);
        Matrix matrix = new Matrix();
        matrix.setTranslate((-(bitmap.getWidth() - iMin)) / 2.0f, (-(bitmap.getHeight() - iMin)) / 2.0f);
        bitmapShader.setLocalMatrix(matrix);
        paint.setShader(bitmapShader);
        canvas.drawCircle(f3, f3, f4, paint);
        canvas.setBitmap(null);
        return bitmapCreateBitmap;
    }

    public static IconCompat c(Uri uri) {
        b.g.k.c.c(uri);
        return d(uri.toString());
    }

    public static IconCompat d(String str) {
        b.g.k.c.c(str);
        IconCompat iconCompat = new IconCompat(6);
        iconCompat.f1208c = str;
        return iconCompat;
    }

    public static IconCompat e(Uri uri) {
        b.g.k.c.c(uri);
        return f(uri.toString());
    }

    public static IconCompat f(String str) {
        b.g.k.c.c(str);
        IconCompat iconCompat = new IconCompat(4);
        iconCompat.f1208c = str;
        return iconCompat;
    }

    public static IconCompat g(Resources resources, String str, int i2) {
        b.g.k.c.c(str);
        if (i2 == 0) {
            throw new IllegalArgumentException("Drawable resource ID must not be 0");
        }
        IconCompat iconCompat = new IconCompat(2);
        iconCompat.f1211f = i2;
        if (resources != null) {
            try {
                iconCompat.f1208c = resources.getResourceName(i2);
            } catch (Resources.NotFoundException unused) {
                throw new IllegalArgumentException("Icon resource cannot be found");
            }
        } else {
            iconCompat.f1208c = str;
        }
        iconCompat.k = str;
        return iconCompat;
    }

    private static String p(int i2) {
        switch (i2) {
            case 1:
                return "BITMAP";
            case 2:
                return "RESOURCE";
            case 3:
                return "DATA";
            case 4:
                return "URI";
            case 5:
                return "BITMAP_MASKABLE";
            case 6:
                return "URI_MASKABLE";
            default:
                return "UNKNOWN";
        }
    }

    public int h() {
        int i2 = this.f1207b;
        if (i2 == -1 && Build.VERSION.SDK_INT >= 23) {
            return a.b(this.f1208c);
        }
        if (i2 == 2) {
            return this.f1211f;
        }
        throw new IllegalStateException("called getResId() on " + this);
    }

    public String i() {
        int i2 = this.f1207b;
        if (i2 == -1 && Build.VERSION.SDK_INT >= 23) {
            return a.c(this.f1208c);
        }
        if (i2 == 2) {
            String str = this.k;
            return (str == null || TextUtils.isEmpty(str)) ? ((String) this.f1208c).split(":", -1)[0] : this.k;
        }
        throw new IllegalStateException("called getResPackage() on " + this);
    }

    public Uri j() {
        int i2 = this.f1207b;
        if (i2 == -1 && Build.VERSION.SDK_INT >= 23) {
            return a.e(this.f1208c);
        }
        if (i2 == 4 || i2 == 6) {
            return Uri.parse((String) this.f1208c);
        }
        throw new IllegalStateException("called getUri() on " + this);
    }

    public InputStream k(Context context) {
        Uri uriJ = j();
        String scheme = uriJ.getScheme();
        if ("content".equals(scheme) || "file".equals(scheme)) {
            try {
                return context.getContentResolver().openInputStream(uriJ);
            } catch (Exception e2) {
                Log.w("IconCompat", "Unable to load image from URI: " + uriJ, e2);
                return null;
            }
        }
        try {
            return new FileInputStream(new File((String) this.f1208c));
        } catch (FileNotFoundException e3) {
            Log.w("IconCompat", "Unable to load image from path: " + uriJ, e3);
            return null;
        }
    }

    public void l() {
        this.f1214i = PorterDuff.Mode.valueOf(this.j);
        switch (this.f1207b) {
            case -1:
                Parcelable parcelable = this.f1210e;
                if (parcelable == null) {
                    throw new IllegalArgumentException("Invalid icon");
                }
                this.f1208c = parcelable;
                return;
            case 0:
            default:
                return;
            case 1:
            case 5:
                Parcelable parcelable2 = this.f1210e;
                if (parcelable2 != null) {
                    this.f1208c = parcelable2;
                    return;
                }
                byte[] bArr = this.f1209d;
                this.f1208c = bArr;
                this.f1207b = 3;
                this.f1211f = 0;
                this.f1212g = bArr.length;
                return;
            case 2:
            case 4:
            case 6:
                String str = new String(this.f1209d, Charset.forName("UTF-16"));
                this.f1208c = str;
                if (this.f1207b == 2 && this.k == null) {
                    this.k = str.split(":", -1)[0];
                    return;
                }
                return;
            case 3:
                this.f1208c = this.f1209d;
                return;
        }
    }

    public void m(boolean z) {
        this.j = this.f1214i.name();
        switch (this.f1207b) {
            case -1:
                if (z) {
                    throw new IllegalArgumentException("Can't serialize Icon created with IconCompat#createFromIcon");
                }
                this.f1210e = (Parcelable) this.f1208c;
                return;
            case 0:
            default:
                return;
            case 1:
            case 5:
                if (!z) {
                    this.f1210e = (Parcelable) this.f1208c;
                    return;
                }
                Bitmap bitmap = (Bitmap) this.f1208c;
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                bitmap.compress(Bitmap.CompressFormat.PNG, 90, byteArrayOutputStream);
                this.f1209d = byteArrayOutputStream.toByteArray();
                return;
            case 2:
                this.f1209d = ((String) this.f1208c).getBytes(Charset.forName("UTF-16"));
                return;
            case 3:
                this.f1209d = (byte[]) this.f1208c;
                return;
            case 4:
            case 6:
                this.f1209d = this.f1208c.toString().getBytes(Charset.forName("UTF-16"));
                return;
        }
    }

    @Deprecated
    public Icon n() {
        return o(null);
    }

    public Icon o(Context context) {
        if (Build.VERSION.SDK_INT >= 23) {
            return a.g(this, context);
        }
        throw new UnsupportedOperationException("This method is only supported on API level 23+");
    }

    public String toString() {
        if (this.f1207b == -1) {
            return String.valueOf(this.f1208c);
        }
        StringBuilder sb = new StringBuilder("Icon(typ=");
        sb.append(p(this.f1207b));
        switch (this.f1207b) {
            case 1:
            case 5:
                sb.append(" size=");
                sb.append(((Bitmap) this.f1208c).getWidth());
                sb.append("x");
                sb.append(((Bitmap) this.f1208c).getHeight());
                break;
            case 2:
                sb.append(" pkg=");
                sb.append(this.k);
                sb.append(" id=");
                sb.append(String.format("0x%08x", Integer.valueOf(h())));
                break;
            case 3:
                sb.append(" len=");
                sb.append(this.f1211f);
                if (this.f1212g != 0) {
                    sb.append(" off=");
                    sb.append(this.f1212g);
                }
                break;
            case 4:
            case 6:
                sb.append(" uri=");
                sb.append(this.f1208c);
                break;
        }
        if (this.f1213h != null) {
            sb.append(" tint=");
            sb.append(this.f1213h);
        }
        if (this.f1214i != f1206a) {
            sb.append(" mode=");
            sb.append(this.f1214i);
        }
        sb.append(")");
        return sb.toString();
    }

    IconCompat(int i2) {
        this.f1207b = -1;
        this.f1209d = null;
        this.f1210e = null;
        this.f1211f = 0;
        this.f1212g = 0;
        this.f1213h = null;
        this.f1214i = f1206a;
        this.j = null;
        this.f1207b = i2;
    }
}
