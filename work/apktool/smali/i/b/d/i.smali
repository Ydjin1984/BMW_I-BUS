.class public Li/b/d/i;
.super Ljava/lang/Object;
.source "ContentEncryptionKeys.java"


# instance fields
.field private final a:[B

.field private final b:[B


# direct methods
.method public constructor <init>([B[B)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Li/b/d/i;->a:[B

    if-nez p2, :cond_0

    .line 3
    sget-object p2, Li/b/j/b;->a:[B

    :cond_0
    iput-object p2, p0, Li/b/d/i;->b:[B

    return-void
.end method
