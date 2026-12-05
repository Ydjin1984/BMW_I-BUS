.class final Lcom/jetradarmobile/snowfall/d$c;
.super Le/t/d/j;
.source "Snowflake.kt"

# interfaces
.implements Le/t/c/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jetradarmobile/snowfall/d;-><init>(Lcom/jetradarmobile/snowfall/d$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/a<",
        "Lcom/jetradarmobile/snowfall/c;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lcom/jetradarmobile/snowfall/d$c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/jetradarmobile/snowfall/d$c;

    invoke-direct {v0}, Lcom/jetradarmobile/snowfall/d$c;-><init>()V

    sput-object v0, Lcom/jetradarmobile/snowfall/d$c;->c:Lcom/jetradarmobile/snowfall/d$c;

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
    invoke-virtual {p0}, Lcom/jetradarmobile/snowfall/d$c;->g()Lcom/jetradarmobile/snowfall/c;

    move-result-object v0

    return-object v0
.end method

.method public final g()Lcom/jetradarmobile/snowfall/c;
    .locals 1

    .line 1
    new-instance v0, Lcom/jetradarmobile/snowfall/c;

    invoke-direct {v0}, Lcom/jetradarmobile/snowfall/c;-><init>()V

    return-object v0
.end method
