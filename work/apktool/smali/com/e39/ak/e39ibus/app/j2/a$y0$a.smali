.class Lcom/e39/ak/e39ibus/app/j2/a$y0$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$y0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$y0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$y0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$y0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->h0()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->a1:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    if-nez v0, :cond_1

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-nez v0, :cond_0

    .line 3
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->W2()V

    .line 4
    :cond_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-nez v0, :cond_1

    .line 5
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->V2()V

    :cond_1
    return-void
.end method
