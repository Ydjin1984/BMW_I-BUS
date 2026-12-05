.class public final synthetic Lorg/acra/dialog/c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lorg/acra/dialog/d;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/acra/dialog/d;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/dialog/c;->b:Lorg/acra/dialog/d;

    iput-object p2, p0, Lorg/acra/dialog/c;->c:Ljava/lang/String;

    iput-object p3, p0, Lorg/acra/dialog/c;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lorg/acra/dialog/c;->b:Lorg/acra/dialog/d;

    iget-object v1, p0, Lorg/acra/dialog/c;->c:Ljava/lang/String;

    iget-object v2, p0, Lorg/acra/dialog/c;->d:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lorg/acra/dialog/d;->g(Lorg/acra/dialog/d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
