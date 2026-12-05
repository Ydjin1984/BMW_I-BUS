.class public final synthetic Lcom/e39/ak/e39ibus/app/r0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic b:Le/t/d/s;

.field public final synthetic c:Landroid/widget/TextView;

.field public final synthetic d:Lcom/e39/ak/e39ibus/app/u2;


# direct methods
.method public synthetic constructor <init>(Le/t/d/s;Landroid/widget/TextView;Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r0;->b:Le/t/d/s;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r0;->c:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/r0;->d:Lcom/e39/ak/e39ibus/app/u2;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r0;->b:Le/t/d/s;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r0;->c:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r0;->d:Lcom/e39/ak/e39ibus/app/u2;

    invoke-static {v0, v1, v2, p1}, Lcom/e39/ak/e39ibus/app/u2;->b3(Le/t/d/s;Landroid/widget/TextView;Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method
