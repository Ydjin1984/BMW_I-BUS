.class public Lcom/e39/ak/e39ibus/app/r1/g$o;
.super Ljava/lang/Thread;
.source "VehicleInfoFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/r1/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "o"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$o;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$o;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/r1/g;->w0:Z

    if-eqz v1, :cond_2

    .line 2
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    iget v0, v0, Lcom/e39/ak/e39ibus/app/r1/g;->y0:I

    if-eq v1, v0, :cond_1

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v1, "E46"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$o;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    iput v1, v0, Lcom/e39/ak/e39ibus/app/r1/g;->y0:I

    .line 4
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/g;->d0:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/r1/g;->T1(Landroid/widget/ProgressBar;I)V

    .line 5
    :cond_1
    sget-char v0, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g$o;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    iget-char v2, v1, Lcom/e39/ak/e39ibus/app/r1/g;->x0:C

    if-eq v0, v2, :cond_0

    .line 6
    iput-char v0, v1, Lcom/e39/ak/e39ibus/app/r1/g;->x0:C

    .line 7
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/g;->k0:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->b2(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_2
    return-void
.end method
