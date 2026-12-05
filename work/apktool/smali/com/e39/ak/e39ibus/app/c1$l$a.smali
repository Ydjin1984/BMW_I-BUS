.class Lcom/e39/ak/e39ibus/app/c1$l$a;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1$l;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/c1$l;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1$l;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$l$a;->c:Lcom/e39/ak/e39ibus/app/c1$l;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/c1$l$a;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$l$a;->c:Lcom/e39/ak/e39ibus/app/c1$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1$l;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/c1;->U1(Lcom/e39/ak/e39ibus/app/c1;)Landroid/widget/Spinner;

    move-result-object v0

    iget v1, p0, Lcom/e39/ak/e39ibus/app/c1$l$a;->b:I

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    return-void
.end method
