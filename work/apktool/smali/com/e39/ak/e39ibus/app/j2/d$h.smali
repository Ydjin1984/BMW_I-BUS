.class Lcom/e39/ak/e39ibus/app/j2/d$h;
.super Ljava/lang/Object;
.source "OBDFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/d;->Y1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/d$h;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/d$h;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/j2/d;->W1()V

    return-void
.end method
