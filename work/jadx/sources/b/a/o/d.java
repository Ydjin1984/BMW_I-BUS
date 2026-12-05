package b.a.o;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.AssetManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.view.LayoutInflater;

/* JADX INFO: compiled from: ContextThemeWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends ContextWrapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f2558a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Resources.Theme f2559b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private LayoutInflater f2560c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Configuration f2561d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Resources f2562e;

    public d() {
        super(null);
    }

    private Resources b() {
        if (this.f2562e == null) {
            Configuration configuration = this.f2561d;
            if (configuration == null) {
                this.f2562e = super.getResources();
            } else if (Build.VERSION.SDK_INT >= 17) {
                this.f2562e = createConfigurationContext(configuration).getResources();
            } else {
                Resources resources = super.getResources();
                Configuration configuration2 = new Configuration(resources.getConfiguration());
                configuration2.updateFrom(this.f2561d);
                this.f2562e = new Resources(resources.getAssets(), resources.getDisplayMetrics(), configuration2);
            }
        }
        return this.f2562e;
    }

    private void d() {
        boolean z = this.f2559b == null;
        if (z) {
            this.f2559b = getResources().newTheme();
            Resources.Theme theme = getBaseContext().getTheme();
            if (theme != null) {
                this.f2559b.setTo(theme);
            }
        }
        e(this.f2559b, this.f2558a, z);
    }

    public void a(Configuration configuration) {
        if (this.f2562e != null) {
            throw new IllegalStateException("getResources() or getAssets() has already been called");
        }
        if (this.f2561d != null) {
            throw new IllegalStateException("Override configuration has already been set");
        }
        this.f2561d = new Configuration(configuration);
    }

    @Override // android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
    }

    public int c() {
        return this.f2558a;
    }

    protected void e(Resources.Theme theme, int i2, boolean z) {
        theme.applyStyle(i2, true);
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public AssetManager getAssets() {
        return getResources().getAssets();
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public Resources getResources() {
        return b();
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public Object getSystemService(String str) {
        if (!"layout_inflater".equals(str)) {
            return getBaseContext().getSystemService(str);
        }
        if (this.f2560c == null) {
            this.f2560c = LayoutInflater.from(getBaseContext()).cloneInContext(this);
        }
        return this.f2560c;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public Resources.Theme getTheme() {
        Resources.Theme theme = this.f2559b;
        if (theme != null) {
            return theme;
        }
        if (this.f2558a == 0) {
            this.f2558a = b.a.i.f2498e;
        }
        d();
        return this.f2559b;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public void setTheme(int i2) {
        if (this.f2558a != i2) {
            this.f2558a = i2;
            d();
        }
    }

    public d(Context context, int i2) {
        super(context);
        this.f2558a = i2;
    }

    public d(Context context, Resources.Theme theme) {
        super(context);
        this.f2559b = theme;
    }
}
