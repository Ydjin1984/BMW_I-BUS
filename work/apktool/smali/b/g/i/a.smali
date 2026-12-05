.class public final synthetic Lb/g/i/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic a:Lb/g/i/a;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lb/g/i/a;

    invoke-direct {v0}, Lb/g/i/a;-><init>()V

    sput-object v0, Lb/g/i/a;->a:Lb/g/i/a;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, [B

    check-cast p2, [B

    invoke-static {p1, p2}, Lb/g/i/d;->f([B[B)I

    move-result p1

    return p1
.end method
