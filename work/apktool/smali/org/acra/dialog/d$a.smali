.class final Lorg/acra/dialog/d$a;
.super Le/t/d/j;
.source "CrashReportDialogHelper.kt"

# interfaces
.implements Le/t/c/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/dialog/d;-><init>(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/a<",
        "Lorg/acra/data/b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic c:Lorg/acra/dialog/d;


# direct methods
.method constructor <init>(Lorg/acra/dialog/d;)V
    .locals 0

    iput-object p1, p0, Lorg/acra/dialog/d$a;->c:Lorg/acra/dialog/d;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/acra/dialog/d$a;->g()Lorg/acra/data/b;

    move-result-object v0

    return-object v0
.end method

.method public final g()Lorg/acra/data/b;
    .locals 2

    .line 1
    :try_start_0
    new-instance v0, Lorg/acra/file/c;

    invoke-direct {v0}, Lorg/acra/file/c;-><init>()V

    iget-object v1, p0, Lorg/acra/dialog/d$a;->c:Lorg/acra/dialog/d;

    invoke-static {v1}, Lorg/acra/dialog/d;->a(Lorg/acra/dialog/d;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/acra/file/c;->a(Ljava/io/File;)Lorg/acra/data/b;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 2
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
