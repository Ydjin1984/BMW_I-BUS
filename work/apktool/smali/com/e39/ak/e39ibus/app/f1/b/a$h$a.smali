.class Lcom/e39/ak/e39ibus/app/f1/b/a$h$a;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a$h;->onProgressChanged(Landroid/widget/SeekBar;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/f1/b/a$h;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a$h;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h$a;->c:Lcom/e39/ak/e39ibus/app/f1/b/a$h;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h$a;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h$a;->b:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f1/a;->c(I)V

    return-void
.end method
