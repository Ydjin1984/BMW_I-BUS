.class public final Lh/d$a;
.super Ljava/lang/Object;
.source "ByteString.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Le/t/d/g;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Lh/d$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final varargs a([B)Lh/d;
    .locals 1

    const-string v0, "data"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p1}, Lh/h/a;->h([B)Lh/d;

    move-result-object p1

    return-object p1
.end method
