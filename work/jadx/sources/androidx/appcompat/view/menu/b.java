package androidx.appcompat.view.menu;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;

/* JADX INFO: compiled from: BaseMenuPresenter.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b implements m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Context f350b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected Context f351c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected g f352d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected LayoutInflater f353e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected LayoutInflater f354f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private m.a f355g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f356h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f357i;
    protected n j;
    private int k;

    public b(Context context, int i2, int i3) {
        this.f350b = context;
        this.f353e = LayoutInflater.from(context);
        this.f356h = i2;
        this.f357i = i3;
    }

    @Override // androidx.appcompat.view.menu.m
    public void a(g gVar, boolean z) {
        m.a aVar = this.f355g;
        if (aVar != null) {
            aVar.a(gVar, z);
        }
    }

    protected void b(View view, int i2) {
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        if (viewGroup != null) {
            viewGroup.removeView(view);
        }
        ((ViewGroup) this.j).addView(view, i2);
    }

    @Override // androidx.appcompat.view.menu.m
    public int c() {
        return this.k;
    }

    @Override // androidx.appcompat.view.menu.m
    public void f(Context context, g gVar) {
        this.f351c = context;
        this.f354f = LayoutInflater.from(context);
        this.f352d = gVar;
    }

    public abstract void g(i iVar, n.a aVar);

    @Override // androidx.appcompat.view.menu.m
    public boolean i(g gVar, i iVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public boolean j(g gVar, i iVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public void k(m.a aVar) {
        this.f355g = aVar;
    }

    public n.a l(ViewGroup viewGroup) {
        return (n.a) this.f353e.inflate(this.f357i, viewGroup, false);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.appcompat.view.menu.m
    public boolean m(r rVar) {
        m.a aVar = this.f355g;
        g gVar = rVar;
        if (aVar == null) {
            return false;
        }
        if (rVar == null) {
            gVar = this.f352d;
        }
        return aVar.b(gVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.appcompat.view.menu.m
    public void n(boolean z) {
        ViewGroup viewGroup = (ViewGroup) this.j;
        if (viewGroup == null) {
            return;
        }
        g gVar = this.f352d;
        int i2 = 0;
        if (gVar != null) {
            gVar.t();
            ArrayList<i> arrayListG = this.f352d.G();
            int size = arrayListG.size();
            int i3 = 0;
            for (int i4 = 0; i4 < size; i4++) {
                i iVar = arrayListG.get(i4);
                if (t(i3, iVar)) {
                    View childAt = viewGroup.getChildAt(i3);
                    i itemData = childAt instanceof n.a ? ((n.a) childAt).getItemData() : null;
                    View viewQ = q(iVar, childAt, viewGroup);
                    if (iVar != itemData) {
                        viewQ.setPressed(false);
                        viewQ.jumpDrawablesToCurrentState();
                    }
                    if (viewQ != childAt) {
                        b(viewQ, i3);
                    }
                    i3++;
                }
            }
            i2 = i3;
        }
        while (i2 < viewGroup.getChildCount()) {
            if (!o(viewGroup, i2)) {
                i2++;
            }
        }
    }

    protected boolean o(ViewGroup viewGroup, int i2) {
        viewGroup.removeViewAt(i2);
        return true;
    }

    public m.a p() {
        return this.f355g;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public View q(i iVar, View view, ViewGroup viewGroup) {
        n.a aVarL = view instanceof n.a ? (n.a) view : l(viewGroup);
        g(iVar, aVarL);
        return (View) aVarL;
    }

    public n r(ViewGroup viewGroup) {
        if (this.j == null) {
            n nVar = (n) this.f353e.inflate(this.f356h, viewGroup, false);
            this.j = nVar;
            nVar.b(this.f352d);
            n(true);
        }
        return this.j;
    }

    public void s(int i2) {
        this.k = i2;
    }

    public abstract boolean t(int i2, i iVar);
}
