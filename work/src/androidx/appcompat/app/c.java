package androidx.appcompat.app;

import android.R;
import android.app.ActionBar;
import android.app.Activity;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: ActionBarDrawerToggleHoneycomb.java */
/* JADX INFO: loaded from: classes.dex */
class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int[] f209a = {R.attr.homeAsUpIndicator};

    /* JADX INFO: compiled from: ActionBarDrawerToggleHoneycomb.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Method f210a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Method f211b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ImageView f212c;

        a(Activity activity) {
            try {
                this.f210a = ActionBar.class.getDeclaredMethod("setHomeAsUpIndicator", Drawable.class);
                this.f211b = ActionBar.class.getDeclaredMethod("setHomeActionContentDescription", Integer.TYPE);
            } catch (NoSuchMethodException unused) {
                View viewFindViewById = activity.findViewById(R.id.home);
                if (viewFindViewById == null) {
                    return;
                }
                ViewGroup viewGroup = (ViewGroup) viewFindViewById.getParent();
                if (viewGroup.getChildCount() != 2) {
                    return;
                }
                View childAt = viewGroup.getChildAt(0);
                childAt = childAt.getId() == 16908332 ? viewGroup.getChildAt(1) : childAt;
                if (childAt instanceof ImageView) {
                    this.f212c = (ImageView) childAt;
                }
            }
        }
    }

    public static Drawable a(Activity activity) {
        TypedArray typedArrayObtainStyledAttributes = activity.obtainStyledAttributes(f209a);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(0);
        typedArrayObtainStyledAttributes.recycle();
        return drawable;
    }

    public static a b(a aVar, Activity activity, int i2) {
        if (aVar == null) {
            aVar = new a(activity);
        }
        if (aVar.f210a != null) {
            try {
                ActionBar actionBar = activity.getActionBar();
                aVar.f211b.invoke(actionBar, Integer.valueOf(i2));
                if (Build.VERSION.SDK_INT <= 19) {
                    actionBar.setSubtitle(actionBar.getSubtitle());
                }
            } catch (Exception e2) {
                Log.w("ActionBarDrawerToggleHC", "Couldn't set content description via JB-MR2 API", e2);
            }
        }
        return aVar;
    }

    public static a c(Activity activity, Drawable drawable, int i2) {
        a aVar = new a(activity);
        if (aVar.f210a != null) {
            try {
                ActionBar actionBar = activity.getActionBar();
                aVar.f210a.invoke(actionBar, drawable);
                aVar.f211b.invoke(actionBar, Integer.valueOf(i2));
            } catch (Exception e2) {
                Log.w("ActionBarDrawerToggleHC", "Couldn't set home-as-up indicator via JB-MR2 API", e2);
            }
        } else {
            ImageView imageView = aVar.f212c;
            if (imageView != null) {
                imageView.setImageDrawable(drawable);
            } else {
                Log.w("ActionBarDrawerToggleHC", "Couldn't set home-as-up indicator");
            }
        }
        return aVar;
    }
}
