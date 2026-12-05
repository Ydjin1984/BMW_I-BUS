.class public final synthetic Lcom/e39/ak/e39ibus/app/j0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Landroid/widget/TextView;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j0;->b:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j0;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j0;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j0;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/u2;->U2(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
