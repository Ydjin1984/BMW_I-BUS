.class public Lcom/e39/ak/e39ibus/app/r1/e;
.super Ljava/lang/Object;
.source "LightsInfos.java"


# instance fields
.field a:Landroid/content/Context;

.field b:[Ljava/lang/String;

.field c:[Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/e;->a:Landroid/content/Context;

    .line 3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f03000e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/e;->b:[Ljava/lang/String;

    .line 4
    array-length p1, p1

    new-array p1, p1, [Z

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    return-void
.end method
