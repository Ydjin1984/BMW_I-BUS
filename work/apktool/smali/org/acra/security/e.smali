.class public final Lorg/acra/security/e;
.super Ljava/lang/Object;
.source "NoKeyStoreFactory.kt"

# interfaces
.implements Lorg/acra/security/c;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Landroid/content/Context;)Ljava/security/KeyStore;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method
