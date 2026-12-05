.class Lcom/e39/ak/e39ibus/app/v1$l;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->Z1(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Z

.field final synthetic c:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;Z)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$l;->c:Lcom/e39/ak/e39ibus/app/v1;

    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/v1$l;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/v1$l$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/v1$l$a;-><init>(Lcom/e39/ak/e39ibus/app/v1$l;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 3
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
