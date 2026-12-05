.class public Lcom/e39/ak/e39ibus/app/x0;
.super Ljava/lang/Object;
.source "CD_Changer.java"


# static fields
.field static a:Z = false

.field static b:Z = false


# instance fields
.field c:Z

.field d:Ljava/lang/String;

.field e:I

.field f:I

.field g:[Z

.field h:Ljava/util/Timer;

.field i:Ljava/util/TimerTask;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    const-string v1, ""

    .line 3
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/x0;->d:Ljava/lang/String;

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/x0;->e:I

    .line 5
    iput v0, p0, Lcom/e39/ak/e39ibus/app/x0;->f:I

    const/4 v0, 0x6

    new-array v0, v0, [Z

    .line 6
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/x0;->g:[Z

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method


# virtual methods
.method public a(I)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x7

    new-array v0, v0, [I

    const/16 v1, 0x68

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x5

    aput v3, v0, v1

    const/4 v4, 0x2

    const/16 v5, 0x18

    aput v5, v0, v4

    const/4 v4, 0x3

    const/16 v5, 0x38

    aput v5, v0, v4

    const/4 v4, 0x4

    const/4 v5, 0x6

    aput v5, v0, v4

    aput p1, v0, v3

    aput v2, v0, v5

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x0;->g:[Z

    sub-int/2addr p1, v1

    aget-boolean p1, v0, p1

    if-eqz p1, :cond_0

    const-string p1, ""

    return-object p1

    :cond_0
    const-string p1, "NO DISC"

    return-object p1
.end method

.method public b(I)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/x0;->g:[Z

    array-length v3, v2

    if-ge v1, v3, :cond_1

    const/4 v3, 0x1

    shl-int v4, v3, v1

    and-int v5, p1, v4

    if-ne v5, v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 2
    :goto_1
    aput-boolean v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public c(II)Ljava/lang/String;
    .locals 2

    .line 1
    iput p1, p0, Lcom/e39/ak/e39ibus/app/x0;->f:I

    .line 2
    iput p2, p0, Lcom/e39/ak/e39ibus/app/x0;->e:I

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CD "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "-"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/16 v0, 0xa

    if-ge p2, v0, :cond_0

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "0"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 6
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7
    :goto_0
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x0;->d:Ljava/lang/String;

    return-object p1
.end method

.method public d(I)V
    .locals 4

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4
    :cond_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x39

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    .line 5
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    goto :goto_0

    .line 6
    :cond_1
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    .line 7
    :goto_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x32

    if-ne p1, v0, :cond_2

    .line 8
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    goto :goto_1

    .line 9
    :cond_2
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    :goto_1
    return-void
.end method

.method public e()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x4
        0x1
        0x0
    .end array-data
.end method

.method public f()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x4
        0x0
        0x0
    .end array-data
.end method

.method public g()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x3
        0x18
        0x1
        0x0
    .end array-data
.end method

.method public h()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0xa
        0x0
        0x0
    .end array-data
.end method

.method public i()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x2
        0x0
        0x0
    .end array-data
.end method

.method public j()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0xa
        0x1
        0x0
    .end array-data
.end method

.method public k()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x8
        0x0
        0x0
    .end array-data
.end method

.method public l()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x8
        0x1
        0x0
    .end array-data
.end method

.method public m()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x3
        0x0
        0x0
    .end array-data
.end method

.method public n()V
    .locals 7

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/x0;->b:Z

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/x0;->h:Ljava/util/Timer;

    .line 3
    new-instance v2, Lcom/e39/ak/e39ibus/app/x0$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/x0$a;-><init>(Lcom/e39/ak/e39ibus/app/x0;)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/x0;->i:Ljava/util/TimerTask;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/x0;->h:Ljava/util/Timer;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x2710

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    const/4 v0, 0x1

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/x0;->b:Z

    :cond_0
    return-void
.end method

.method public o()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public p()V
    .locals 2

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x5
        0x18
        0x38
        0x1
        0x0
        0x0
    .end array-data
.end method
