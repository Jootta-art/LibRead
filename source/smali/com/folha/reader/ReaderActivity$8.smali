.class Lcom/folha/reader/ReaderActivity$8;
.super Landroid/speech/tts/UtteranceProgressListener;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderActivity;->setupTts()V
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

    .line 2024
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onDone$2$com-folha-reader-ReaderActivity$8(Ljava/lang/String;)V
    .registers 3

    .line 2034
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->onTtsDone(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/folha/reader/ReaderActivity;->access$1500(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onError$3$com-folha-reader-ReaderActivity$8(Ljava/lang/String;)V
    .registers 3

    .line 2038
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->onTtsError(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/folha/reader/ReaderActivity;->access$1400(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onError$4$com-folha-reader-ReaderActivity$8(Ljava/lang/String;)V
    .registers 3

    .line 2042
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->onTtsError(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/folha/reader/ReaderActivity;->access$1400(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onRangeStart$1$com-folha-reader-ReaderActivity$8(Ljava/lang/String;II)V
    .registers 5

    .line 2030
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->onTtsRange(Ljava/lang/String;II)V
    invoke-static {v0, p1, p2, p3}, Lcom/folha/reader/ReaderActivity;->access$1600(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;II)V

    return-void
.end method

.method synthetic lambda$onStart$0$com-folha-reader-ReaderActivity$8(Ljava/lang/String;)V
    .registers 3

    .line 2026
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->onTtsStart(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/folha/reader/ReaderActivity;->access$1700(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .registers 4

    .line 2034
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda4;-><init>(Lcom/folha/reader/ReaderActivity$8;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2035
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .registers 4

    .line 2038
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda1;-><init>(Lcom/folha/reader/ReaderActivity$8;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2039
    return-void
.end method

.method public onError(Ljava/lang/String;I)V
    .registers 4

    .line 2042
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda3;-><init>(Lcom/folha/reader/ReaderActivity$8;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2043
    return-void
.end method

.method public onRangeStart(Ljava/lang/String;III)V
    .registers 6

    .line 2030
    iget-object p4, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {p4}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object p4

    new-instance v0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;-><init>(Lcom/folha/reader/ReaderActivity$8;Ljava/lang/String;II)V

    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2031
    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .registers 4

    .line 2026
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda0;-><init>(Lcom/folha/reader/ReaderActivity$8;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2027
    return-void
.end method
