.class public final synthetic Lcom/bytehamster/lib/preferencesearch/i;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lcom/bytehamster/lib/preferencesearch/w;

.field public final synthetic c:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic d:I

.field public final synthetic e:Landroidx/preference/g;

.field public final synthetic f:Landroidx/preference/Preference;


# direct methods
.method public synthetic constructor <init>(Lcom/bytehamster/lib/preferencesearch/w;Landroidx/recyclerview/widget/RecyclerView;ILandroidx/preference/g;Landroidx/preference/Preference;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/i;->b:Lcom/bytehamster/lib/preferencesearch/w;

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/i;->c:Landroidx/recyclerview/widget/RecyclerView;

    iput p3, p0, Lcom/bytehamster/lib/preferencesearch/i;->d:I

    iput-object p4, p0, Lcom/bytehamster/lib/preferencesearch/i;->e:Landroidx/preference/g;

    iput-object p5, p0, Lcom/bytehamster/lib/preferencesearch/i;->f:Landroidx/preference/Preference;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/i;->b:Lcom/bytehamster/lib/preferencesearch/w;

    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/i;->c:Landroidx/recyclerview/widget/RecyclerView;

    iget v2, p0, Lcom/bytehamster/lib/preferencesearch/i;->d:I

    iget-object v3, p0, Lcom/bytehamster/lib/preferencesearch/i;->e:Landroidx/preference/g;

    iget-object v4, p0, Lcom/bytehamster/lib/preferencesearch/i;->f:Landroidx/preference/Preference;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/bytehamster/lib/preferencesearch/w;->j(Landroidx/recyclerview/widget/RecyclerView;ILandroidx/preference/g;Landroidx/preference/Preference;)V

    return-void
.end method
