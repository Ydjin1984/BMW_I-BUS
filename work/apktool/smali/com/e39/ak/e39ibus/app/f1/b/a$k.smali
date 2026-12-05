.class Lcom/e39/ak/e39ibus/app/f1/b/a$k;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a;->Y1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/ArrayAdapter;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/f1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a;Landroid/widget/ArrayAdapter;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$k;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$k;->b:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$k;->b:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 p1, 0x1

    if-eqz p2, :cond_5

    if-eq p2, p1, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v0, 0x3

    if-eq p2, v0, :cond_2

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1

    const/4 v0, 0x5

    if-eq p2, v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->q:[I

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    .line 3
    :cond_1
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->p:[I

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    .line 4
    :cond_2
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->o:[I

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    .line 5
    :cond_3
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->n:[I

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    .line 6
    :cond_4
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->m:[I

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    .line 7
    :cond_5
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->l:[I

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :goto_0
    return-void
.end method
