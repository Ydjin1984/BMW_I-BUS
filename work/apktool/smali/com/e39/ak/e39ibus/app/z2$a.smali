.class Lcom/e39/ak/e39ibus/app/z2$a;
.super Ljava/lang/Object;
.source "TabFragmentVehicleInfo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/z2;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/z2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/z2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z2$a;->b:Lcom/e39/ak/e39ibus/app/z2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V

    return-void
.end method
