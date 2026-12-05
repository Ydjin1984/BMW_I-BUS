package androidx.core.app;

import android.app.Person;
import androidx.core.graphics.drawable.IconCompat;

/* JADX INFO: compiled from: Person.java */
/* JADX INFO: loaded from: classes.dex */
public class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    CharSequence f1128a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    IconCompat f1129b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    String f1130c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    String f1131d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    boolean f1132e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    boolean f1133f;

    /* JADX INFO: compiled from: Person.java */
    static class a {
        static l a(Person person) {
            return new b().f(person.getName()).c(person.getIcon() != null ? IconCompat.a(person.getIcon()) : null).g(person.getUri()).e(person.getKey()).b(person.isBot()).d(person.isImportant()).a();
        }

        static Person b(l lVar) {
            return new Person.Builder().setName(lVar.c()).setIcon(lVar.a() != null ? lVar.a().n() : null).setUri(lVar.d()).setKey(lVar.b()).setBot(lVar.e()).setImportant(lVar.f()).build();
        }
    }

    /* JADX INFO: compiled from: Person.java */
    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        CharSequence f1134a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        IconCompat f1135b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        String f1136c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        String f1137d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        boolean f1138e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        boolean f1139f;

        public l a() {
            return new l(this);
        }

        public b b(boolean z) {
            this.f1138e = z;
            return this;
        }

        public b c(IconCompat iconCompat) {
            this.f1135b = iconCompat;
            return this;
        }

        public b d(boolean z) {
            this.f1139f = z;
            return this;
        }

        public b e(String str) {
            this.f1137d = str;
            return this;
        }

        public b f(CharSequence charSequence) {
            this.f1134a = charSequence;
            return this;
        }

        public b g(String str) {
            this.f1136c = str;
            return this;
        }
    }

    l(b bVar) {
        this.f1128a = bVar.f1134a;
        this.f1129b = bVar.f1135b;
        this.f1130c = bVar.f1136c;
        this.f1131d = bVar.f1137d;
        this.f1132e = bVar.f1138e;
        this.f1133f = bVar.f1139f;
    }

    public IconCompat a() {
        return this.f1129b;
    }

    public String b() {
        return this.f1131d;
    }

    public CharSequence c() {
        return this.f1128a;
    }

    public String d() {
        return this.f1130c;
    }

    public boolean e() {
        return this.f1132e;
    }

    public boolean f() {
        return this.f1133f;
    }

    public String g() {
        String str = this.f1130c;
        if (str != null) {
            return str;
        }
        if (this.f1128a == null) {
            return "";
        }
        return "name:" + ((Object) this.f1128a);
    }

    public Person h() {
        return a.b(this);
    }
}
