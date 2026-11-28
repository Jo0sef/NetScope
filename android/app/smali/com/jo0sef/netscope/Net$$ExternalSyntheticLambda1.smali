.class public final synthetic Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/netscope/Net$Dev;

.field public final synthetic f$1:Lcom/jo0sef/netscope/Net$Bonjour;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/netscope/Net$Dev;Lcom/jo0sef/netscope/Net$Bonjour;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;->f$0:Lcom/jo0sef/netscope/Net$Dev;

    iput-object p2, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;->f$1:Lcom/jo0sef/netscope/Net$Bonjour;

    iput-object p3, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;->f$0:Lcom/jo0sef/netscope/Net$Dev;

    iget-object v1, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;->f$1:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v2, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/jo0sef/netscope/Net;->lambda$scan$3(Lcom/jo0sef/netscope/Net$Dev;Lcom/jo0sef/netscope/Net$Bonjour;Landroid/content/Context;)V

    return-void
.end method
