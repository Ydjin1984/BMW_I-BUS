.class public final synthetic Lcom/bytehamster/lib/preferencesearch/b;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroidx/appcompat/widget/q0$d;


# instance fields
.field public final synthetic a:Lcom/bytehamster/lib/preferencesearch/v;


# direct methods
.method public synthetic constructor <init>(Lcom/bytehamster/lib/preferencesearch/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/b;->a:Lcom/bytehamster/lib/preferencesearch/v;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/b;->a:Lcom/bytehamster/lib/preferencesearch/v;

    invoke-virtual {v0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->Z1(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
