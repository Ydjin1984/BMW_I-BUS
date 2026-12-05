.class Lcom/e39/ak/e39ibus/app/p2/a$a;
.super Ljava/lang/Object;
.source "PermissionRequests.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p2/a;->c()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p2/a$a;->b:Lcom/e39/ak/e39ibus/app/p2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p2/a$a;->b:Lcom/e39/ak/e39ibus/app/p2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p2/a;->a:Landroid/app/Activity;

    const-string p2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroidx/core/app/b;->m(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method
