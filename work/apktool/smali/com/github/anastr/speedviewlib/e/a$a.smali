.class public final Lcom/github/anastr/speedviewlib/e/a$a;
.super Ljava/lang/Object;
.source "Section.kt"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/anastr/speedviewlib/e/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/github/anastr/speedviewlib/e/a;",
        ">;"
    }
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

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/e/a$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Parcel;)Lcom/github/anastr/speedviewlib/e/a;
    .locals 1

    const-string v0, "parcel"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lcom/github/anastr/speedviewlib/e/a;

    invoke-direct {v0, p1}, Lcom/github/anastr/speedviewlib/e/a;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public b(I)[Lcom/github/anastr/speedviewlib/e/a;
    .locals 0

    .line 1
    new-array p1, p1, [Lcom/github/anastr/speedviewlib/e/a;

    return-object p1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/e/a$a;->a(Landroid/os/Parcel;)Lcom/github/anastr/speedviewlib/e/a;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/e/a$a;->b(I)[Lcom/github/anastr/speedviewlib/e/a;

    move-result-object p1

    return-object p1
.end method
