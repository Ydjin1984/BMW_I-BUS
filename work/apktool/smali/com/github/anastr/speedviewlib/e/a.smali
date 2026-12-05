.class public final Lcom/github/anastr/speedviewlib/e/a;
.super Ljava/lang/Object;
.source "Section.kt"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/anastr/speedviewlib/e/a$a;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/github/anastr/speedviewlib/e/a$a;


# instance fields
.field private b:Lcom/github/anastr/speedviewlib/a;

.field private c:F

.field private d:F

.field private e:F

.field private f:F

.field private g:I

.field private h:Lcom/github/anastr/speedviewlib/e/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/github/anastr/speedviewlib/e/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/github/anastr/speedviewlib/e/a$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lcom/github/anastr/speedviewlib/e/a;->CREATOR:Lcom/github/anastr/speedviewlib/e/a$a;

    return-void
.end method

.method public constructor <init>(FFIFLcom/github/anastr/speedviewlib/e/b;)V
    .locals 1

    const-string v0, "style"

    invoke-static {p5, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p4, p0, Lcom/github/anastr/speedviewlib/e/a;->c:F

    .line 3
    iput p1, p0, Lcom/github/anastr/speedviewlib/e/a;->e:F

    .line 4
    iput p2, p0, Lcom/github/anastr/speedviewlib/e/a;->f:F

    .line 5
    iput p3, p0, Lcom/github/anastr/speedviewlib/e/a;->g:I

    .line 6
    iput-object p5, p0, Lcom/github/anastr/speedviewlib/e/a;->h:Lcom/github/anastr/speedviewlib/e/b;

    return-void
.end method

.method public synthetic constructor <init>(FFIFLcom/github/anastr/speedviewlib/e/b;ILe/t/d/g;)V
    .locals 6

    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    const/4 p4, 0x0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    move v4, p4

    :goto_0
    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    .line 7
    sget-object p5, Lcom/github/anastr/speedviewlib/e/b;->c:Lcom/github/anastr/speedviewlib/e/b;

    :cond_1
    move-object v5, p5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/e/a;-><init>(FFIFLcom/github/anastr/speedviewlib/e/b;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 7

    const-string v0, "parcel"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v3

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v5

    invoke-virtual {p1}, Landroid/os/Parcel;->readSerializable()Ljava/io/Serializable;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object v6, v0

    check-cast v6, Lcom/github/anastr/speedviewlib/e/b;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/github/anastr/speedviewlib/e/a;-><init>(FFIFLcom/github/anastr/speedviewlib/e/b;)V

    .line 9
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/e/a;->n(F)V

    return-void

    .line 10
    :cond_0
    new-instance p1, Le/l;

    const-string v0, "null cannot be cast to non-null type com.github.anastr.speedviewlib.components.Style"

    invoke-direct {p1, v0}, Le/l;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final j()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Lcom/github/anastr/speedviewlib/e/a;->b:Lcom/github/anastr/speedviewlib/a;

    return-void
.end method

.method public final k()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/a;->f:F

    return v0
.end method

.method public final l()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/a;->e:F

    return v0
.end method

.method public final m(Lcom/github/anastr/speedviewlib/a;)Lcom/github/anastr/speedviewlib/e/a;
    .locals 1

    const-string v0, "gauge"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/a;->b:Lcom/github/anastr/speedviewlib/a;

    return-object p0
.end method

.method public final n(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/e/a;->d:F

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/e/a;->b:Lcom/github/anastr/speedviewlib/a;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/a;->v()V

    :cond_0
    return-void
.end method

.method public final o(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/e/a;->c:F

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/e/a;->b:Lcom/github/anastr/speedviewlib/a;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/a;->v()V

    :cond_0
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    const-string p2, "parcel"

    invoke-static {p1, p2}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/a;->l()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/a;->k()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 3
    iget p2, p0, Lcom/github/anastr/speedviewlib/e/a;->g:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4
    iget p2, p0, Lcom/github/anastr/speedviewlib/e/a;->c:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 5
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/e/a;->h:Lcom/github/anastr/speedviewlib/e/b;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeSerializable(Ljava/io/Serializable;)V

    .line 6
    iget p2, p0, Lcom/github/anastr/speedviewlib/e/a;->d:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method
