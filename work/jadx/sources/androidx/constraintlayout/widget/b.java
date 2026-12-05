package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: compiled from: ConstraintHelper.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int[] f939b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected int f940c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Context f941d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected b.e.a.m.h f942e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected boolean f943f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected String f944g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected String f945h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private View[] f946i;
    protected HashMap<Integer, String> j;

    public b(Context context) {
        super(context);
        this.f939b = new int[32];
        this.f943f = false;
        this.f946i = null;
        this.j = new HashMap<>();
        this.f941d = context;
        m(null);
    }

    private void d(String str) {
        if (str == null || str.length() == 0 || this.f941d == null) {
            return;
        }
        String strTrim = str.trim();
        if (getParent() instanceof ConstraintLayout) {
        }
        int iK = k(strTrim);
        if (iK != 0) {
            this.j.put(Integer.valueOf(iK), strTrim);
            e(iK);
            return;
        }
        StringBuilder sb = new StringBuilder(String.valueOf(strTrim).length() + 23);
        sb.append("Could not find id of \"");
        sb.append(strTrim);
        sb.append("\"");
        Log.w("ConstraintHelper", sb.toString());
    }

    private void e(int i2) {
        if (i2 == getId()) {
            return;
        }
        int i3 = this.f940c + 1;
        int[] iArr = this.f939b;
        if (i3 > iArr.length) {
            this.f939b = Arrays.copyOf(iArr, iArr.length * 2);
        }
        int[] iArr2 = this.f939b;
        int i4 = this.f940c;
        iArr2[i4] = i2;
        this.f940c = i4 + 1;
    }

    private void f(String str) {
        if (str == null || str.length() == 0 || this.f941d == null) {
            return;
        }
        String strTrim = str.trim();
        ConstraintLayout constraintLayout = getParent() instanceof ConstraintLayout ? (ConstraintLayout) getParent() : null;
        if (constraintLayout == null) {
            Log.w("ConstraintHelper", "Parent not a ConstraintLayout");
            return;
        }
        int childCount = constraintLayout.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = constraintLayout.getChildAt(i2);
            ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
            if ((layoutParams instanceof ConstraintLayout.b) && strTrim.equals(((ConstraintLayout.b) layoutParams).b0)) {
                if (childAt.getId() == -1) {
                    String simpleName = childAt.getClass().getSimpleName();
                    StringBuilder sb = new StringBuilder(simpleName.length() + 42);
                    sb.append("to use ConstraintTag view ");
                    sb.append(simpleName);
                    sb.append(" must have an ID");
                    Log.w("ConstraintHelper", sb.toString());
                } else {
                    e(childAt.getId());
                }
            }
        }
    }

    private int j(ConstraintLayout constraintLayout, String str) {
        Resources resources;
        if (str == null || constraintLayout == null || (resources = this.f941d.getResources()) == null) {
            return 0;
        }
        int childCount = constraintLayout.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = constraintLayout.getChildAt(i2);
            if (childAt.getId() != -1) {
                String resourceEntryName = null;
                try {
                    resourceEntryName = resources.getResourceEntryName(childAt.getId());
                } catch (Resources.NotFoundException unused) {
                }
                if (str.equals(resourceEntryName)) {
                    return childAt.getId();
                }
            }
        }
        return 0;
    }

    private int k(String str) {
        ConstraintLayout constraintLayout = getParent() instanceof ConstraintLayout ? (ConstraintLayout) getParent() : null;
        int iJ = 0;
        if (isInEditMode() && constraintLayout != null) {
            Object objG = constraintLayout.g(0, str);
            if (objG instanceof Integer) {
                iJ = ((Integer) objG).intValue();
            }
        }
        if (iJ == 0 && constraintLayout != null) {
            iJ = j(constraintLayout, str);
        }
        if (iJ == 0) {
            try {
                iJ = h.class.getField(str).getInt(null);
            } catch (Exception unused) {
            }
        }
        return iJ == 0 ? this.f941d.getResources().getIdentifier(str, "id", this.f941d.getPackageName()) : iJ;
    }

    protected void g() {
        ViewParent parent = getParent();
        if (parent == null || !(parent instanceof ConstraintLayout)) {
            return;
        }
        h((ConstraintLayout) parent);
    }

    public int[] getReferencedIds() {
        return Arrays.copyOf(this.f939b, this.f940c);
    }

    protected void h(ConstraintLayout constraintLayout) {
        int visibility = getVisibility();
        float elevation = Build.VERSION.SDK_INT >= 21 ? getElevation() : 0.0f;
        for (int i2 = 0; i2 < this.f940c; i2++) {
            View viewL = constraintLayout.l(this.f939b[i2]);
            if (viewL != null) {
                viewL.setVisibility(visibility);
                if (elevation > 0.0f && Build.VERSION.SDK_INT >= 21) {
                    viewL.setTranslationZ(viewL.getTranslationZ() + elevation);
                }
            }
        }
    }

    protected void i(ConstraintLayout constraintLayout) {
    }

    protected View[] l(ConstraintLayout constraintLayout) {
        View[] viewArr = this.f946i;
        if (viewArr == null || viewArr.length != this.f940c) {
            this.f946i = new View[this.f940c];
        }
        for (int i2 = 0; i2 < this.f940c; i2++) {
            this.f946i[i2] = constraintLayout.l(this.f939b[i2]);
        }
        return this.f946i;
    }

    protected void m(AttributeSet attributeSet) {
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, i.m1);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                if (index == i.y1) {
                    String string = typedArrayObtainStyledAttributes.getString(index);
                    this.f944g = string;
                    setIds(string);
                } else if (index == i.z1) {
                    String string2 = typedArrayObtainStyledAttributes.getString(index);
                    this.f945h = string2;
                    setReferenceTags(string2);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public void n(b.e.a.m.e eVar, boolean z) {
    }

    public void o(ConstraintLayout constraintLayout) {
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        String str = this.f944g;
        if (str != null) {
            setIds(str);
        }
        String str2 = this.f945h;
        if (str2 != null) {
            setReferenceTags(str2);
        }
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        if (this.f943f) {
            super.onMeasure(i2, i3);
        } else {
            setMeasuredDimension(0, 0);
        }
    }

    public void p(ConstraintLayout constraintLayout) {
    }

    public void q(ConstraintLayout constraintLayout) {
    }

    public void r(ConstraintLayout constraintLayout) {
        String str;
        int iJ;
        if (isInEditMode()) {
            setIds(this.f944g);
        }
        b.e.a.m.h hVar = this.f942e;
        if (hVar == null) {
            return;
        }
        hVar.a();
        for (int i2 = 0; i2 < this.f940c; i2++) {
            int i3 = this.f939b[i2];
            View viewL = constraintLayout.l(i3);
            if (viewL == null && (iJ = j(constraintLayout, (str = this.j.get(Integer.valueOf(i3))))) != 0) {
                this.f939b[i2] = iJ;
                this.j.put(Integer.valueOf(iJ), str);
                viewL = constraintLayout.l(iJ);
            }
            if (viewL != null) {
                this.f942e.c(constraintLayout.p(viewL));
            }
        }
        this.f942e.b(constraintLayout.f898e);
    }

    public void s() {
        if (this.f942e == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams instanceof ConstraintLayout.b) {
            ((ConstraintLayout.b) layoutParams).u0 = (b.e.a.m.e) this.f942e;
        }
    }

    protected void setIds(String str) {
        this.f944g = str;
        if (str == null) {
            return;
        }
        int i2 = 0;
        this.f940c = 0;
        while (true) {
            int iIndexOf = str.indexOf(44, i2);
            if (iIndexOf == -1) {
                d(str.substring(i2));
                return;
            } else {
                d(str.substring(i2, iIndexOf));
                i2 = iIndexOf + 1;
            }
        }
    }

    protected void setReferenceTags(String str) {
        this.f945h = str;
        if (str == null) {
            return;
        }
        int i2 = 0;
        this.f940c = 0;
        while (true) {
            int iIndexOf = str.indexOf(44, i2);
            if (iIndexOf == -1) {
                f(str.substring(i2));
                return;
            } else {
                f(str.substring(i2, iIndexOf));
                i2 = iIndexOf + 1;
            }
        }
    }

    public void setReferencedIds(int[] iArr) {
        this.f944g = null;
        this.f940c = 0;
        for (int i2 : iArr) {
            e(i2);
        }
    }

    @Override // android.view.View
    public void setTag(int i2, Object obj) {
        super.setTag(i2, obj);
        if (obj == null && this.f944g == null) {
            e(i2);
        }
    }

    public b(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f939b = new int[32];
        this.f943f = false;
        this.f946i = null;
        this.j = new HashMap<>();
        this.f941d = context;
        m(attributeSet);
    }
}
