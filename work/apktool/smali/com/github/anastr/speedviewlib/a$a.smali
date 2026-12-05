.class public final enum Lcom/github/anastr/speedviewlib/a$a;
.super Ljava/lang/Enum;
.source "Gauge.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/anastr/speedviewlib/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/github/anastr/speedviewlib/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum c:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum d:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum e:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum f:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum g:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum h:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum i:Lcom/github/anastr/speedviewlib/a$a;

.field public static final enum j:Lcom/github/anastr/speedviewlib/a$a;

.field private static final synthetic k:[Lcom/github/anastr/speedviewlib/a$a;


# instance fields
.field private final l:F

.field private final m:F

.field private final n:F

.field private final o:F

.field private final p:I

.field private final q:I


# direct methods
.method static constructor <clinit>()V
    .locals 20

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/github/anastr/speedviewlib/a$a;

    new-instance v10, Lcom/github/anastr/speedviewlib/a$a;

    const-string v2, "TOP_LEFT"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x1

    move-object v1, v10

    .line 1
    invoke-direct/range {v1 .. v9}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v10, Lcom/github/anastr/speedviewlib/a$a;->b:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v1, 0x0

    aput-object v10, v0, v1

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v12, "TOP_CENTER"

    const/4 v13, 0x1

    const/high16 v14, 0x3f000000    # 0.5f

    const/4 v15, 0x0

    const/high16 v16, 0x3f000000    # 0.5f

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    move-object v11, v1

    .line 2
    invoke-direct/range {v11 .. v19}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->c:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v4, "TOP_RIGHT"

    const/4 v5, 0x2

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x1

    move-object v3, v1

    .line 3
    invoke-direct/range {v3 .. v11}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->d:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v4, "LEFT"

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/high16 v7, 0x3f000000    # 0.5f

    const/4 v8, 0x0

    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v10, 0x1

    const/4 v11, 0x0

    move-object v3, v1

    .line 4
    invoke-direct/range {v3 .. v11}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->e:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v4, "CENTER"

    const/4 v5, 0x4

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v10, 0x0

    move-object v3, v1

    .line 5
    invoke-direct/range {v3 .. v11}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->f:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v4, "RIGHT"

    const/4 v5, 0x5

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, -0x1

    move-object v3, v1

    .line 6
    invoke-direct/range {v3 .. v11}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->g:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v4, "BOTTOM_LEFT"

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    const/4 v11, -0x1

    move-object v3, v1

    .line 7
    invoke-direct/range {v3 .. v11}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->h:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v4, "BOTTOM_CENTER"

    const/4 v5, 0x7

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v10, 0x0

    move-object v3, v1

    .line 8
    invoke-direct/range {v3 .. v11}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->i:Lcom/github/anastr/speedviewlib/a$a;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/github/anastr/speedviewlib/a$a;

    const-string v4, "BOTTOM_RIGHT"

    const/16 v5, 0x8

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, -0x1

    move-object v3, v1

    .line 9
    invoke-direct/range {v3 .. v11}, Lcom/github/anastr/speedviewlib/a$a;-><init>(Ljava/lang/String;IFFFFII)V

    sput-object v1, Lcom/github/anastr/speedviewlib/a$a;->j:Lcom/github/anastr/speedviewlib/a$a;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sput-object v0, Lcom/github/anastr/speedviewlib/a$a;->k:[Lcom/github/anastr/speedviewlib/a$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IFFFFII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFFII)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/github/anastr/speedviewlib/a$a;->l:F

    iput p4, p0, Lcom/github/anastr/speedviewlib/a$a;->m:F

    iput p5, p0, Lcom/github/anastr/speedviewlib/a$a;->n:F

    iput p6, p0, Lcom/github/anastr/speedviewlib/a$a;->o:F

    iput p7, p0, Lcom/github/anastr/speedviewlib/a$a;->p:I

    iput p8, p0, Lcom/github/anastr/speedviewlib/a$a;->q:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/github/anastr/speedviewlib/a$a;
    .locals 1

    const-class v0, Lcom/github/anastr/speedviewlib/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/github/anastr/speedviewlib/a$a;

    return-object p0
.end method

.method public static values()[Lcom/github/anastr/speedviewlib/a$a;
    .locals 1

    sget-object v0, Lcom/github/anastr/speedviewlib/a$a;->k:[Lcom/github/anastr/speedviewlib/a$a;

    invoke-virtual {v0}, [Lcom/github/anastr/speedviewlib/a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/github/anastr/speedviewlib/a$a;

    return-object v0
.end method


# virtual methods
.method public final a()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a$a;->o:F

    return v0
.end method

.method public final c()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a$a;->p:I

    return v0
.end method

.method public final d()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a$a;->q:I

    return v0
.end method

.method public final f()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a$a;->n:F

    return v0
.end method

.method public final g()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a$a;->l:F

    return v0
.end method

.method public final h()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a$a;->m:F

    return v0
.end method
