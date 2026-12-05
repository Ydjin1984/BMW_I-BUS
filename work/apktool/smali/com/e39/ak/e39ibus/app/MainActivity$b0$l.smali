.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;->b:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    .line 2
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    const v1, 0x7f0904b1

    sget v2, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/j2/e;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;->b:[I

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/MainActivity;->b0(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/g3/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/g3/a;->d()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/e;->U1([II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
