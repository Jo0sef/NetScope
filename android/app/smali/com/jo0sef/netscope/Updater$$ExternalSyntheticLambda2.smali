.class public final synthetic Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda2;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda2;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lcom/jo0sef/netscope/Updater;->lambda$download$4(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/app/Activity;)V

    return-void
.end method
