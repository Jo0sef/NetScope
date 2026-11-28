.class Lcom/jo0sef/netscope/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/jo0sef/netscope/Net$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/netscope/MainActivity;->startScan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/netscope/MainActivity;

.field final synthetic val$known:Ljava/util/Set;


# direct methods
.method constructor <init>(Lcom/jo0sef/netscope/MainActivity;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iput-object p2, p0, Lcom/jo0sef/netscope/MainActivity$1;->val$known:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$device$1(Lcom/jo0sef/netscope/Net$Dev;Lcom/jo0sef/netscope/Net$Dev;)I
    .locals 2

    .line 252
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    iget-wide p0, p1, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method


# virtual methods
.method public device(Lcom/jo0sef/netscope/Net$Dev;)V
    .locals 3

    .line 249
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$1;->val$known:Ljava/util/Set;

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v1}, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/netscope/MainActivity$1;Lcom/jo0sef/netscope/Net$Dev;Ljava/util/Set;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public done(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/jo0sef/netscope/Net$Dev;",
            ">;)V"
        }
    .end annotation

    .line 259
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/netscope/MainActivity$1;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$device$2$com-jo0sef-netscope-MainActivity$1(Lcom/jo0sef/netscope/Net$Dev;Ljava/util/Set;)V
    .locals 4

    .line 250
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-boolean p2, p1, Lcom/jo0sef/netscope/Net$Dev;->me:Z

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p1, Lcom/jo0sef/netscope/Net$Dev;->isNew:Z

    .line 251
    iget-object p2, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p2, p2, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    new-instance p2, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 253
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->devCount:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p2, p2, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 255
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-wide v0, v0, Lcom/jo0sef/netscope/MainActivity;->lastRebuild:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x190

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iput-wide p1, v0, Lcom/jo0sef/netscope/MainActivity;->lastRebuild:J

    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/MainActivity;->rebuildList()V

    :cond_1
    return-void
.end method

.method synthetic lambda$done$3$com-jo0sef-netscope-MainActivity$1(Ljava/util/List;)V
    .locals 6

    .line 260
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 261
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/netscope/Net$Dev;

    iget-wide v3, v2, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-boolean v2, v2, Lcom/jo0sef/netscope/Net$Dev;->isNew:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 262
    :cond_0
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 263
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 264
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/netscope/Net$Dev;

    iget-wide v4, v2, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v3, 0x1

    :cond_1
    iput-boolean v3, v2, Lcom/jo0sef/netscope/Net$Dev;->isNew:Z

    invoke-virtual {v2}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 265
    :cond_2
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "knownIPs"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 266
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->devCount:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->bonjour:Lcom/jo0sef/netscope/Net$Bonjour;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->bonjour:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Bonjour;->stop()V

    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/jo0sef/netscope/MainActivity;->bonjour:Lcom/jo0sef/netscope/Net$Bonjour;

    .line 268
    :cond_3
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iput-boolean v3, p1, Lcom/jo0sef/netscope/MainActivity;->scanning:Z

    .line 269
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->scanBtn:Landroid/widget/TextView;

    const-string v0, "Scan again"

    invoke-static {v0}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->scanBtn:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 270
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 271
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/MainActivity;->rebuildList()V

    .line 272
    :try_start_0
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->devList:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->performHapticFeedback(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method synthetic lambda$progress$0$com-jo0sef-netscope-MainActivity$1(F)V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public progress(F)V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/netscope/MainActivity$1;F)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
