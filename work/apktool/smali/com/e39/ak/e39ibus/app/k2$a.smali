.class Lcom/e39/ak/e39ibus/app/k2$a;
.super Ljava/lang/Object;
.source "OpenedDoors.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/k2;->a(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x0

    .line 1
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->S0(Z)[I

    move-result-object v0

    invoke-static {v0, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method
