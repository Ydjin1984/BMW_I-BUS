.class Lcom/e39/ak/e39ibus/app/v1$a;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$a;->a:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$a;->a:Lcom/e39/ak/e39ibus/app/v1;

    iget p2, p1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    if-gt p3, p2, :cond_0

    sget-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-nez p2, :cond_0

    .line 2
    invoke-virtual {p1, p3}, Lcom/e39/ak/e39ibus/app/v1;->U1(I)V

    .line 3
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p1, p3}, Ljava/io/PrintStream;->println(I)V

    .line 4
    :cond_0
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 5
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->C2:[I

    const/4 p3, 0x1

    invoke-static {p1, p3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_1
    return p2
.end method
