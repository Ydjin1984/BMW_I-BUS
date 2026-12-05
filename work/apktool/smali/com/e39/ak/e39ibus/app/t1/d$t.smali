.class Lcom/e39/ak/e39ibus/app/t1/d$t;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d;->W1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$t;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    const/4 p1, 0x0

    .line 1
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/t1/c;->g:Z

    const/4 v0, 0x1

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 3
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$t;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, p1, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v2, 0x7f120316

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return v0
.end method
