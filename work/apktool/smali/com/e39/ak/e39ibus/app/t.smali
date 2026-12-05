.class public final synthetic Lcom/e39/ak/e39ibus/app/t;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic b:Lcom/e39/ak/e39ibus/app/u2;

.field public final synthetic c:Landroid/widget/EditText;

.field public final synthetic d:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/u2;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t;->b:Lcom/e39/ak/e39ibus/app/u2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t;->c:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/t;->d:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t;->b:Lcom/e39/ak/e39ibus/app/u2;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t;->c:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t;->d:Landroid/widget/EditText;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/e39/ak/e39ibus/app/u2;->G2(Lcom/e39/ak/e39ibus/app/u2;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
