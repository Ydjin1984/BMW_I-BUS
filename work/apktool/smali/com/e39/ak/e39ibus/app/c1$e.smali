.class Lcom/e39/ak/e39ibus/app/c1$e;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->e2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$e;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$e;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
