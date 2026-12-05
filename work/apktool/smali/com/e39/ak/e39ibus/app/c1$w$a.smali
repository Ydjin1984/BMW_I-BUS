.class Lcom/e39/ak/e39ibus/app/c1$w$a;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1$w;->onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/c1$w;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1$w;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w$a;->b:Lcom/e39/ak/e39ibus/app/c1$w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w$a;->b:Lcom/e39/ak/e39ibus/app/c1$w;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->x0:Lcom/e39/ak/e39ibus/app/b1/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b1/b;->h()V

    return-void
.end method
