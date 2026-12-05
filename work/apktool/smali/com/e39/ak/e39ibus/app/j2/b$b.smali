.class Lcom/e39/ak/e39ibus/app/j2/b$b;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$b;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/b;->M0:[I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method
