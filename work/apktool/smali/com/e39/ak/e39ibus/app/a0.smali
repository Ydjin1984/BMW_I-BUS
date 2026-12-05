.class public final synthetic Lcom/e39/ak/e39ibus/app/a0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic b:Lcom/e39/ak/e39ibus/app/u2;


# direct methods
.method public synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/a0;->b:Lcom/e39/ak/e39ibus/app/u2;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a0;->b:Lcom/e39/ak/e39ibus/app/u2;

    invoke-static {v0, p1}, Lcom/e39/ak/e39ibus/app/u2;->L2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
