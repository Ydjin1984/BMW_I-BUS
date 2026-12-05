.class Lcom/onegravity/colorpicker/a$a;
.super Ljava/lang/Object;
.source "ColorPicker.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onegravity/colorpicker/a;->n()I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/onegravity/colorpicker/a;


# direct methods
.method constructor <init>(Lcom/onegravity/colorpicker/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/a$a;->b:Lcom/onegravity/colorpicker/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/onegravity/colorpicker/a$a;->b:Lcom/onegravity/colorpicker/a;

    invoke-static {p1}, Lcom/onegravity/colorpicker/a;->c(Lcom/onegravity/colorpicker/a;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/onegravity/colorpicker/a;->d(Lcom/onegravity/colorpicker/a;I)V

    return-void
.end method
