.class Lcom/e39/ak/e39ibus/app/m1/a$e$b;
.super Ljava/lang/Object;
.source "ExpertFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/a$e;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/widget/ArrayAdapter;

.field final synthetic b:Landroid/content/SharedPreferences;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/m1/a$e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/a$e;Landroid/widget/ArrayAdapter;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->c:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->a:Landroid/widget/ArrayAdapter;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->b:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 2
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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->a:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/ArrayAdapter;->remove(Ljava/lang/Object;)V

    const-wide p1, 0x2d5e95b738230125L    # 3.753594353478733E-90

    .line 2
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p3, 0x0

    .line 3
    :goto_0
    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->a:Landroid/widget/ArrayAdapter;

    invoke-virtual {p4}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p4

    if-ge p3, p4, :cond_1

    if-lez p3, :cond_0

    .line 4
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e95b638230125L    # 3.753592480808191E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 5
    :cond_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->a:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 6
    :cond_1
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->b:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-wide p4, 0x2d5e95b038230125L    # 3.7535812447849397E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$b;->c:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p1

    const-wide p3, 0x2d5e95a138230125L    # 3.7535531547268115E-90

    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 p1, 0x1

    return p1
.end method
