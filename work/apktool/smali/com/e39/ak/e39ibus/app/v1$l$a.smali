.class Lcom/e39/ak/e39ibus/app/v1$l$a;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1$l;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1$l;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1$l;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$l$a;->b:Lcom/e39/ak/e39ibus/app/v1$l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$l$a;->b:Lcom/e39/ak/e39ibus/app/v1$l;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1$l;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/v1$l;->b:Z

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/v1;->r2(Z)V

    return-void
.end method
