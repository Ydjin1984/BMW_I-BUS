.class Lcom/e39/ak/e39ibus/app/v1$d;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->d2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    if-eqz v0, :cond_0

    .line 2
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3
    new-instance p2, Landroid/widget/ArrayAdapter;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const v1, 0x1090011

    invoke-direct {p2, v0, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    const v1, 0x7f12008d

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1203bd

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1203c0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/v1$d$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/v1$d$a;-><init>(Lcom/e39/ak/e39ibus/app/v1$d;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 8
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_2

    :cond_0
    if-eq p2, p1, :cond_2

    const/4 p1, 0x7

    if-ne p2, p1, :cond_1

    .line 9
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    if-eqz p1, :cond_1

    goto :goto_1

    .line 10
    :cond_1
    sget-object p1, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5edd9c38230125L    # 3.788060854801977E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5edd8838230125L    # 3.7880234013911393E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 11
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-static {p2, v0}, Lcom/e39/ak/e39ibus/app/v1;->l2(ILandroid/content/SharedPreferences;)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    iput v1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    :goto_0
    if-ge v1, p1, :cond_3

    .line 14
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-static {v1, p2, v0}, Lcom/e39/ak/e39ibus/app/v1;->k2(IILandroid/content/SharedPreferences;)V

    .line 15
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/v1;->q2(I)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    sget-object v3, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    aget v3, v3, v1

    invoke-virtual {v0, v3}, Lcom/e39/ak/e39ibus/app/v1;->V1(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v2, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    .line 18
    invoke-static {}, Lcom/e39/ak/e39ibus/app/v1;->f2()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 19
    :cond_2
    :goto_1
    new-instance p1, Lcom/e39/ak/e39ibus/app/p2/a;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/p2/a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p2/a;->c()Z

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    const-wide v0, 0x2d5edda738230125L    # 3.7880814541779374E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/v1;->b2(Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void
.end method
