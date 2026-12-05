.class final Lcom/jetradarmobile/snowfall/SnowfallView$a;
.super Landroid/os/HandlerThread;
.source "SnowfallView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jetradarmobile/snowfall/SnowfallView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field static final synthetic b:[Le/w/f;


# instance fields
.field private final c:Le/d;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Le/w/f;

    new-instance v1, Le/t/d/p;

    const-class v2, Lcom/jetradarmobile/snowfall/SnowfallView$a;

    invoke-static {v2}, Le/t/d/t;->a(Ljava/lang/Class;)Le/w/b;

    move-result-object v2

    const-string v3, "handler"

    const-string v4, "getHandler()Landroid/os/Handler;"

    invoke-direct {v1, v2, v3, v4}, Le/t/d/p;-><init>(Le/w/c;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Le/t/d/t;->d(Le/t/d/o;)Le/w/e;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/jetradarmobile/snowfall/SnowfallView$a;->b:[Le/w/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "SnowflakesComputations"

    .line 1
    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 2
    new-instance v0, Lcom/jetradarmobile/snowfall/SnowfallView$a$a;

    invoke-direct {v0, p0}, Lcom/jetradarmobile/snowfall/SnowfallView$a$a;-><init>(Lcom/jetradarmobile/snowfall/SnowfallView$a;)V

    invoke-static {v0}, Le/e;->a(Le/t/c/a;)Le/d;

    move-result-object v0

    iput-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView$a;->c:Le/d;

    .line 3
    invoke-virtual {p0}, Landroid/os/HandlerThread;->start()V

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Handler;
    .locals 3

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView$a;->c:Le/d;

    sget-object v1, Lcom/jetradarmobile/snowfall/SnowfallView$a;->b:[Le/w/f;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Le/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    return-object v0
.end method
