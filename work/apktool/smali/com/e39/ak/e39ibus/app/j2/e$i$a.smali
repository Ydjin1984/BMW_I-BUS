.class Lcom/e39/ak/e39ibus/app/j2/e$i$a;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e$i;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/e$i;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e$i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    :cond_0
    return-void
.end method
