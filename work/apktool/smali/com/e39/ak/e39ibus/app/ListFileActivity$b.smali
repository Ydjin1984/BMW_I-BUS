.class Lcom/e39/ak/e39ibus/app/ListFileActivity$b;
.super Ljava/lang/Object;
.source "ListFileActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/ListFileActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/ListFileActivity$c;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/ListFileActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/ListFileActivity;Lcom/e39/ak/e39ibus/app/ListFileActivity$c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$b;->b:Lcom/e39/ak/e39ibus/app/ListFileActivity;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$b;->a:Lcom/e39/ak/e39ibus/app/ListFileActivity$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$b;->b:Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-virtual {p1}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/ListView;->isItemChecked(I)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$b;->b:Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-virtual {p1}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    const/4 p4, 0x0

    invoke-virtual {p1, p3, p4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$b;->b:Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-virtual {p1}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, p3, p2}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 4
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$b;->a:Lcom/e39/ak/e39ibus/app/ListFileActivity$c;

    invoke-virtual {p1}, Landroid/widget/SimpleAdapter;->notifyDataSetChanged()V

    .line 5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "selected "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " count "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/ListFileActivity$b;->b:Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-virtual {p3}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/ListView;->getCheckedItemCount()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "ListView"

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p2
.end method
