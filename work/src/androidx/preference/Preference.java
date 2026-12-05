package androidx.preference;

import android.R;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.AbsSavedState;
import android.view.ContextMenu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import b.g.l.b0;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class Preference implements Comparable<Preference> {
    private boolean A;
    private boolean B;
    private boolean C;
    private boolean D;
    private boolean E;
    private boolean F;
    private boolean G;
    private int H;
    private int I;
    private c J;
    private List<Preference> K;
    private PreferenceGroup L;
    private boolean M;
    private boolean N;
    private f O;
    private g P;
    private final View.OnClickListener Q;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f1942b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private j f1943c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private androidx.preference.e f1944d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f1945e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f1946f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private d f1947g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private e f1948h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f1949i;
    private int j;
    private CharSequence k;
    private CharSequence l;
    private int m;
    private Drawable n;
    private String o;
    private Intent p;
    private String q;
    private Bundle r;
    private boolean s;
    private boolean t;
    private boolean u;
    private String v;
    private Object w;
    private boolean x;
    private boolean y;
    private boolean z;

    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Preference.this.g0(view);
        }
    }

    public static class b extends AbsSavedState {
        public static final Parcelable.Creator<b> CREATOR = new a();

        static class a implements Parcelable.Creator<b> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public b createFromParcel(Parcel parcel) {
                return new b(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public b[] newArray(int i2) {
                return new b[i2];
            }
        }

        public b(Parcel parcel) {
            super(parcel);
        }

        public b(Parcelable parcelable) {
            super(parcelable);
        }
    }

    interface c {
        void a(Preference preference);

        void b(Preference preference);
    }

    public interface d {
        boolean a(Preference preference, Object obj);
    }

    public interface e {
        boolean a(Preference preference);
    }

    private static class f implements View.OnCreateContextMenuListener, MenuItem.OnMenuItemClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Preference f1951b;

        f(Preference preference) {
            this.f1951b = preference;
        }

        @Override // android.view.View.OnCreateContextMenuListener
        public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
            CharSequence charSequenceC = this.f1951b.C();
            if (!this.f1951b.H() || TextUtils.isEmpty(charSequenceC)) {
                return;
            }
            contextMenu.setHeaderTitle(charSequenceC);
            contextMenu.add(0, 0, 0, r.f2034a).setOnMenuItemClickListener(this);
        }

        @Override // android.view.MenuItem.OnMenuItemClickListener
        public boolean onMenuItemClick(MenuItem menuItem) {
            ClipboardManager clipboardManager = (ClipboardManager) this.f1951b.k().getSystemService("clipboard");
            CharSequence charSequenceC = this.f1951b.C();
            clipboardManager.setPrimaryClip(ClipData.newPlainText("Preference", charSequenceC));
            Toast.makeText(this.f1951b.k(), this.f1951b.k().getString(r.f2037d, charSequenceC), 0).show();
            return true;
        }
    }

    public interface g<T extends Preference> {
        CharSequence a(T t);
    }

    public Preference(Context context, AttributeSet attributeSet, int i2, int i3) {
        this.f1949i = Integer.MAX_VALUE;
        this.j = 0;
        this.s = true;
        this.t = true;
        this.u = true;
        this.x = true;
        this.y = true;
        this.z = true;
        this.A = true;
        this.B = true;
        this.D = true;
        this.G = true;
        int i4 = q.f2031b;
        this.H = i4;
        this.Q = new a();
        this.f1942b = context;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.s0, i2, i3);
        this.m = androidx.core.content.d.k.n(typedArrayObtainStyledAttributes, t.Q0, t.t0, 0);
        this.o = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.T0, t.z0);
        this.k = androidx.core.content.d.k.p(typedArrayObtainStyledAttributes, t.b1, t.x0);
        this.l = androidx.core.content.d.k.p(typedArrayObtainStyledAttributes, t.a1, t.A0);
        this.f1949i = androidx.core.content.d.k.d(typedArrayObtainStyledAttributes, t.V0, t.B0, Integer.MAX_VALUE);
        this.q = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.P0, t.G0);
        this.H = androidx.core.content.d.k.n(typedArrayObtainStyledAttributes, t.U0, t.w0, i4);
        this.I = androidx.core.content.d.k.n(typedArrayObtainStyledAttributes, t.c1, t.C0, 0);
        this.s = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, t.O0, t.v0, true);
        this.t = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, t.X0, t.y0, true);
        this.u = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, t.W0, t.u0, true);
        this.v = androidx.core.content.d.k.o(typedArrayObtainStyledAttributes, t.M0, t.D0);
        int i5 = t.J0;
        this.A = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i5, i5, this.t);
        int i6 = t.K0;
        this.B = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i6, i6, this.t);
        int i7 = t.L0;
        if (typedArrayObtainStyledAttributes.hasValue(i7)) {
            this.w = X(typedArrayObtainStyledAttributes, i7);
        } else {
            int i8 = t.E0;
            if (typedArrayObtainStyledAttributes.hasValue(i8)) {
                this.w = X(typedArrayObtainStyledAttributes, i8);
            }
        }
        this.G = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, t.Y0, t.F0, true);
        int i9 = t.Z0;
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(i9);
        this.C = zHasValue;
        if (zHasValue) {
            this.D = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i9, t.H0, true);
        }
        this.E = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, t.R0, t.I0, false);
        int i10 = t.S0;
        this.z = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i10, i10, true);
        int i11 = t.N0;
        this.F = androidx.core.content.d.k.b(typedArrayObtainStyledAttributes, i11, i11, false);
        typedArrayObtainStyledAttributes.recycle();
    }

    private void J0(SharedPreferences.Editor editor) {
        if (this.f1943c.t()) {
            editor.apply();
        }
    }

    private void K0() {
        Preference preferenceJ;
        String str = this.v;
        if (str == null || (preferenceJ = j(str)) == null) {
            return;
        }
        preferenceJ.L0(this);
    }

    private void L0(Preference preference) {
        List<Preference> list = this.K;
        if (list != null) {
            list.remove(preference);
        }
    }

    private void i() {
        if (z() != null) {
            e0(true, this.w);
            return;
        }
        if (I0() && B().contains(this.o)) {
            e0(true, null);
            return;
        }
        Object obj = this.w;
        if (obj != null) {
            e0(false, obj);
        }
    }

    private void l0() {
        if (TextUtils.isEmpty(this.v)) {
            return;
        }
        Preference preferenceJ = j(this.v);
        if (preferenceJ != null) {
            preferenceJ.m0(this);
            return;
        }
        throw new IllegalStateException("Dependency \"" + this.v + "\" not found for preference \"" + this.o + "\" (title: \"" + ((Object) this.k) + "\"");
    }

    private void m0(Preference preference) {
        if (this.K == null) {
            this.K = new ArrayList();
        }
        this.K.add(preference);
        preference.V(this, H0());
    }

    private void r0(View view, boolean z) {
        view.setEnabled(z);
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                r0(viewGroup.getChildAt(childCount), z);
            }
        }
    }

    public j A() {
        return this.f1943c;
    }

    public void A0(int i2) {
        if (i2 != this.f1949i) {
            this.f1949i = i2;
            P();
        }
    }

    public SharedPreferences B() {
        if (this.f1943c == null || z() != null) {
            return null;
        }
        return this.f1943c.l();
    }

    public void B0(boolean z) {
        if (this.t != z) {
            this.t = z;
            N();
        }
    }

    public CharSequence C() {
        return D() != null ? D().a(this) : this.l;
    }

    public void C0(CharSequence charSequence) {
        if (D() != null) {
            throw new IllegalStateException("Preference already has a SummaryProvider set.");
        }
        if (TextUtils.equals(this.l, charSequence)) {
            return;
        }
        this.l = charSequence;
        N();
    }

    public final g D() {
        return this.P;
    }

    public final void D0(g gVar) {
        this.P = gVar;
        N();
    }

    public CharSequence E() {
        return this.k;
    }

    public void E0(int i2) {
        F0(this.f1942b.getString(i2));
    }

    public final int F() {
        return this.I;
    }

    public void F0(CharSequence charSequence) {
        if ((charSequence != null || this.k == null) && (charSequence == null || charSequence.equals(this.k))) {
            return;
        }
        this.k = charSequence;
        N();
    }

    public boolean G() {
        return !TextUtils.isEmpty(this.o);
    }

    public void G0(int i2) {
        this.I = i2;
    }

    public boolean H() {
        return this.F;
    }

    public boolean H0() {
        return !I();
    }

    public boolean I() {
        return this.s && this.x && this.y;
    }

    protected boolean I0() {
        return this.f1943c != null && K() && G();
    }

    public boolean J() {
        return this.E;
    }

    public boolean K() {
        return this.u;
    }

    public boolean L() {
        return this.t;
    }

    public final boolean M() {
        return this.z;
    }

    protected void N() {
        c cVar = this.J;
        if (cVar != null) {
            cVar.b(this);
        }
    }

    public void O(boolean z) {
        List<Preference> list = this.K;
        if (list == null) {
            return;
        }
        int size = list.size();
        for (int i2 = 0; i2 < size; i2++) {
            list.get(i2).V(this, z);
        }
    }

    protected void P() {
        c cVar = this.J;
        if (cVar != null) {
            cVar.a(this);
        }
    }

    public void Q() {
        l0();
    }

    protected void R(j jVar) {
        this.f1943c = jVar;
        if (!this.f1946f) {
            this.f1945e = jVar.f();
        }
        i();
    }

    protected void S(j jVar, long j) {
        this.f1945e = j;
        this.f1946f = true;
        try {
            R(jVar);
        } finally {
            this.f1946f = false;
        }
    }

    public void T(l lVar) {
        Integer numValueOf;
        View view = lVar.f2104b;
        view.setOnClickListener(this.Q);
        view.setId(this.j);
        TextView textView = (TextView) lVar.M(R.id.summary);
        if (textView != null) {
            CharSequence charSequenceC = C();
            if (TextUtils.isEmpty(charSequenceC)) {
                textView.setVisibility(8);
                numValueOf = null;
            } else {
                textView.setText(charSequenceC);
                textView.setVisibility(0);
                numValueOf = Integer.valueOf(textView.getCurrentTextColor());
            }
        } else {
            numValueOf = null;
        }
        TextView textView2 = (TextView) lVar.M(R.id.title);
        if (textView2 != null) {
            CharSequence charSequenceE = E();
            if (TextUtils.isEmpty(charSequenceE)) {
                textView2.setVisibility(8);
            } else {
                textView2.setText(charSequenceE);
                textView2.setVisibility(0);
                if (this.C) {
                    textView2.setSingleLine(this.D);
                }
                if (!L() && I() && numValueOf != null) {
                    textView2.setTextColor(numValueOf.intValue());
                }
            }
        }
        ImageView imageView = (ImageView) lVar.M(R.id.icon);
        if (imageView != null) {
            int i2 = this.m;
            if (i2 != 0 || this.n != null) {
                if (this.n == null) {
                    this.n = b.a.k.a.a.b(this.f1942b, i2);
                }
                Drawable drawable = this.n;
                if (drawable != null) {
                    imageView.setImageDrawable(drawable);
                }
            }
            if (this.n != null) {
                imageView.setVisibility(0);
            } else {
                imageView.setVisibility(this.E ? 4 : 8);
            }
        }
        View viewM = lVar.M(p.f2024a);
        if (viewM == null) {
            viewM = lVar.M(R.id.icon_frame);
        }
        if (viewM != null) {
            if (this.n != null) {
                viewM.setVisibility(0);
            } else {
                viewM.setVisibility(this.E ? 4 : 8);
            }
        }
        if (this.G) {
            r0(view, I());
        } else {
            r0(view, true);
        }
        boolean zL = L();
        view.setFocusable(zL);
        view.setClickable(zL);
        lVar.P(this.A);
        lVar.Q(this.B);
        boolean zH = H();
        if (zH && this.O == null) {
            this.O = new f(this);
        }
        view.setOnCreateContextMenuListener(zH ? this.O : null);
        view.setLongClickable(zH);
        if (!zH || zL) {
            return;
        }
        b0.u0(view, null);
    }

    protected void U() {
    }

    public void V(Preference preference, boolean z) {
        if (this.x == z) {
            this.x = !z;
            O(H0());
            N();
        }
    }

    public void W() {
        K0();
        this.M = true;
    }

    protected Object X(TypedArray typedArray, int i2) {
        return null;
    }

    @Deprecated
    public void Y(b.g.l.k0.c cVar) {
    }

    public void Z(Preference preference, boolean z) {
        if (this.y == z) {
            this.y = !z;
            O(H0());
            N();
        }
    }

    protected void a0() {
        K0();
    }

    protected void b0(Parcelable parcelable) {
        this.N = true;
        if (parcelable != AbsSavedState.EMPTY_STATE && parcelable != null) {
            throw new IllegalArgumentException("Wrong state class -- expecting Preference State");
        }
    }

    void c(PreferenceGroup preferenceGroup) {
        if (preferenceGroup != null && this.L != null) {
            throw new IllegalStateException("This preference already has a parent. You must remove the existing parent before assigning a new one.");
        }
        this.L = preferenceGroup;
    }

    protected Parcelable c0() {
        this.N = true;
        return AbsSavedState.EMPTY_STATE;
    }

    public boolean d(Object obj) {
        d dVar = this.f1947g;
        return dVar == null || dVar.a(this, obj);
    }

    protected void d0(Object obj) {
    }

    final void e() {
        this.M = false;
    }

    @Deprecated
    protected void e0(boolean z, Object obj) {
        d0(obj);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public int compareTo(Preference preference) {
        int i2 = this.f1949i;
        int i3 = preference.f1949i;
        if (i2 != i3) {
            return i2 - i3;
        }
        CharSequence charSequence = this.k;
        CharSequence charSequence2 = preference.k;
        if (charSequence == charSequence2) {
            return 0;
        }
        if (charSequence == null) {
            return 1;
        }
        if (charSequence2 == null) {
            return -1;
        }
        return charSequence.toString().compareToIgnoreCase(preference.k.toString());
    }

    public void f0() {
        j.c cVarH;
        if (I() && L()) {
            U();
            e eVar = this.f1948h;
            if (eVar == null || !eVar.a(this)) {
                j jVarA = A();
                if ((jVarA == null || (cVarH = jVarA.h()) == null || !cVarH.g(this)) && this.p != null) {
                    k().startActivity(this.p);
                }
            }
        }
    }

    void g(Bundle bundle) {
        Parcelable parcelable;
        if (!G() || (parcelable = bundle.getParcelable(this.o)) == null) {
            return;
        }
        this.N = false;
        b0(parcelable);
        if (!this.N) {
            throw new IllegalStateException("Derived class did not call super.onRestoreInstanceState()");
        }
    }

    protected void g0(View view) {
        f0();
    }

    void h(Bundle bundle) {
        if (G()) {
            this.N = false;
            Parcelable parcelableC0 = c0();
            if (!this.N) {
                throw new IllegalStateException("Derived class did not call super.onSaveInstanceState()");
            }
            if (parcelableC0 != null) {
                bundle.putParcelable(this.o, parcelableC0);
            }
        }
    }

    protected boolean h0(boolean z) {
        if (!I0()) {
            return false;
        }
        if (z == v(!z)) {
            return true;
        }
        if (z() != null) {
            throw null;
        }
        SharedPreferences.Editor editorE = this.f1943c.e();
        editorE.putBoolean(this.o, z);
        J0(editorE);
        return true;
    }

    protected boolean i0(int i2) {
        if (!I0()) {
            return false;
        }
        if (i2 == w(i2 ^ (-1))) {
            return true;
        }
        if (z() != null) {
            throw null;
        }
        SharedPreferences.Editor editorE = this.f1943c.e();
        editorE.putInt(this.o, i2);
        J0(editorE);
        return true;
    }

    protected <T extends Preference> T j(String str) {
        j jVar = this.f1943c;
        if (jVar == null) {
            return null;
        }
        return (T) jVar.a(str);
    }

    protected boolean j0(String str) {
        if (!I0()) {
            return false;
        }
        if (TextUtils.equals(str, x(null))) {
            return true;
        }
        if (z() != null) {
            throw null;
        }
        SharedPreferences.Editor editorE = this.f1943c.e();
        editorE.putString(this.o, str);
        J0(editorE);
        return true;
    }

    public Context k() {
        return this.f1942b;
    }

    public boolean k0(Set<String> set) {
        if (!I0()) {
            return false;
        }
        if (set.equals(y(null))) {
            return true;
        }
        if (z() != null) {
            throw null;
        }
        SharedPreferences.Editor editorE = this.f1943c.e();
        editorE.putStringSet(this.o, set);
        J0(editorE);
        return true;
    }

    public Bundle l() {
        if (this.r == null) {
            this.r = new Bundle();
        }
        return this.r;
    }

    StringBuilder m() {
        StringBuilder sb = new StringBuilder();
        CharSequence charSequenceE = E();
        if (!TextUtils.isEmpty(charSequenceE)) {
            sb.append(charSequenceE);
            sb.append(' ');
        }
        CharSequence charSequenceC = C();
        if (!TextUtils.isEmpty(charSequenceC)) {
            sb.append(charSequenceC);
            sb.append(' ');
        }
        if (sb.length() > 0) {
            sb.setLength(sb.length() - 1);
        }
        return sb;
    }

    public String n() {
        return this.q;
    }

    public void n0(Bundle bundle) {
        g(bundle);
    }

    public Drawable o() {
        int i2;
        if (this.n == null && (i2 = this.m) != 0) {
            this.n = b.a.k.a.a.b(this.f1942b, i2);
        }
        return this.n;
    }

    public void o0(Bundle bundle) {
        h(bundle);
    }

    long p() {
        return this.f1945e;
    }

    public void p0(Object obj) {
        this.w = obj;
    }

    public Intent q() {
        return this.p;
    }

    public void q0(boolean z) {
        if (this.s != z) {
            this.s = z;
            O(H0());
            N();
        }
    }

    public String r() {
        return this.o;
    }

    public final int s() {
        return this.H;
    }

    public void s0(int i2) {
        t0(b.a.k.a.a.b(this.f1942b, i2));
        this.m = i2;
    }

    public int t() {
        return this.f1949i;
    }

    public void t0(Drawable drawable) {
        if (this.n != drawable) {
            this.n = drawable;
            this.m = 0;
            N();
        }
    }

    public String toString() {
        return m().toString();
    }

    public PreferenceGroup u() {
        return this.L;
    }

    public void u0(boolean z) {
        if (this.E != z) {
            this.E = z;
            N();
        }
    }

    protected boolean v(boolean z) {
        if (!I0()) {
            return z;
        }
        if (z() == null) {
            return this.f1943c.l().getBoolean(this.o, z);
        }
        throw null;
    }

    public void v0(Intent intent) {
        this.p = intent;
    }

    protected int w(int i2) {
        if (!I0()) {
            return i2;
        }
        if (z() == null) {
            return this.f1943c.l().getInt(this.o, i2);
        }
        throw null;
    }

    public void w0(int i2) {
        this.H = i2;
    }

    protected String x(String str) {
        if (!I0()) {
            return str;
        }
        if (z() == null) {
            return this.f1943c.l().getString(this.o, str);
        }
        throw null;
    }

    final void x0(c cVar) {
        this.J = cVar;
    }

    public Set<String> y(Set<String> set) {
        if (!I0()) {
            return set;
        }
        if (z() == null) {
            return this.f1943c.l().getStringSet(this.o, set);
        }
        throw null;
    }

    public void y0(d dVar) {
        this.f1947g = dVar;
    }

    public androidx.preference.e z() {
        androidx.preference.e eVar = this.f1944d;
        if (eVar != null) {
            return eVar;
        }
        j jVar = this.f1943c;
        if (jVar != null) {
            return jVar.j();
        }
        return null;
    }

    public void z0(e eVar) {
        this.f1948h = eVar;
    }

    public Preference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public Preference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, androidx.core.content.d.k.a(context, m.f2021i, R.attr.preferenceStyle));
    }

    public Preference(Context context) {
        this(context, null);
    }
}
