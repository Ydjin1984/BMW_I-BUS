package org.acra.plugins;

import e.t.c.l;
import e.t.d.i;
import e.t.d.j;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.ServiceConfigurationError;
import java.util.ServiceLoader;
import org.acra.config.f;

/* JADX INFO: compiled from: ServicePluginLoader.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d implements c {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: compiled from: ServicePluginLoader.kt */
    static final class a<T> extends j implements l<T, Boolean> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ f f7912c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(f fVar) {
            super(1);
            this.f7912c = fVar;
        }

        /* JADX WARN: Incorrect types in method signature: (TT;)Ljava/lang/Boolean; */
        @Override // e.t.c.l
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public final Boolean f(b bVar) {
            i.f(bVar, "it");
            return Boolean.valueOf(bVar.enabled(this.f7912c));
        }
    }

    private final <T extends b> List<T> a(Class<T> cls, l<? super T, Boolean> lVar) {
        ArrayList arrayList = new ArrayList();
        ServiceLoader serviceLoaderLoad = ServiceLoader.load(cls, d.class.getClassLoader());
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "ServicePluginLoader loading services from ServiceLoader : " + serviceLoaderLoad);
        }
        Iterator it = serviceLoaderLoad.iterator();
        i.e(it, "serviceLoader.iterator()");
        while (it.hasNext()) {
            try {
                try {
                    b bVar = (b) it.next();
                    if (lVar.f(bVar).booleanValue()) {
                        if (org.acra.a.f7687b) {
                            org.acra.a.f7689d.g(org.acra.a.f7688c, "Loaded " + cls.getSimpleName() + " of type " + bVar.getClass().getName());
                        }
                        arrayList.add(bVar);
                    } else if (org.acra.a.f7687b) {
                        org.acra.a.f7689d.g(org.acra.a.f7688c, "Ignoring disabled " + cls.getSimpleName() + " of type " + bVar.getClass().getSimpleName());
                    }
                } catch (ServiceConfigurationError e2) {
                    org.acra.a.f7689d.e(org.acra.a.f7688c, "Unable to load " + cls.getSimpleName(), e2);
                }
            } catch (ServiceConfigurationError e3) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Broken ServiceLoader for " + cls.getSimpleName(), e3);
            }
        }
        return arrayList;
    }

    @Override // org.acra.plugins.c
    public <T extends b> List<T> e(f fVar, Class<T> cls) {
        i.f(fVar, "config");
        i.f(cls, "clazz");
        return a(cls, new a(fVar));
    }
}
