.class Lcom/e39/ak/e39ibus/app/r1/g$d;
.super Ljava/lang/Object;
.source "VehicleInfoFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/g;->U1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[I

.field final synthetic c:Landroid/content/SharedPreferences;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;[ILandroid/content/SharedPreferences;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->d:Lcom/e39/ak/e39ibus/app/r1/g;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->b:[I

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->c:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->b:[I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->c:Landroid/content/SharedPreferences;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->d:Lcom/e39/ak/e39ibus/app/r1/g;

    const v0, 0x7f12022f

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->c:Landroid/content/SharedPreferences;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g$d;->d:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    .line 4
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p2

    new-array p2, p2, [Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 5
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Set Prog"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->t([Ljava/lang/String;)V

    :cond_0
    return-void
.end method
