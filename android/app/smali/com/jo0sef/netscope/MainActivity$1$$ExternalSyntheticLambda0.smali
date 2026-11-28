.class public final synthetic Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/netscope/MainActivity$1;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/netscope/MainActivity$1;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/netscope/MainActivity$1;

    iput p2, p0, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda0;->f$1:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/netscope/MainActivity$1;

    iget v1, p0, Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda0;->f$1:F

    invoke-virtual {v0, v1}, Lcom/jo0sef/netscope/MainActivity$1;->lambda$progress$0$com-jo0sef-netscope-MainActivity$1(F)V

    return-void
.end method
