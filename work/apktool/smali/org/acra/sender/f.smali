.class public final synthetic Lorg/acra/sender/f;
.super Ljava/lang/Object;
.source "ReportSender.kt"


# direct methods
.method public static a(Lorg/acra/sender/g;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static b(Lorg/acra/sender/g;Landroid/content/Context;Lorg/acra/data/b;Landroid/os/Bundle;)V
    .locals 1
    .param p0, "_this"    # Lorg/acra/sender/g;

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "errorContent"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extras"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-interface {p0, p1, p2}, Lorg/acra/sender/g;->a(Landroid/content/Context;Lorg/acra/data/b;)V

    return-void
.end method
