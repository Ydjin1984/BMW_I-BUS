package b.s;

import android.view.View;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: TransitionValues.java */
/* JADX INFO: loaded from: classes.dex */
public class s {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public View f3575b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map<String, Object> f3574a = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final ArrayList<m> f3576c = new ArrayList<>();

    @Deprecated
    public s() {
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof s)) {
            return false;
        }
        s sVar = (s) obj;
        return this.f3575b == sVar.f3575b && this.f3574a.equals(sVar.f3574a);
    }

    public int hashCode() {
        return (this.f3575b.hashCode() * 31) + this.f3574a.hashCode();
    }

    public String toString() {
        String str = (("TransitionValues@" + Integer.toHexString(hashCode()) + ":\n") + "    view = " + this.f3575b + "\n") + "    values:";
        for (String str2 : this.f3574a.keySet()) {
            str = str + "    " + str2 + ": " + this.f3574a.get(str2) + "\n";
        }
        return str;
    }

    public s(View view) {
        this.f3575b = view;
    }
}
