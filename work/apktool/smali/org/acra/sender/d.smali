.class public Lorg/acra/sender/d;
.super Ljava/lang/Object;
.source "NullSender.kt"

# interfaces
.implements Lorg/acra/sender/g;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lorg/acra/data/b;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "errorContent"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object p2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " reports will NOT be sent - no valid ReportSender was found!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public synthetic b()Z
    .locals 1

    invoke-static {p0}, Lorg/acra/sender/f;->a(Lorg/acra/sender/g;)Z

    move-result v0

    return v0
.end method

.method public synthetic c(Landroid/content/Context;Lorg/acra/data/b;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/acra/sender/f;->b(Lorg/acra/sender/g;Landroid/content/Context;Lorg/acra/data/b;Landroid/os/Bundle;)V

    return-void
.end method
