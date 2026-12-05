.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$r;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$b0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$r;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$r;->b:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    const v1, 0x7f0904b1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/r1/g;

    .line 2
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$r;->b:[I

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/r1/g;->X1([I)V

    :cond_0
    return-void
.end method
