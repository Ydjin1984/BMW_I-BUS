.class Lcom/e39/ak/e39ibus/app/m1/a$d;
.super Ljava/lang/Object;
.source "ExpertFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/a;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/m1/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$d;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5e95e338230125L    # 3.7536767509825754E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/m1/a;->g0:Ljava/lang/String;

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$d;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/m1/a;->i0:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->clear()V

    return-void
.end method
