.class Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/ArrayAdapter;

.field final synthetic c:I

.field final synthetic d:Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;Landroid/widget/ArrayAdapter;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->b:Landroid/widget/ArrayAdapter;

    iput p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->b:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 2
    iget p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->c:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->n2(Ljava/lang/String;)V

    goto :goto_0

    .line 4
    :cond_0
    new-instance p2, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e42b738230125L    # 3.713803849804933E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 5
    new-instance p1, Lcom/e39/ak/e39ibus/app/t2/a;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/t2/a;-><init>(Landroid/content/Context;)V

    .line 6
    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/t2/a;->a(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    const v0, 0x7f120160

    invoke-virtual {p1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_0

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1$a;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    const v0, 0x7f12015d

    invoke-virtual {p1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
