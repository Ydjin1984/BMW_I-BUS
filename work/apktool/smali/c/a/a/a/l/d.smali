.class public Lc/a/a/a/l/d;
.super Lc/a/a/a/l/e$a;
.source "MPPointF.java"


# static fields
.field private static d:Lc/a/a/a/l/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc/a/a/a/l/e<",
            "Lc/a/a/a/l/d;",
            ">;"
        }
    .end annotation
.end field

.field public static final e:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lc/a/a/a/l/d;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public f:F

.field public g:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lc/a/a/a/l/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lc/a/a/a/l/d;-><init>(FF)V

    const/16 v1, 0x20

    invoke-static {v1, v0}, Lc/a/a/a/l/e;->a(ILc/a/a/a/l/e$a;)Lc/a/a/a/l/e;

    move-result-object v0

    sput-object v0, Lc/a/a/a/l/d;->d:Lc/a/a/a/l/e;

    const/high16 v1, 0x3f000000    # 0.5f

    .line 2
    invoke-virtual {v0, v1}, Lc/a/a/a/l/e;->g(F)V

    .line 3
    new-instance v0, Lc/a/a/a/l/d$a;

    invoke-direct {v0}, Lc/a/a/a/l/d$a;-><init>()V

    sput-object v0, Lc/a/a/a/l/d;->e:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/a/a/a/l/e$a;-><init>()V

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 0

    .line 2
    invoke-direct {p0}, Lc/a/a/a/l/e$a;-><init>()V

    .line 3
    iput p1, p0, Lc/a/a/a/l/d;->f:F

    .line 4
    iput p2, p0, Lc/a/a/a/l/d;->g:F

    return-void
.end method

.method public static b()Lc/a/a/a/l/d;
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/l/d;->d:Lc/a/a/a/l/e;

    invoke-virtual {v0}, Lc/a/a/a/l/e;->b()Lc/a/a/a/l/e$a;

    move-result-object v0

    check-cast v0, Lc/a/a/a/l/d;

    return-object v0
.end method

.method public static c(FF)Lc/a/a/a/l/d;
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/l/d;->d:Lc/a/a/a/l/e;

    invoke-virtual {v0}, Lc/a/a/a/l/e;->b()Lc/a/a/a/l/e$a;

    move-result-object v0

    check-cast v0, Lc/a/a/a/l/d;

    .line 2
    iput p0, v0, Lc/a/a/a/l/d;->f:F

    .line 3
    iput p1, v0, Lc/a/a/a/l/d;->g:F

    return-object v0
.end method

.method public static d(Lc/a/a/a/l/d;)Lc/a/a/a/l/d;
    .locals 2

    .line 1
    sget-object v0, Lc/a/a/a/l/d;->d:Lc/a/a/a/l/e;

    invoke-virtual {v0}, Lc/a/a/a/l/e;->b()Lc/a/a/a/l/e$a;

    move-result-object v0

    check-cast v0, Lc/a/a/a/l/d;

    .line 2
    iget v1, p0, Lc/a/a/a/l/d;->f:F

    iput v1, v0, Lc/a/a/a/l/d;->f:F

    .line 3
    iget p0, p0, Lc/a/a/a/l/d;->g:F

    iput p0, v0, Lc/a/a/a/l/d;->g:F

    return-object v0
.end method

.method public static f(Lc/a/a/a/l/d;)V
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/l/d;->d:Lc/a/a/a/l/e;

    invoke-virtual {v0, p0}, Lc/a/a/a/l/e;->c(Lc/a/a/a/l/e$a;)V

    return-void
.end method


# virtual methods
.method protected a()Lc/a/a/a/l/e$a;
    .locals 2

    .line 1
    new-instance v0, Lc/a/a/a/l/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lc/a/a/a/l/d;-><init>(FF)V

    return-object v0
.end method

.method public e(Landroid/os/Parcel;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lc/a/a/a/l/d;->f:F

    .line 2
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lc/a/a/a/l/d;->g:F

    return-void
.end method
