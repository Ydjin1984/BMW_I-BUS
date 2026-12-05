.class Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$p1$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f1201b4

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-byte v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e149538230125L    # 3.691687610705367E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f1201b5

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-byte v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e149438230125L    # 3.691685738034825E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;->b:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->b:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
