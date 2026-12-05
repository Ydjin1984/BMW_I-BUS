.class Lcom/e39/ak/e39ibus/app/t1/d$o;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d;->W1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 1
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/t1/d$o$a;-><init>(Lcom/e39/ak/e39ibus/app/t1/d$o;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    const/4 p1, 0x1

    return p1
.end method
