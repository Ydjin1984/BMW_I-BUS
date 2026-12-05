.class Lcom/bytehamster/lib/preferencesearch/u$b;
.super Lcom/bytehamster/lib/preferencesearch/u$d;
.source "SearchPreferenceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytehamster/lib/preferencesearch/u;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field u:Landroid/widget/TextView;

.field v:Landroid/widget/TextView;

.field w:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/u$d;-><init>(Landroid/view/View;)V

    .line 2
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->k:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/u$b;->u:Landroid/widget/TextView;

    .line 3
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->i:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/u$b;->v:Landroid/widget/TextView;

    .line 4
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->a:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/u$b;->w:Landroid/widget/TextView;

    return-void
.end method
