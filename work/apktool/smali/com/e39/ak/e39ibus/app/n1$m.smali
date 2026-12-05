.class Lcom/e39/ak/e39ibus/app/n1$m;
.super Ljava/lang/Object;
.source "HeightControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$m;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$m;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    const v1, 0x7f080207

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method
