.class Lcom/onegravity/colorpreference/c;
.super Ljava/lang/Object;
.source "ColorUtils.java"


# direct methods
.method static a(Landroid/content/Context;Lcom/onegravity/colorpreference/a$a;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/onegravity/colorpreference/e;->a(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/onegravity/colorpreference/a;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/onegravity/colorpreference/a;->a(Lcom/onegravity/colorpreference/a$a;)V

    :cond_0
    return-void
.end method

.method static b(ILandroid/content/Context;)[I
    .locals 5

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    const/4 p1, 0x0

    .line 3
    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 4
    array-length v2, v0

    goto :goto_1

    :cond_1
    array-length v2, p0

    .line 5
    :goto_1
    new-array v3, v2, [I

    :goto_2
    if-ge p1, v2, :cond_3

    if-eqz v1, :cond_2

    .line 6
    aget-object v4, v0, p1

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    goto :goto_3

    :cond_2
    aget v4, p0, p1

    :goto_3
    aput v4, v3, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_3
    return-object v3
.end method
