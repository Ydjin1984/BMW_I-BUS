.class Lcom/e39/ak/e39ibus/app/c1$a$a$b;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1$a$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/TableRow;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/c1$a$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1$a$a;Landroid/widget/TableRow;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$a$a$b;->c:Lcom/e39/ak/e39ibus/app/c1$a$a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$a$a$b;->b:Landroid/widget/TableRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$a$a$b;->c:Lcom/e39/ak/e39ibus/app/c1$a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1$a$a;->b:Landroid/widget/TableLayout;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1$a$a$b;->b:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    return-void
.end method
