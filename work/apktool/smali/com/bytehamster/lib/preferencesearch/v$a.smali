.class Lcom/bytehamster/lib/preferencesearch/v$a;
.super Ljava/lang/Object;
.source "SearchPreferenceFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytehamster/lib/preferencesearch/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/bytehamster/lib/preferencesearch/v;


# direct methods
.method constructor <init>(Lcom/bytehamster/lib/preferencesearch/v;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v$a;->b:Lcom/bytehamster/lib/preferencesearch/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v$a;->b:Lcom/bytehamster/lib/preferencesearch/v;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytehamster/lib/preferencesearch/v;->T1(Lcom/bytehamster/lib/preferencesearch/v;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v$a;->b:Lcom/bytehamster/lib/preferencesearch/v;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v;->U1(Lcom/bytehamster/lib/preferencesearch/v;)Lcom/bytehamster/lib/preferencesearch/v$c;

    move-result-object v0

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v$c;->a(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
