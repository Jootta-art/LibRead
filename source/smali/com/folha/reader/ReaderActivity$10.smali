.class Lcom/folha/reader/ReaderActivity$10;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 3093
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$10;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 3096
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$10;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->updateChapterEstimate()V
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$1900(Lcom/folha/reader/ReaderActivity;)V

    .line 3097
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$10;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x4e20

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3098
    return-void
.end method
