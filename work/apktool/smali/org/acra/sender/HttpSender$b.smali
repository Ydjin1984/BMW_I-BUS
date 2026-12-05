.class final Lorg/acra/sender/HttpSender$b;
.super Le/t/d/j;
.source "HttpSender.kt"

# interfaces
.implements Le/t/c/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/sender/HttpSender;->a(Landroid/content/Context;Lorg/acra/data/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/a<",
        "Lorg/acra/attachment/a;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lorg/acra/sender/HttpSender$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/acra/sender/HttpSender$b;

    invoke-direct {v0}, Lorg/acra/sender/HttpSender$b;-><init>()V

    sput-object v0, Lorg/acra/sender/HttpSender$b;->c:Lorg/acra/sender/HttpSender$b;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/acra/sender/HttpSender$b;->g()Lorg/acra/attachment/a;

    move-result-object v0

    return-object v0
.end method

.method public final g()Lorg/acra/attachment/a;
    .locals 1

    .line 1
    new-instance v0, Lorg/acra/attachment/b;

    invoke-direct {v0}, Lorg/acra/attachment/b;-><init>()V

    return-object v0
.end method
