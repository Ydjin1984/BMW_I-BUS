.class Lcom/e39/ak/e39ibus/app/f2$c;
.super Ljava/lang/Object;
.source "MyAdapterSpinnerLight.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/f2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field private a:Landroid/widget/TextView;

.field private b:Landroid/widget/CheckBox;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/f2;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/f2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$c;->c:Lcom/e39/ak/e39ibus/app/f2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/f2;Lcom/e39/ak/e39ibus/app/f2$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/f2$c;-><init>(Lcom/e39/ak/e39ibus/app/f2;)V

    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/TextView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/f2$c;->a:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/f2$c;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$c;->a:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/f2$c;->b:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic d(Lcom/e39/ak/e39ibus/app/f2$c;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$c;->b:Landroid/widget/CheckBox;

    return-object p1
.end method
