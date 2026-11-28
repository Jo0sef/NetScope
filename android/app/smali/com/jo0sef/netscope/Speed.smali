.class public Lcom/jo0sef/netscope/Speed;
.super Ljava/lang/Object;
.source "Speed.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/netscope/Speed$Result;,
        Lcom/jo0sef/netscope/Speed$CB;,
        Lcom/jo0sef/netscope/Speed$Run;
    }
.end annotation


# static fields
.field static final DL:[[Ljava/lang/String;

.field static final UL:[[Ljava/lang/String;


# instance fields
.field final cb:Lcom/jo0sef/netscope/Speed$CB;

.field volatile lastErr:Ljava/lang/String;

.field final main:Landroid/os/Handler;

.field final res:Lcom/jo0sef/netscope/Speed$Result;

.field volatile running:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "https://speed.cloudflare.com/__down?bytes=25000000"

    const-string v1, "Cloudflare"

    .line 21
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "https://cachefly.cachefly.net/10mb.test"

    const-string v3, "CacheFly"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "https://ash-speed.hetzner.com/100MB.bin"

    const-string v4, "Hetzner"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://download.thinkbroadband.com/10MB.zip"

    const-string v5, "ThinkBroadband"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v2, v3, v4}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/netscope/Speed;->DL:[[Ljava/lang/String;

    const-string v0, "https://speed.cloudflare.com/__up"

    .line 26
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://httpbin.org/post"

    const-string v2, "httpbin"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/netscope/Speed;->UL:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/jo0sef/netscope/Speed$CB;)V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jo0sef/netscope/Speed;->main:Landroid/os/Handler;

    .line 19
    new-instance v0, Lcom/jo0sef/netscope/Speed$Result;

    invoke-direct {v0}, Lcom/jo0sef/netscope/Speed$Result;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    .line 28
    iput-object p1, p0, Lcom/jo0sef/netscope/Speed;->cb:Lcom/jo0sef/netscope/Speed$CB;

    return-void
.end method

.method static synthetic lambda$pingStage$4(Ljava/util/List;)V
    .locals 15

    const-string v0, "?"

    const-string v1, "1.1.1.1"

    const-string v2, "8.8.8.8"

    .line 73
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x6

    const/4 v5, 0x2

    if-ge v3, v5, :cond_3

    .line 74
    aget-object v6, v1, v3

    move v7, v2

    move v8, v7

    :goto_1
    if-ge v7, v4, :cond_1

    if-ge v8, v5, :cond_1

    const/4 v9, 0x1

    .line 77
    invoke-static {v6, v9}, Lcom/jo0sef/netscope/Net;->ping(Ljava/lang/String;I)D

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmpl-double v11, v9, v11

    if-ltz v11, :cond_0

    .line 78
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-interface {p0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_0
    add-int/lit8 v8, v8, 0x1

    :goto_2
    const-wide/16 v9, 0x78

    .line 79
    :try_start_0
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 81
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x3

    if-lt v4, v5, :cond_2

    return-void

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 83
    :cond_3
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "https://www.gstatic.com/generate_204"

    const-string v3, "https://speed.cloudflare.com/__down?bytes=0"

    .line 84
    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    move v3, v2

    :goto_3
    if-ge v3, v5, :cond_8

    .line 85
    aget-object v6, v1, v3

    move v7, v2

    move v8, v7

    :goto_4
    if-ge v7, v4, :cond_6

    if-ge v8, v5, :cond_6

    .line 88
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    .line 90
    :try_start_1
    new-instance v11, Ljava/net/URL;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_4

    const-string v13, "&"

    goto :goto_5

    :cond_4
    move-object v13, v0

    :goto_5
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "r="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v11

    check-cast v11, Ljava/net/HttpURLConnection;

    const/16 v12, 0x9c4

    .line 91
    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v11, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 92
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    if-lez v7, :cond_5

    .line 93
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    sub-long/2addr v11, v9

    long-to-double v9, v11

    const-wide v11, 0x412e848000000000L    # 1000000.0

    div-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-interface {p0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    add-int/lit8 v8, v8, 0x1

    :cond_5
    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 96
    :cond_6
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    return-void

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_8
    return-void
.end method


# virtual methods
.method synthetic lambda$measure$5$com-jo0sef-netscope-Speed(Lcom/jo0sef/netscope/Speed$Run;ZLjava/lang/String;)V
    .locals 0

    .line 118
    invoke-virtual {p0, p1, p2, p3}, Lcom/jo0sef/netscope/Speed;->worker(Lcom/jo0sef/netscope/Speed$Run;ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$measure$6$com-jo0sef-netscope-Speed(D)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/jo0sef/netscope/Speed;->cb:Lcom/jo0sef/netscope/Speed$CB;

    invoke-interface {v0, p1, p2}, Lcom/jo0sef/netscope/Speed$CB;->live(D)V

    return-void
.end method

.method synthetic lambda$run$0$com-jo0sef-netscope-Speed()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/jo0sef/netscope/Speed;->cb:Lcom/jo0sef/netscope/Speed$CB;

    const-string v1, "Ping"

    invoke-interface {v0, v1}, Lcom/jo0sef/netscope/Speed$CB;->phase(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$run$1$com-jo0sef-netscope-Speed()V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/jo0sef/netscope/Speed;->cb:Lcom/jo0sef/netscope/Speed$CB;

    const-string v1, "Download"

    invoke-interface {v0, v1}, Lcom/jo0sef/netscope/Speed$CB;->phase(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$run$2$com-jo0sef-netscope-Speed()V
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/jo0sef/netscope/Speed;->cb:Lcom/jo0sef/netscope/Speed$CB;

    const-string v1, "Upload"

    invoke-interface {v0, v1}, Lcom/jo0sef/netscope/Speed$CB;->phase(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$run$3$com-jo0sef-netscope-Speed()V
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/jo0sef/netscope/Speed;->cb:Lcom/jo0sef/netscope/Speed$CB;

    iget-object v1, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    invoke-interface {v0, v1}, Lcom/jo0sef/netscope/Speed$CB;->done(Lcom/jo0sef/netscope/Speed$Result;)V

    return-void
.end method

.method measure(ZLjava/lang/String;D)D
    .locals 32

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 114
    new-instance v2, Lcom/jo0sef/netscope/Speed$Run;

    invoke-direct {v2}, Lcom/jo0sef/netscope/Speed$Run;-><init>()V

    .line 116
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x4

    const/4 v7, 0x1

    if-ge v5, v6, :cond_0

    .line 118
    new-instance v6, Ljava/lang/Thread;

    new-instance v8, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda6;

    move-object/from16 v9, p2

    invoke-direct {v8, v0, v2, v1, v9}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/netscope/Speed;Lcom/jo0sef/netscope/Speed$Run;ZLjava/lang/String;)V

    invoke-direct {v6, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 119
    invoke-virtual {v6, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 121
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    move-wide v10, v5

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    :goto_1
    const-wide/16 v18, 0xc8

    .line 125
    :try_start_0
    invoke-static/range {v18 .. v19}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    :catch_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v18

    .line 127
    iget-object v3, v2, Lcom/jo0sef/netscope/Speed$Run;->bytes:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7

    move-wide/from16 v22, v12

    sub-long v12, v18, v5

    long-to-double v12, v12

    const-wide v24, 0x412e848000000000L    # 1000000.0

    div-double v26, v12, v24

    const-wide/16 v20, 0x0

    cmp-long v3, v7, v20

    if-nez v3, :cond_2

    if-eqz v1, :cond_1

    const/16 v3, 0x2710

    goto :goto_2

    :cond_1
    const/16 v3, 0xfa0

    :goto_2
    move-wide/from16 v28, v5

    int-to-double v5, v3

    cmpl-double v3, v26, v5

    if-lez v3, :cond_3

    const/4 v3, 0x1

    .line 129
    iput-boolean v3, v2, Lcom/jo0sef/netscope/Speed$Run;->cancelled:Z

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    return-wide v1

    :cond_2
    move-wide/from16 v28, v5

    :cond_3
    sub-long v5, v7, v14

    long-to-double v5, v5

    const-wide/high16 v14, 0x4020000000000000L    # 8.0

    mul-double/2addr v5, v14

    div-double v5, v5, v24

    sub-long v9, v18, v10

    long-to-double v9, v9

    const-wide v30, 0x41cdcd6500000000L    # 1.0E9

    div-double v9, v9, v30

    const-wide v14, 0x3fa999999999999aL    # 0.05

    .line 130
    invoke-static {v14, v15, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    div-double/2addr v5, v9

    .line 133
    new-instance v3, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, v5, v6}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/netscope/Speed;D)V

    invoke-virtual {v0, v3}, Lcom/jo0sef/netscope/Speed;->post(Ljava/lang/Runnable;)V

    if-nez v4, :cond_4

    const-wide v5, 0x4097700000000000L    # 1500.0

    cmpl-double v3, v26, v5

    if-lez v3, :cond_4

    move-wide/from16 v16, v7

    move-wide/from16 v22, v18

    const/4 v4, 0x1

    :cond_4
    const-wide v5, 0x408f400000000000L    # 1000.0

    mul-double v5, v5, p3

    cmpl-double v3, v26, v5

    if-ltz v3, :cond_6

    if-eqz v4, :cond_5

    sub-long v3, v18, v22

    long-to-double v3, v3

    const-wide v5, 0x41bdcd6500000000L    # 5.0E8

    cmpl-double v1, v3, v5

    if-lez v1, :cond_5

    sub-long v7, v7, v16

    long-to-double v5, v7

    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    mul-double/2addr v5, v9

    div-double v5, v5, v24

    div-double v3, v3, v30

    div-double/2addr v5, v3

    goto :goto_3

    :cond_5
    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    long-to-double v3, v7

    mul-double/2addr v3, v9

    div-double v3, v3, v24

    const-wide v5, 0x3fb999999999999aL    # 0.1

    div-double v12, v12, v30

    .line 136
    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    div-double v5, v3, v5

    :goto_3
    const/4 v3, 0x1

    .line 140
    iput-boolean v3, v2, Lcom/jo0sef/netscope/Speed$Run;->cancelled:Z

    return-wide v5

    :cond_6
    move-wide v14, v7

    move-wide/from16 v10, v18

    move-wide/from16 v12, v22

    move-wide/from16 v5, v28

    const/4 v7, 0x1

    goto/16 :goto_1
.end method

.method pingStage()V
    .locals 13

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 72
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 100
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const-wide/16 v2, 0x2710

    .line 101
    :try_start_0
    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    :catch_0
    monitor-enter v0

    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 104
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 106
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide v2, 0x41cdcd6500000000L    # 1.0E9

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    goto :goto_0

    :cond_0
    const-wide/16 v4, 0x0

    const/4 v0, 0x1

    move v6, v0

    move-wide v7, v4

    .line 107
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v6, v9, :cond_1

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Double;

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    add-int/lit8 v11, v6, -0x1

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Double;

    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    sub-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    add-double/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 108
    :cond_1
    iget-object v6, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iput-wide v2, v6, Lcom/jo0sef/netscope/Speed$Result;->ping:D

    iget-object v2, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v0, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v0

    int-to-double v0, v1

    div-double v4, v7, v0

    :cond_2
    iput-wide v4, v2, Lcom/jo0sef/netscope/Speed$Result;->jitter:D

    :cond_3
    return-void

    :catchall_0
    move-exception v1

    .line 103
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method post(Ljava/lang/Runnable;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/jo0sef/netscope/Speed;->main:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method run()V
    .locals 12

    const/4 v0, 0x0

    .line 40
    :try_start_0
    new-instance v1, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/netscope/Speed;)V

    invoke-virtual {p0, v1}, Lcom/jo0sef/netscope/Speed;->post(Ljava/lang/Runnable;)V

    .line 41
    invoke-virtual {p0}, Lcom/jo0sef/netscope/Speed;->pingStage()V

    .line 43
    iget-object v1, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/jo0sef/netscope/Speed$Result;->down:D

    const/4 v1, 0x0

    move v4, v0

    move-object v5, v1

    .line 45
    :goto_0
    sget-object v6, Lcom/jo0sef/netscope/Speed;->DL:[[Ljava/lang/String;

    array-length v7, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "no server reachable"

    const/4 v9, 0x1

    if-ge v4, v7, :cond_2

    .line 46
    :try_start_1
    new-instance v5, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/netscope/Speed;)V

    invoke-virtual {p0, v5}, Lcom/jo0sef/netscope/Speed;->post(Ljava/lang/Runnable;)V

    .line 47
    iput-object v1, p0, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    .line 48
    aget-object v5, v6, v4

    aget-object v5, v5, v0

    const-wide/high16 v10, 0x4022000000000000L    # 9.0

    invoke-virtual {p0, v0, v5, v10, v11}, Lcom/jo0sef/netscope/Speed;->measure(ZLjava/lang/String;D)D

    move-result-wide v10

    cmpl-double v5, v10, v2

    if-ltz v5, :cond_0

    .line 49
    iget-object v5, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iput-wide v10, v5, Lcom/jo0sef/netscope/Speed$Result;->down:D

    iget-object v5, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    aget-object v4, v6, v4

    aget-object v4, v4, v9

    iput-object v4, v5, Lcom/jo0sef/netscope/Speed$Result;->server:Ljava/lang/String;

    move-object v5, v1

    goto :goto_1

    .line 50
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Download failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    if-eqz v6, :cond_1

    iget-object v8, p0, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    :cond_1
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    move v4, v0

    move-object v6, v1

    .line 54
    :goto_2
    sget-object v7, Lcom/jo0sef/netscope/Speed;->UL:[[Ljava/lang/String;

    array-length v10, v7

    if-ge v4, v10, :cond_5

    .line 55
    new-instance v6, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/netscope/Speed;)V

    invoke-virtual {p0, v6}, Lcom/jo0sef/netscope/Speed;->post(Ljava/lang/Runnable;)V

    .line 56
    iput-object v1, p0, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    .line 57
    aget-object v6, v7, v4

    aget-object v6, v6, v0

    const-wide/high16 v10, 0x4020000000000000L    # 8.0

    invoke-virtual {p0, v9, v6, v10, v11}, Lcom/jo0sef/netscope/Speed;->measure(ZLjava/lang/String;D)D

    move-result-wide v6

    cmpl-double v10, v6, v2

    if-ltz v10, :cond_3

    .line 58
    iget-object v2, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    iput-wide v6, v2, Lcom/jo0sef/netscope/Speed$Result;->up:D

    goto :goto_4

    .line 59
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Upload failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    if-eqz v7, :cond_4

    iget-object v7, p0, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    goto :goto_3

    :cond_4
    move-object v7, v8

    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    move-object v1, v6

    .line 61
    :goto_4
    iget-object v2, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    if-eqz v5, :cond_6

    goto :goto_5

    :cond_6
    move-object v5, v1

    :goto_5
    iput-object v5, v2, Lcom/jo0sef/netscope/Speed$Result;->err:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v1

    .line 63
    iget-object v2, p0, Lcom/jo0sef/netscope/Speed;->res:Lcom/jo0sef/netscope/Speed$Result;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/jo0sef/netscope/Speed$Result;->err:Ljava/lang/String;

    .line 65
    :goto_6
    iput-boolean v0, p0, Lcom/jo0sef/netscope/Speed;->running:Z

    .line 66
    new-instance v0, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/netscope/Speed;)V

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Speed;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method start()V
    .locals 2

    .line 31
    iget-boolean v0, p0, Lcom/jo0sef/netscope/Speed;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/jo0sef/netscope/Speed;->running:Z

    .line 33
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/netscope/Speed;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method worker(Lcom/jo0sef/netscope/Speed$Run;ZLjava/lang/String;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    const-string v4, "?"

    const/high16 v5, 0x10000

    new-array v6, v5, [B

    .line 146
    :cond_0
    :goto_0
    iget-boolean v0, v2, Lcom/jo0sef/netscope/Speed$Run;->cancelled:Z

    if-nez v0, :cond_f

    const/4 v7, 0x0

    .line 149
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1

    const-string v8, ""

    goto :goto_2

    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2

    const-string v9, "&"

    goto :goto_1

    :cond_2
    move-object v9, v4

    :goto_1
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "r="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_2
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 150
    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v0, 0x1770

    .line 151
    :try_start_1
    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    if-eqz p2, :cond_3

    const/16 v0, 0x3a98

    goto :goto_3

    :cond_3
    const/16 v0, 0x1388

    :goto_3
    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v7, "Server error "

    if-eqz p2, :cond_8

    :try_start_2
    const-string v13, "POST"

    .line 154
    invoke-virtual {v8, v13}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v13, 0x1

    invoke-virtual {v8, v13}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-wide/32 v13, 0x40000

    .line 155
    invoke-virtual {v8, v13, v14}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V

    const-string v15, "Content-Type"

    const-string v9, "application/octet-stream"

    .line 156
    invoke-virtual {v8, v15, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-wide/16 v16, 0x0

    :goto_4
    cmp-long v10, v16, v13

    if-gez v10, :cond_4

    .line 159
    :try_start_3
    iget-boolean v10, v2, Lcom/jo0sef/netscope/Speed$Run;->cancelled:Z

    if-nez v10, :cond_4

    int-to-long v11, v5

    sub-long v0, v13, v16

    invoke-static {v11, v12, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x0

    invoke-virtual {v9, v6, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v11, v0

    add-long v16, v16, v11

    move v0, v1

    move-object/from16 v1, p0

    goto :goto_4

    .line 160
    :cond_4
    iget-boolean v0, v2, Lcom/jo0sef/netscope/Speed$Run;->cancelled:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_6

    if-eqz v8, :cond_5

    .line 173
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-void

    .line 161
    :cond_6
    :try_start_4
    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 162
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_7

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_7

    .line 163
    iget-object v0, v2, Lcom/jo0sef/netscope/Speed$Run;->bytes:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v13, v14}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-object/from16 v1, p0

    goto :goto_6

    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v1, p0

    :try_start_5
    iput-object v0, v1, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    const-wide/16 v9, 0x1f4

    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_9

    :catch_0
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_a

    .line 165
    :cond_8
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v9, 0xc8

    if-lt v0, v9, :cond_b

    const/16 v9, 0x12c

    if-lt v0, v9, :cond_9

    goto :goto_7

    .line 167
    :cond_9
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 169
    :goto_5
    iget-boolean v7, v2, Lcom/jo0sef/netscope/Speed$Run;->cancelled:Z

    if-nez v7, :cond_a

    invoke-virtual {v0, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_a

    iget-object v9, v2, Lcom/jo0sef/netscope/Speed$Run;->bytes:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v10, v7

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    goto :goto_5

    :cond_a
    :goto_6
    if-eqz v8, :cond_0

    goto :goto_8

    .line 166
    :cond_b
    :goto_7
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;

    const-wide/16 v9, 0x1f4

    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v8, :cond_0

    .line 173
    :goto_8
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    :goto_9
    move-object v7, v8

    goto :goto_d

    :catch_1
    move-exception v0

    :goto_a
    move-object v7, v8

    goto :goto_b

    :catchall_2
    move-exception v0

    goto :goto_d

    :catch_2
    move-exception v0

    .line 172
    :goto_b
    :try_start_6
    iget-boolean v8, v2, Lcom/jo0sef/netscope/Speed$Run;->cancelled:Z

    if-nez v8, :cond_d

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_c

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_c
    iput-object v0, v1, Lcom/jo0sef/netscope/Speed;->lastErr:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const-wide/16 v8, 0x190

    :try_start_7
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catch_3
    :cond_d
    if-eqz v7, :cond_0

    .line 173
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_0

    :goto_d
    if-eqz v7, :cond_e

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_e
    throw v0

    :cond_f
    return-void
.end method
