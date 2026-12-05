.class public final synthetic Lcom/bytehamster/lib/preferencesearch/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic b:Lcom/bytehamster/lib/preferencesearch/u;

.field public final synthetic c:Lcom/bytehamster/lib/preferencesearch/l;

.field public final synthetic d:Lcom/bytehamster/lib/preferencesearch/u$d;


# direct methods
.method public synthetic constructor <init>(Lcom/bytehamster/lib/preferencesearch/u;Lcom/bytehamster/lib/preferencesearch/l;Lcom/bytehamster/lib/preferencesearch/u$d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/a;->b:Lcom/bytehamster/lib/preferencesearch/u;

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/a;->c:Lcom/bytehamster/lib/preferencesearch/l;

    iput-object p3, p0, Lcom/bytehamster/lib/preferencesearch/a;->d:Lcom/bytehamster/lib/preferencesearch/u$d;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/a;->b:Lcom/bytehamster/lib/preferencesearch/u;

    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/a;->c:Lcom/bytehamster/lib/preferencesearch/l;

    iget-object v2, p0, Lcom/bytehamster/lib/preferencesearch/a;->d:Lcom/bytehamster/lib/preferencesearch/u$d;

    invoke-virtual {v0, v1, v2, p1}, Lcom/bytehamster/lib/preferencesearch/u;->E(Lcom/bytehamster/lib/preferencesearch/l;Lcom/bytehamster/lib/preferencesearch/u$d;Landroid/view/View;)V

    return-void
.end method
