.class Lcom/e39/ak/e39ibus/app/r1/f$i;
.super Ljava/lang/Object;
.source "ServiceInfoFragment.java"

# interfaces
.implements Landroid/widget/NumberPicker$OnValueChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/f;->Y1(Landroid/widget/TextView;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:[Ljava/lang/String;

.field final synthetic c:Landroid/widget/CheckBox;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/r1/f;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/f;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/CheckBox;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->b:[Ljava/lang/String;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->c:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChange(Landroid/widget/NumberPicker;II)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->a:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "KM"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->b:[Ljava/lang/String;

    aget-object p3, v0, p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$i;->c:Landroid/widget/CheckBox;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
