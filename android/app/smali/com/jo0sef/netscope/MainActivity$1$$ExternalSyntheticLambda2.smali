.class public final synthetic Lcom/jo0sef/netscope/MainActivity$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/jo0sef/netscope/Net$Dev;

    check-cast p2, Lcom/jo0sef/netscope/Net$Dev;

    invoke-static {p1, p2}, Lcom/jo0sef/netscope/MainActivity$1;->lambda$device$1(Lcom/jo0sef/netscope/Net$Dev;Lcom/jo0sef/netscope/Net$Dev;)I

    move-result p1

    return p1
.end method
