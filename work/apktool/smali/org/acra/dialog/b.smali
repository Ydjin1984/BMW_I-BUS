.class public final synthetic Lorg/acra/dialog/b;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lorg/acra/dialog/d;


# direct methods
.method public synthetic constructor <init>(Lorg/acra/dialog/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/dialog/b;->b:Lorg/acra/dialog/d;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lorg/acra/dialog/b;->b:Lorg/acra/dialog/d;

    invoke-static {v0}, Lorg/acra/dialog/d;->f(Lorg/acra/dialog/d;)V

    return-void
.end method
