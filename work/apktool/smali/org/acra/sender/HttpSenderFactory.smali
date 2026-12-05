.class public Lorg/acra/sender/HttpSenderFactory;
.super Lorg/acra/plugins/HasConfigPlugin;
.source "HttpSenderFactory.kt"

# interfaces
.implements Lorg/acra/sender/ReportSenderFactory;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    const-class v0, Lorg/acra/config/k;

    invoke-direct {p0, v0}, Lorg/acra/plugins/HasConfigPlugin;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public create(Landroid/content/Context;Lorg/acra/config/f;)Lorg/acra/sender/g;
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "config"

    invoke-static {p2, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance p1, Lorg/acra/sender/HttpSender;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p1

    move-object v1, p2

    invoke-direct/range {v0 .. v6}, Lorg/acra/sender/HttpSender;-><init>(Lorg/acra/config/f;Lorg/acra/sender/HttpSender$Method;Lorg/acra/data/StringFormat;Ljava/lang/String;ILe/t/d/g;)V

    return-object p1
.end method
