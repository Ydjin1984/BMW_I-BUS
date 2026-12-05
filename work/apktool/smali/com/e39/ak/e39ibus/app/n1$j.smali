.class Lcom/e39/ak/e39ibus/app/n1$j;
.super Ljava/lang/Object;
.source "HeightControl.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/n1;->e2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/n1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/n1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$j;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$j;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/n1;->W1()V

    const/4 p1, 0x1

    return p1
.end method
