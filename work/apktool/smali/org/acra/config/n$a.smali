.class public final Lorg/acra/config/n$a;
.super Ljava/lang/Object;
.source "RetryPolicy.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/acra/config/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private final a:Lorg/acra/sender/g;

.field private final b:Lorg/acra/sender/h;


# direct methods
.method public constructor <init>(Lorg/acra/sender/g;Lorg/acra/sender/h;)V
    .locals 1

    const-string v0, "sender"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "exception"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/config/n$a;->a:Lorg/acra/sender/g;

    iput-object p2, p0, Lorg/acra/config/n$a;->b:Lorg/acra/sender/h;

    return-void
.end method


# virtual methods
.method public final a()Lorg/acra/sender/h;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/n$a;->b:Lorg/acra/sender/h;

    return-object v0
.end method

.method public final b()Lorg/acra/sender/g;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/n$a;->a:Lorg/acra/sender/g;

    return-object v0
.end method
