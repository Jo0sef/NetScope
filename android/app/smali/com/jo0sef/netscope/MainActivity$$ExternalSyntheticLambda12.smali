.class public final synthetic Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/netscope/MainActivity;

.field public final synthetic f$1:Lcom/jo0sef/netscope/Net$Dev;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/netscope/MainActivity;Lcom/jo0sef/netscope/Net$Dev;Landroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/jo0sef/netscope/MainActivity;

    iput-object p2, p0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;->f$1:Lcom/jo0sef/netscope/Net$Dev;

    iput-object p3, p0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/jo0sef/netscope/MainActivity;

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;->f$1:Lcom/jo0sef/netscope/Net$Dev;

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Lcom/jo0sef/netscope/MainActivity;->lambda$openDevice$11$com-jo0sef-netscope-MainActivity(Lcom/jo0sef/netscope/Net$Dev;Landroid/widget/TextView;)V

    return-void
.end method
