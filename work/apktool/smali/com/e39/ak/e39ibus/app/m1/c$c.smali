.class Lcom/e39/ak/e39ibus/app/m1/c$c;
.super Ljava/lang/Object;
.source "SendLogFile.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/c;->a(Landroid/app/Activity;[Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/EditText;

.field final synthetic c:Landroid/widget/EditText;

.field final synthetic d:Landroid/widget/EditText;

.field final synthetic e:Landroid/app/Activity;

.field final synthetic f:Landroid/content/SharedPreferences;

.field final synthetic g:Landroid/app/AlertDialog;

.field final synthetic h:Landroid/widget/LinearLayout;

.field final synthetic i:Landroid/widget/ProgressBar;

.field final synthetic j:Z

.field final synthetic k:[Ljava/lang/String;

.field final synthetic l:Lcom/e39/ak/e39ibus/app/m1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/c;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Landroid/content/SharedPreferences;Landroid/app/AlertDialog;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Z[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->l:Lcom/e39/ak/e39ibus/app/m1/c;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->b:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->d:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->f:Landroid/content/SharedPreferences;

    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->g:Landroid/app/AlertDialog;

    iput-object p8, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->h:Landroid/widget/LinearLayout;

    iput-object p9, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->i:Landroid/widget/ProgressBar;

    iput-boolean p10, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->j:Z

    iput-object p11, p0, Lcom/e39/ak/e39ibus/app/m1/c$c;->k:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 17

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->b:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->H0:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v4, "VIN: "

    if-eqz v3, :cond_0

    .line 4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 5
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\nNachricht:\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->d:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    .line 8
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->b:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    .line 9
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->b:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 10
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->b:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x1

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 11
    new-instance v4, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    invoke-direct {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    const v8, 0x7f1202d6

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 12
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 13
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    .line 14
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 15
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x1

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 16
    new-instance v4, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    invoke-direct {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    const v8, 0x7f1202d5

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 17
    :cond_2
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/m1/c;->b(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 18
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    .line 19
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 20
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->c:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x1

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 21
    new-instance v4, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    invoke-direct {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    const v8, 0x7f1202d7

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 22
    :cond_3
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->d:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 23
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->d:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    .line 24
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->d:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 25
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->d:Landroid/widget/EditText;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const/4 v11, 0x1

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 26
    new-instance v4, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    invoke-direct {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    const v8, 0x7f1202d4

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_1

    .line 27
    :cond_4
    new-instance v4, Lcom/e39/ak/e39ibus/app/p028/d;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v8, v4

    invoke-direct/range {v8 .. v16}, Lcom/e39/ak/e39ibus/app/p028/d;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    invoke-virtual {v4, v7}, Lcom/e39/ak/e39ibus/app/p028/d;->h(Landroid/app/Activity;)Z

    move-result v4

    if-eqz v4, :cond_5

    const/4 v4, 0x1

    goto :goto_2

    .line 28
    :cond_5
    new-instance v4, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    invoke-direct {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    const v8, 0x7f120332

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :goto_1
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_6

    .line 29
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->f:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v7, "LogEmail"

    invoke-interface {v4, v7, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 30
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->f:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v7, "LogSender"

    invoke-interface {v4, v7, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    .line 31
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v6

    aput-object v3, v4, v5

    .line 32
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->g:Landroid/app/AlertDialog;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 33
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 34
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->h:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->i:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v1, Lcom/e39/ak/e39ibus/app/m1/b;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->e:Landroid/app/Activity;

    iget-boolean v3, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->j:Z

    invoke-direct {v1, v2, v4, v3}, Lcom/e39/ak/e39ibus/app/m1/b;-><init>(Landroid/app/Activity;[Ljava/lang/String;Z)V

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->k:[Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 36
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/m1/c$c;->g:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_6
    return-void
.end method
