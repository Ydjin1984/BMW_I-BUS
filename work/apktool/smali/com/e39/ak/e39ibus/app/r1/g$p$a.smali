.class Lcom/e39/ak/e39ibus/app/r1/g$p$a;
.super Ljava/lang/Object;
.source "VehicleInfoFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/g$p;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/g$p;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g$p;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$p$a;->b:Lcom/e39/ak/e39ibus/app/r1/g$p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$p$a;->b:Lcom/e39/ak/e39ibus/app/r1/g$p;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/g;->s0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f120592

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$p$a;->b:Lcom/e39/ak/e39ibus/app/r1/g$p;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/r1/g;->u0:Z

    .line 3
    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/r1/g;->t0:Z

    .line 4
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/r1/g;->Y1()V

    return-void
.end method
