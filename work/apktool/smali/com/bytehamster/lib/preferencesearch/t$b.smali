.class public Lcom/bytehamster/lib/preferencesearch/t$b;
.super Ljava/lang/Object;
.source "SearchConfiguration.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytehamster/lib/preferencesearch/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/bytehamster/lib/preferencesearch/t$b;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private b:Ljava/lang/String;

.field private final c:I

.field private final d:Lcom/bytehamster/lib/preferencesearch/t;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/bytehamster/lib/preferencesearch/t$b$a;

    invoke-direct {v0}, Lcom/bytehamster/lib/preferencesearch/t$b$a;-><init>()V

    sput-object v0, Lcom/bytehamster/lib/preferencesearch/t$b;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(ILcom/bytehamster/lib/preferencesearch/t;)V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 4
    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->b:Ljava/lang/String;

    .line 5
    iput p1, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->c:I

    .line 6
    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->d:Lcom/bytehamster/lib/preferencesearch/t;

    return-void
.end method

.method synthetic constructor <init>(ILcom/bytehamster/lib/preferencesearch/t;Lcom/bytehamster/lib/preferencesearch/t$a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/bytehamster/lib/preferencesearch/t$b;-><init>(ILcom/bytehamster/lib/preferencesearch/t;)V

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 8
    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->b:Ljava/lang/String;

    .line 9
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->b:Ljava/lang/String;

    .line 10
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->c:I

    const/4 p1, 0x0

    .line 11
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->d:Lcom/bytehamster/lib/preferencesearch/t;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/bytehamster/lib/preferencesearch/t$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/t$b;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method j()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->b:Ljava/lang/String;

    return-object v0
.end method

.method k()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->c:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2
    iget p2, p0, Lcom/bytehamster/lib/preferencesearch/t$b;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
