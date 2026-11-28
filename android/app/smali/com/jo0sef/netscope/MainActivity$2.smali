.class Lcom/jo0sef/netscope/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/jo0sef/netscope/Speed$CB;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/netscope/MainActivity;->startSpeed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/netscope/MainActivity;

.field final synthetic val$phase:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jo0sef/netscope/MainActivity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 442
    iput-object p1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iput-object p2, p0, Lcom/jo0sef/netscope/MainActivity$2;->val$phase:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lcom/jo0sef/netscope/Speed$Result;)V
    .locals 9

    const-string v0, "speedHistory"

    .line 451
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    invoke-virtual {v1}, Lcom/jo0sef/netscope/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 452
    iget-wide v1, p1, Lcom/jo0sef/netscope/Speed$Result;->ping:D

    const-wide/16 v3, 0x0

    cmpl-double v1, v1, v3

    const-string v2, "%.1f"

    if-ltz v1, :cond_0

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->sPing:Landroid/widget/TextView;

    iget-wide v5, p1, Lcom/jo0sef/netscope/Speed$Result;->ping:D

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->sJit:Landroid/widget/TextView;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v6, p1, Lcom/jo0sef/netscope/Speed$Result;->jitter:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v2, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 453
    :cond_0
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->sDl:Landroid/widget/TextView;

    iget-wide v5, p1, Lcom/jo0sef/netscope/Speed$Result;->down:D

    cmpl-double v5, v5, v3

    const-string v6, "\u2014"

    if-lez v5, :cond_1

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v7, p1, Lcom/jo0sef/netscope/Speed$Result;->down:D

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v2, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_1
    move-object v5, v6

    :goto_0
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 454
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->sUl:Landroid/widget/TextView;

    iget-wide v7, p1, Lcom/jo0sef/netscope/Speed$Result;->up:D

    cmpl-double v3, v7, v3

    if-lez v3, :cond_2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v4, p1, Lcom/jo0sef/netscope/Speed$Result;->up:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    :cond_2
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 455
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->gauge:Lcom/jo0sef/netscope/UI$Gauge;

    iget-wide v2, p1, Lcom/jo0sef/netscope/Speed$Result;->down:D

    iget-object v4, p1, Lcom/jo0sef/netscope/Speed$Result;->err:Ljava/lang/String;

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v5, p1, Lcom/jo0sef/netscope/Speed$Result;->err:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/jo0sef/netscope/MainActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_3
    iget-object v4, p1, Lcom/jo0sef/netscope/Speed$Result;->server:Ljava/lang/String;

    const-string v5, "Done"

    if-eqz v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/jo0sef/netscope/Speed$Result;->server:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_4
    move-object v4, v5

    :goto_1
    invoke-virtual {v1, v2, v3, v4}, Lcom/jo0sef/netscope/UI$Gauge;->set(DLjava/lang/String;)V

    .line 456
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->speedBtn:Landroid/widget/TextView;

    const-string v2, "Test again"

    invoke-static {v2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->speedBtn:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 458
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v2, v2, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "[]"

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 459
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "ts"

    .line 460
    iget-wide v4, p1, Lcom/jo0sef/netscope/Speed$Result;->ts:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "down"

    iget-wide v4, p1, Lcom/jo0sef/netscope/Speed$Result;->down:D

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "up"

    iget-wide v4, p1, Lcom/jo0sef/netscope/Speed$Result;->up:D

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "ping"

    iget-wide v4, p1, Lcom/jo0sef/netscope/Speed$Result;->ping:D

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "jitter"

    iget-wide v4, p1, Lcom/jo0sef/netscope/Speed$Result;->jitter:D

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 461
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const/4 v2, 0x0

    .line 462
    :goto_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x7

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_5

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 463
    :cond_5
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, v1, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 465
    :catch_0
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/MainActivity;->showHistory()V

    return-void
.end method

.method public live(D)V
    .locals 3

    .line 449
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$2;->val$phase:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v2, "Ping"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->gauge:Lcom/jo0sef/netscope/UI$Gauge;

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity$2;->val$phase:[Ljava/lang/String;

    aget-object v1, v2, v1

    const-string v2, "Download"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Download  Mbps"

    goto :goto_0

    :cond_0
    const-string v1, "Upload  Mbps"

    :goto_0
    invoke-virtual {v0, p1, p2, v1}, Lcom/jo0sef/netscope/UI$Gauge;->set(DLjava/lang/String;)V

    :cond_1
    return-void
.end method

.method public phase(Ljava/lang/String;)V
    .locals 7

    .line 444
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$2;->val$phase:[Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 445
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->gauge:Lcom/jo0sef/netscope/UI$Gauge;

    const-string v1, "Ping"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "Download"

    if-eqz v1, :cond_0

    const-string v1, "Measuring latency\u2026"

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "Download  Mbps"

    goto :goto_0

    :cond_1
    const-string v1, "Upload  Mbps"

    :goto_0
    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4, v1}, Lcom/jo0sef/netscope/UI$Gauge;->set(DLjava/lang/String;)V

    .line 446
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "%.1f"

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->speed:Lcom/jo0sef/netscope/Speed;

    iget-object v0, v0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iget-wide v5, v0, Lcom/jo0sef/netscope/Speed$Result;->ping:D

    cmpl-double v0, v5, v3

    if-ltz v0, :cond_2

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->sPing:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v2, v2, Lcom/jo0sef/netscope/MainActivity;->speed:Lcom/jo0sef/netscope/Speed;

    iget-object v2, v2, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iget-wide v5, v2, Lcom/jo0sef/netscope/Speed$Result;->ping:D

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v0, v0, Lcom/jo0sef/netscope/MainActivity;->sJit:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v5, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v5, v5, Lcom/jo0sef/netscope/MainActivity;->speed:Lcom/jo0sef/netscope/Speed;

    iget-object v5, v5, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iget-wide v5, v5, Lcom/jo0sef/netscope/Speed$Result;->jitter:D

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v1, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    const-string v0, "Upload"

    .line 447
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->speed:Lcom/jo0sef/netscope/Speed;

    iget-object p1, p1, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iget-wide v5, p1, Lcom/jo0sef/netscope/Speed$Result;->down:D

    cmpl-double p1, v5, v3

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object p1, p1, Lcom/jo0sef/netscope/MainActivity;->sDl:Landroid/widget/TextView;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity$2;->this$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v2, v2, Lcom/jo0sef/netscope/MainActivity;->speed:Lcom/jo0sef/netscope/Speed;

    iget-object v2, v2, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iget-wide v2, v2, Lcom/jo0sef/netscope/Speed$Result;->down:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method
