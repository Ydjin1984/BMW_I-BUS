.class Lcom/e39/ak/e39ibus/app/j2/e$k;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e;->f2(Landroid/widget/Button;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$k;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->Y0:Z

    const/4 v0, 0x0

    const v1, 0x7f1204c1

    const/4 v2, 0x1

    if-nez p1, :cond_0

    .line 2
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->X0:Z

    .line 3
    :try_start_0
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->T0()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 4
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 5
    :goto_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e$k;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->X0:Z

    goto :goto_2

    .line 6
    :cond_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->X0:Z

    .line 7
    :try_start_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->U0()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 8
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 9
    :goto_1
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e$k;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->X0:Z

    :goto_2
    return-void
.end method
