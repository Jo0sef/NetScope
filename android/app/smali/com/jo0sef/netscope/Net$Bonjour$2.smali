.class Lcom/jo0sef/netscope/Net$Bonjour$2;
.super Ljava/lang/Object;
.source "Net.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/netscope/Net$Bonjour;->pump()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/netscope/Net$Bonjour;


# direct methods
.method constructor <init>(Lcom/jo0sef/netscope/Net$Bonjour;)V
    .locals 0

    .line 356
    iput-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 1

    .line 357
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object p1, p1, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    const/4 v0, 0x0

    iput-boolean v0, p2, Lcom/jo0sef/netscope/Net$Bonjour;->resolving:Z

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Bonjour;->pump()V

    return-void

    :catchall_0
    move-exception p2

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 6

    .line 360
    :try_start_0
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v0

    .line 361
    instance-of v1, v0, Ljava/net/Inet4Address;

    if-eqz v1, :cond_6

    .line 362
    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 363
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    .line 364
    :goto_0
    iget-object v3, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v3, v3, Lcom/jo0sef/netscope/Net$Bonjour;->names:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1

    const-string v5, ""

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    iget-object v3, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v3, v3, Lcom/jo0sef/netscope/Net$Bonjour;->types:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-nez v3, :cond_2

    .line 366
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-static {v3}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    iget-object v4, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v4, v4, Lcom/jo0sef/netscope/Net$Bonjour;->types:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    :cond_2
    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 369
    :try_start_1
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 370
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 371
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    const-string v3, ""

    goto :goto_3

    :cond_4
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 372
    :goto_3
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    const-string v4, "deviceid"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "mac"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "macaddress"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_2

    .line 373
    :cond_5
    new-instance v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const-string v4, "UTF-8"

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2d

    const/16 v4, 0x3a

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 374
    invoke-static {v2}, Lcom/jo0sef/netscope/Net;->validMac(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v3, v3, Lcom/jo0sef/netscope/Net$Bonjour;->macs:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 380
    :catch_0
    :catchall_0
    :cond_6
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object p1, p1, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    monitor-enter p1

    :try_start_2
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/jo0sef/netscope/Net$Bonjour;->resolving:Z

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Bonjour;->pump()V

    return-void

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method
