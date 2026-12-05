.class Lcom/e39/ak/e39ibus/app/ListFileActivity$a;
.super Ljava/lang/Object;
.source "ListFileActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/ListFileActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/ListFileActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/ListFileActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$a;->b:Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$a;->b:Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-virtual {p1}, Landroid/app/ListActivity;->finish()V

    return-void
.end method
