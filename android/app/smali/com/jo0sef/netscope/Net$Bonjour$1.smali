.class Lcom/jo0sef/netscope/Net$Bonjour$1;
.super Ljava/lang/Object;
.source "Net.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/netscope/Net$Bonjour;->start(Landroid/content/Context;)V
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

    .line 339
    iput-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$1;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour$1;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v0, v0, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/jo0sef/netscope/Net$Bonjour$1;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v1, v1, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$1;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Bonjour;->pump()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method
