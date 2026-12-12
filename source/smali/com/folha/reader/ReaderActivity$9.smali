.class Lcom/folha/reader/ReaderActivity$9;
.super Landroid/content/BroadcastReceiver;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/folha/reader/ReaderActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3083
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$9;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 3086
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$9;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->updateBattery(Landroid/content/Intent;)V
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$1800(Lcom/folha/reader/ReaderActivity;Landroid/content/Intent;)V

    .line 3087
    return-void
.end method
