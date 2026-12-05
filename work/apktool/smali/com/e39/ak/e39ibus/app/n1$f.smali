.class Lcom/e39/ak/e39ibus/app/n1$f;
.super Ljava/lang/Object;
.source "HeightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/n1;->V1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/n1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/n1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$f;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$f;->b:Lcom/e39/ak/e39ibus/app/n1;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/e39/ak/e39ibus/app/n1;->A0:Z

    const p2, 0x7f090425

    .line 2
    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/n1;->X1(I)V

    return-void
.end method
