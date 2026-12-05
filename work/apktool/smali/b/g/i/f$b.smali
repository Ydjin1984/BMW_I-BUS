.class Lb/g/i/f$b;
.super Ljava/lang/Object;
.source "FontRequestWorker.java"

# interfaces
.implements Lb/g/k/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/g/i/f;->d(Landroid/content/Context;Lb/g/i/e;ILjava/util/concurrent/Executor;Lb/g/i/b;)Landroid/graphics/Typeface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lb/g/k/a<",
        "Lb/g/i/f$e;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lb/g/i/b;


# direct methods
.method constructor <init>(Lb/g/i/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/g/i/f$b;->a:Lb/g/i/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lb/g/i/f$e;)V
    .locals 1

    if-nez p1, :cond_0

    .line 1
    new-instance p1, Lb/g/i/f$e;

    const/4 v0, -0x3

    invoke-direct {p1, v0}, Lb/g/i/f$e;-><init>(I)V

    .line 2
    :cond_0
    iget-object v0, p0, Lb/g/i/f$b;->a:Lb/g/i/b;

    invoke-virtual {v0, p1}, Lb/g/i/b;->b(Lb/g/i/f$e;)V

    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lb/g/i/f$e;

    invoke-virtual {p0, p1}, Lb/g/i/f$b;->a(Lb/g/i/f$e;)V

    return-void
.end method
