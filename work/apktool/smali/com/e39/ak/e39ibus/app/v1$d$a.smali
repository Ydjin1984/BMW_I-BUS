.class Lcom/e39/ak/e39ibus/app/v1$d$a;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1$d;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1$d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1$d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$d$a;->b:Lcom/e39/ak/e39ibus/app/v1$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    if-nez p2, :cond_0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$d$a;->b:Lcom/e39/ak/e39ibus/app/v1$d;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/v1;->m2(Z)V

    goto :goto_0

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$d$a;->b:Lcom/e39/ak/e39ibus/app/v1$d;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1$d;->b:Lcom/e39/ak/e39ibus/app/v1;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/v1;->m2(Z)V

    :goto_0
    return-void
.end method
