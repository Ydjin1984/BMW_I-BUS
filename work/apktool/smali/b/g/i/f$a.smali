.class Lb/g/i/f$a;
.super Ljava/lang/Object;
.source "FontRequestWorker.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/g/i/f;->e(Landroid/content/Context;Lb/g/i/e;Lb/g/i/b;II)Landroid/graphics/Typeface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lb/g/i/f$e;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lb/g/i/e;

.field final synthetic d:I


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Lb/g/i/e;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/g/i/f$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lb/g/i/f$a;->b:Landroid/content/Context;

    iput-object p3, p0, Lb/g/i/f$a;->c:Lb/g/i/e;

    iput p4, p0, Lb/g/i/f$a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lb/g/i/f$e;
    .locals 4

    .line 1
    iget-object v0, p0, Lb/g/i/f$a;->a:Ljava/lang/String;

    iget-object v1, p0, Lb/g/i/f$a;->b:Landroid/content/Context;

    iget-object v2, p0, Lb/g/i/f$a;->c:Lb/g/i/e;

    iget v3, p0, Lb/g/i/f$a;->d:I

    invoke-static {v0, v1, v2, v3}, Lb/g/i/f;->c(Ljava/lang/String;Landroid/content/Context;Lb/g/i/e;I)Lb/g/i/f$e;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lb/g/i/f$a;->a()Lb/g/i/f$e;

    move-result-object v0

    return-object v0
.end method
