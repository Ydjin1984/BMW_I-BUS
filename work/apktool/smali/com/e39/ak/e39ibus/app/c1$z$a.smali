.class Lcom/e39/ak/e39ibus/app/c1$z$a;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1$z;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/c1$z;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1$z;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$z$a;->b:Lcom/e39/ak/e39ibus/app/c1$z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$z$a;->b:Lcom/e39/ak/e39ibus/app/c1$z;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1$z;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    sget v1, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/b1/f;->o(I)V

    return-void
.end method
