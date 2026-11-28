.class public final synthetic Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jo0sef/netscope/Updater$CB;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda6;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda6;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda6;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final on(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda6;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda6;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/jo0sef/netscope/Updater$$ExternalSyntheticLambda6;->f$2:Ljava/lang/Runnable;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/jo0sef/netscope/Updater;->lambda$manual$6(Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
