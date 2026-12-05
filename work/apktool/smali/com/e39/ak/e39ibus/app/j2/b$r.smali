.class Lcom/e39/ak/e39ibus/app/j2/b$r;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->Z1(Landroid/widget/TextView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/TextView;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$r;->d:Lcom/e39/ak/e39ibus/app/j2/b;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$r;->b:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/j2/b$r;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$r;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/b$r;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
