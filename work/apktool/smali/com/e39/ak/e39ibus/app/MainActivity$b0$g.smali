.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$g;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$b0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$g;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->r:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/4 v3, 0x1

    if-lt v0, v2, :cond_0

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$g;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    if-nez v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$g;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, v3}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$g;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, v3}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    .line 7
    :cond_1
    :goto_0
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->r:Z

    goto :goto_1

    .line 8
    :cond_2
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 9
    :goto_1
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    return-void
.end method
