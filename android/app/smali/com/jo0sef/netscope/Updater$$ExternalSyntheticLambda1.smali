.class public final synthetic Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Lcom/jo0sef/netscope/Updater$CB;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/content/SharedPreferences;Lcom/jo0sef/netscope/Updater$CB;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda1;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda1;->f$2:Lcom/jo0sef/netscope/Updater$CB;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda1;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda1;->f$2:Lcom/jo0sef/netscope/Updater$CB;

    invoke-static {v0, v1, v2}, Lcom/jo0sef/netscope/Updater;->lambda$check$1(Ljava/lang/String;Landroid/content/SharedPreferences;Lcom/jo0sef/netscope/Updater$CB;)V

    return-void
.end method
