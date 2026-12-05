.class Lcom/e39/ak/e39ibus/app/v1$e0;
.super Ljava/lang/Object;
.source "LightControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/v1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "e0"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$e0;->a:Ljava/lang/String;

    .line 3
    iput p2, p0, Lcom/e39/ak/e39ibus/app/v1$e0;->b:I

    .line 4
    iput-boolean p3, p0, Lcom/e39/ak/e39ibus/app/v1$e0;->c:Z

    return-void
.end method
