.class Lcom/e39/ak/e39ibus/app/f1/b/a$g;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a;->a2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/f1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$g;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    sget p1, Lcom/e39/ak/e39ibus/app/f1/a;->f:I

    if-lez p1, :cond_1

    .line 2
    sget p1, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    sget v0, Lcom/e39/ak/e39ibus/app/f1/a;->f:I

    sub-int/2addr p1, v0

    sput p1, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    const/4 v0, 0x0

    if-gez p1, :cond_0

    .line 3
    sput v0, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    .line 4
    :cond_0
    sget p1, Lcom/e39/ak/e39ibus/app/f1/a;->f:I

    sput p1, Lcom/e39/ak/e39ibus/app/f1/a;->f:I

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$g;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$g;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    const v2, 0x7f1201c8

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    sget p1, Lcom/e39/ak/e39ibus/app/f1/a;->f:I

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/e39/ak/e39ibus/app/f1/a;->b(IZ)[I

    move-result-object p1

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 7
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$g;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->H0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/e1;->a()V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$g;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->H0:Lcom/e39/ak/e39ibus/app/e1;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$g;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    const v2, 0x7f1200ca

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method
