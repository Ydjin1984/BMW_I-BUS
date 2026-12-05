.class Lcom/e39/ak/e39ibus/app/MainActivity$a$d$a;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$a$d;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$a$d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$a$d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$d$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    sget v1, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
