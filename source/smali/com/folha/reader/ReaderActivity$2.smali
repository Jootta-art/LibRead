.class Lcom/folha/reader/ReaderActivity$2;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderActivity;->bindViews()V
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

    .line 330
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$2;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 333
    if-eqz p3, :cond_25

    .line 334
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$2;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$400(Lcom/folha/reader/ReaderActivity;)Landroid/webkit/WebView;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "RC.goPage("

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 336
    :cond_25
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    .line 340
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$2;->this$0:Lcom/folha/reader/ReaderActivity;

    const/4 v0, 0x1

    # setter for: Lcom/folha/reader/ReaderActivity;->seeking:Z
    invoke-static {p1, v0}, Lcom/folha/reader/ReaderActivity;->access$502(Lcom/folha/reader/ReaderActivity;Z)Z

    .line 341
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    .line 345
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$2;->this$0:Lcom/folha/reader/ReaderActivity;

    const/4 v0, 0x0

    # setter for: Lcom/folha/reader/ReaderActivity;->seeking:Z
    invoke-static {p1, v0}, Lcom/folha/reader/ReaderActivity;->access$502(Lcom/folha/reader/ReaderActivity;Z)Z

    .line 346
    return-void
.end method
