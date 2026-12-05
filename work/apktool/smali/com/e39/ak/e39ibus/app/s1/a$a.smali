.class Lcom/e39/ak/e39ibus/app/s1/a$a;
.super Ljava/lang/Object;
.source "AppListFragment.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s1/a;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/e39/ak/e39ibus/app/s1/c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/s1/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s1/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s1/a$a;->a:Lcom/e39/ak/e39ibus/app/s1/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/e39/ak/e39ibus/app/s1/c;Lcom/e39/ak/e39ibus/app/s1/c;)I
    .locals 0

    .line 1
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lcom/e39/ak/e39ibus/app/s1/c;

    check-cast p2, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-virtual {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/s1/a$a;->a(Lcom/e39/ak/e39ibus/app/s1/c;Lcom/e39/ak/e39ibus/app/s1/c;)I

    move-result p1

    return p1
.end method
