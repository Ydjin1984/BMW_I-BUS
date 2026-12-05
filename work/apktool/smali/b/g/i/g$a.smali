.class public Lb/g/i/g$a;
.super Ljava/lang/Object;
.source "FontsContractCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/g/i/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:I

.field private final b:[Lb/g/i/g$b;


# direct methods
.method public constructor <init>(I[Lb/g/i/g$b;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lb/g/i/g$a;->a:I

    .line 3
    iput-object p2, p0, Lb/g/i/g$a;->b:[Lb/g/i/g$b;

    return-void
.end method

.method static a(I[Lb/g/i/g$b;)Lb/g/i/g$a;
    .locals 1

    .line 1
    new-instance v0, Lb/g/i/g$a;

    invoke-direct {v0, p0, p1}, Lb/g/i/g$a;-><init>(I[Lb/g/i/g$b;)V

    return-object v0
.end method


# virtual methods
.method public b()[Lb/g/i/g$b;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/g/i/g$a;->b:[Lb/g/i/g$b;

    return-object v0
.end method

.method public c()I
    .locals 1

    .line 1
    iget v0, p0, Lb/g/i/g$a;->a:I

    return v0
.end method
