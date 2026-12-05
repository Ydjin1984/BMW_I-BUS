.class public final synthetic Lcom/github/anastr/speedviewlib/e/d/b;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:[I

.field public static final synthetic b:[I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 10

    invoke-static {}, Lcom/github/anastr/speedviewlib/e/d/a$a;->values()[Lcom/github/anastr/speedviewlib/e/d/a$a;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/github/anastr/speedviewlib/e/d/b;->a:[I

    sget-object v1, Lcom/github/anastr/speedviewlib/e/d/a$a;->b:Lcom/github/anastr/speedviewlib/e/d/a$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/4 v3, 0x1

    aput v3, v0, v2

    sget-object v2, Lcom/github/anastr/speedviewlib/e/d/a$a;->c:Lcom/github/anastr/speedviewlib/e/d/a$a;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/4 v5, 0x2

    aput v5, v0, v4

    sget-object v4, Lcom/github/anastr/speedviewlib/e/d/a$a;->d:Lcom/github/anastr/speedviewlib/e/d/a$a;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    const/4 v7, 0x3

    aput v7, v0, v6

    sget-object v6, Lcom/github/anastr/speedviewlib/e/d/a$a;->e:Lcom/github/anastr/speedviewlib/e/d/a$a;

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    const/4 v9, 0x4

    aput v9, v0, v8

    invoke-static {}, Lcom/github/anastr/speedviewlib/e/d/a$a;->values()[Lcom/github/anastr/speedviewlib/e/d/a$a;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/github/anastr/speedviewlib/e/d/b;->b:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v3, v0, v1

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v5, v0, v1

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v7, v0, v1

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v9, v0, v1

    return-void
.end method
