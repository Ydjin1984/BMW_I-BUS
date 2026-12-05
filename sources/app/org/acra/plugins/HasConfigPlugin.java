package org.acra.plugins;

import e.t.d.i;
import org.acra.config.f;

/* JADX INFO: compiled from: HasConfigPlugin.kt */
/* JADX INFO: loaded from: classes.dex */
public abstract class HasConfigPlugin implements b {
    private final Class<? extends org.acra.config.c> configClass;

    public HasConfigPlugin(Class<? extends org.acra.config.c> cls) {
        i.f(cls, "configClass");
        this.configClass = cls;
    }

    @Override // org.acra.plugins.b
    public boolean enabled(f fVar) {
        i.f(fVar, "config");
        org.acra.config.c cVarA = org.acra.config.b.a(fVar, this.configClass);
        if (cVarA != null) {
            return cVarA.b();
        }
        return false;
    }
}
