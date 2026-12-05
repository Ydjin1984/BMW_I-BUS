package androidx.navigation;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: ActivityNavigator.java */
/* JADX INFO: loaded from: classes.dex */
@r.b("activity")
public class a extends r<C0031a> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f1801a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Activity f1802b;

    /* JADX INFO: renamed from: androidx.navigation.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ActivityNavigator.java */
    public static class C0031a extends j {
        private Intent k;
        private String l;

        public C0031a(r<? extends C0031a> rVar) {
            super(rVar);
        }

        public final C0031a A(String str) {
            if (this.k == null) {
                this.k = new Intent();
            }
            this.k.setPackage(str);
            return this;
        }

        @Override // androidx.navigation.j
        public void m(Context context, AttributeSet attributeSet) {
            super.m(context, attributeSet);
            TypedArray typedArrayObtainAttributes = context.getResources().obtainAttributes(attributeSet, u.f1917a);
            String string = typedArrayObtainAttributes.getString(u.f1922f);
            if (string != null) {
                string = string.replace("${applicationId}", context.getPackageName());
            }
            A(string);
            String string2 = typedArrayObtainAttributes.getString(u.f1918b);
            if (string2 != null) {
                if (string2.charAt(0) == '.') {
                    string2 = context.getPackageName() + string2;
                }
                x(new ComponentName(context, string2));
            }
            w(typedArrayObtainAttributes.getString(u.f1919c));
            String string3 = typedArrayObtainAttributes.getString(u.f1920d);
            if (string3 != null) {
                y(Uri.parse(string3));
            }
            z(typedArrayObtainAttributes.getString(u.f1921e));
            typedArrayObtainAttributes.recycle();
        }

        @Override // androidx.navigation.j
        boolean r() {
            return false;
        }

        public final String s() {
            Intent intent = this.k;
            if (intent == null) {
                return null;
            }
            return intent.getAction();
        }

        public final ComponentName t() {
            Intent intent = this.k;
            if (intent == null) {
                return null;
            }
            return intent.getComponent();
        }

        @Override // androidx.navigation.j
        public String toString() {
            ComponentName componentNameT = t();
            StringBuilder sb = new StringBuilder();
            sb.append(super.toString());
            if (componentNameT != null) {
                sb.append(" class=");
                sb.append(componentNameT.getClassName());
            } else {
                String strS = s();
                if (strS != null) {
                    sb.append(" action=");
                    sb.append(strS);
                }
            }
            return sb.toString();
        }

        public final String u() {
            return this.l;
        }

        public final Intent v() {
            return this.k;
        }

        public final C0031a w(String str) {
            if (this.k == null) {
                this.k = new Intent();
            }
            this.k.setAction(str);
            return this;
        }

        public final C0031a x(ComponentName componentName) {
            if (this.k == null) {
                this.k = new Intent();
            }
            this.k.setComponent(componentName);
            return this;
        }

        public final C0031a y(Uri uri) {
            if (this.k == null) {
                this.k = new Intent();
            }
            this.k.setData(uri);
            return this;
        }

        public final C0031a z(String str) {
            this.l = str;
            return this;
        }
    }

    /* JADX INFO: compiled from: ActivityNavigator.java */
    public static final class b implements r.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int f1803a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final androidx.core.app.c f1804b;

        public androidx.core.app.c a() {
            return this.f1804b;
        }

        public int b() {
            return this.f1803a;
        }
    }

    public a(Context context) {
        this.f1801a = context;
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) {
                this.f1802b = (Activity) context;
                return;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
    }

    @Override // androidx.navigation.r
    public boolean e() {
        Activity activity = this.f1802b;
        if (activity == null) {
            return false;
        }
        activity.finish();
        return true;
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public C0031a a() {
        return new C0031a(this);
    }

    final Context g() {
        return this.f1801a;
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public j b(C0031a c0031a, Bundle bundle, o oVar, r.a aVar) {
        Intent intent;
        int intExtra;
        if (c0031a.v() == null) {
            throw new IllegalStateException("Destination " + c0031a.i() + " does not have an Intent set.");
        }
        Intent intent2 = new Intent(c0031a.v());
        if (bundle != null) {
            intent2.putExtras(bundle);
            String strU = c0031a.u();
            if (!TextUtils.isEmpty(strU)) {
                StringBuffer stringBuffer = new StringBuffer();
                Matcher matcher = Pattern.compile("\\{(.+?)\\}").matcher(strU);
                while (matcher.find()) {
                    String strGroup = matcher.group(1);
                    if (!bundle.containsKey(strGroup)) {
                        throw new IllegalArgumentException("Could not find " + strGroup + " in " + bundle + " to fill data pattern " + strU);
                    }
                    matcher.appendReplacement(stringBuffer, "");
                    stringBuffer.append(Uri.encode(bundle.get(strGroup).toString()));
                }
                matcher.appendTail(stringBuffer);
                intent2.setData(Uri.parse(stringBuffer.toString()));
            }
        }
        boolean z = aVar instanceof b;
        if (z) {
            intent2.addFlags(((b) aVar).b());
        }
        if (!(this.f1801a instanceof Activity)) {
            intent2.addFlags(268435456);
        }
        if (oVar != null && oVar.g()) {
            intent2.addFlags(536870912);
        }
        Activity activity = this.f1802b;
        if (activity != null && (intent = activity.getIntent()) != null && (intExtra = intent.getIntExtra("android-support-navigation:ActivityNavigator:current", 0)) != 0) {
            intent2.putExtra("android-support-navigation:ActivityNavigator:source", intExtra);
        }
        intent2.putExtra("android-support-navigation:ActivityNavigator:current", c0031a.i());
        Resources resources = g().getResources();
        if (oVar != null) {
            int iC = oVar.c();
            int iD = oVar.d();
            if ((iC <= 0 || !resources.getResourceTypeName(iC).equals("animator")) && (iD <= 0 || !resources.getResourceTypeName(iD).equals("animator"))) {
                intent2.putExtra("android-support-navigation:ActivityNavigator:popEnterAnim", iC);
                intent2.putExtra("android-support-navigation:ActivityNavigator:popExitAnim", iD);
            } else {
                Log.w("ActivityNavigator", "Activity destinations do not support Animator resource. Ignoring popEnter resource " + resources.getResourceName(iC) + " and popExit resource " + resources.getResourceName(iD) + "when launching " + c0031a);
            }
        }
        if (z && ((b) aVar).a() != null) {
            throw null;
        }
        this.f1801a.startActivity(intent2);
        if (oVar != null && this.f1802b != null) {
            int iA = oVar.a();
            int iB = oVar.b();
            if ((iA > 0 && resources.getResourceTypeName(iA).equals("animator")) || (iB > 0 && resources.getResourceTypeName(iB).equals("animator"))) {
                Log.w("ActivityNavigator", "Activity destinations do not support Animator resource. Ignoring enter resource " + resources.getResourceName(iA) + " and exit resource " + resources.getResourceName(iB) + "when launching " + c0031a);
            } else if (iA >= 0 || iB >= 0) {
                this.f1802b.overridePendingTransition(Math.max(iA, 0), Math.max(iB, 0));
            }
        }
        return null;
    }
}
