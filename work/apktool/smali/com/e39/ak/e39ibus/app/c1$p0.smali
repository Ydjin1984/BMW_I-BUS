.class Lcom/e39/ak/e39ibus/app/c1$p0;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->Y1(Landroid/widget/TableRow;Lcom/e39/ak/e39ibus/app/b1/e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b1/e;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;Lcom/e39/ak/e39ibus/app/b1/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$p0;->c:Lcom/e39/ak/e39ibus/app/c1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$p0;->b:Lcom/e39/ak/e39ibus/app/b1/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$p0;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$p0;->b:Lcom/e39/ak/e39ibus/app/b1/e;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/c1;->V1(Lcom/e39/ak/e39ibus/app/b1/e;)V

    return-void
.end method
