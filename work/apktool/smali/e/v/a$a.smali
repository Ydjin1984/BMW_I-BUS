.class public final Le/v/a$a;
.super Ljava/lang/Object;
.source "Progressions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Le/v/a;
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

    invoke-direct {p0}, Le/v/a$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(III)Le/v/a;
    .locals 1

    .line 1
    new-instance v0, Le/v/a;

    invoke-direct {v0, p1, p2, p3}, Le/v/a;-><init>(III)V

    return-object v0
.end method
