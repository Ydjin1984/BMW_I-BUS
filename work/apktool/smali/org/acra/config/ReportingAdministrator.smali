.class public interface abstract Lorg/acra/config/ReportingAdministrator;
.super Ljava/lang/Object;
.source "ReportingAdministrator.kt"

# interfaces
.implements Lorg/acra/plugins/b;


# virtual methods
.method public bridge abstract synthetic enabled(Lorg/acra/config/f;)Z
.end method

.method public abstract notifyReportDropped(Landroid/content/Context;Lorg/acra/config/f;)V
.end method

.method public abstract shouldFinishActivity(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/b;)Z
.end method

.method public abstract shouldKillApplication(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/c;Lorg/acra/data/b;)Z
.end method

.method public abstract shouldSendReport(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/data/b;)Z
.end method

.method public abstract shouldStartCollecting(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/c;)Z
.end method
