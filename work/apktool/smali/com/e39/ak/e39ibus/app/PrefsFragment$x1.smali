.class Lcom/e39/ak/e39ibus/app/PrefsFragment$x1;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->v2([Ljava/lang/String;[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$x1;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$x1;->b:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$x1;->b:[Ljava/lang/String;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->t([Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 2
    sput p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    const-wide p1, 0x2d5e42be38230125L    # 3.713816958498726E-90

    .line 3
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    return-void
.end method
