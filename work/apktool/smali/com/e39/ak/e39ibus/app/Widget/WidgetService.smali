.class public Lcom/e39/ak/e39ibus/app/Widget/WidgetService;
.super Landroid/widget/RemoteViewsService;
.source "WidgetService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/widget/RemoteViewsService;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetViewFactory(Landroid/content/Intent;)Landroid/widget/RemoteViewsService$RemoteViewsFactory;
    .locals 2

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/Widget/b;

    invoke-virtual {p0}, Landroid/widget/RemoteViewsService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/Widget/b;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    return-object v0
.end method
