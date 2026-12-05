.class Lcom/e39/ak/e39ibus/app/v1$c$c;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1$c;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1$c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1$c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance p2, Landroid/widget/ArrayAdapter;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const v1, 0x1090011

    invoke-direct {p2, v0, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    const v1, 0x7f12008d

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1203bd

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1203c0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 6
    new-instance v0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;

    invoke-direct {v0, p0, p2}, Lcom/e39/ak/e39ibus/app/v1$c$c$a;-><init>(Lcom/e39/ak/e39ibus/app/v1$c$c;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
