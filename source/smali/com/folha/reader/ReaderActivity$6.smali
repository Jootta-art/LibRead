.class Lcom/folha/reader/ReaderActivity$6;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderActivity;->showFloatControls(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/ReaderActivity;

.field final synthetic val$musicBtn:Z

.field final synthetic val$volVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/TextView;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1572
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$6;->this$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$6;->val$volVal:Landroid/widget/TextView;

    iput-boolean p3, p0, Lcom/folha/reader/ReaderActivity$6;->val$musicBtn:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 1575
    if-nez p3, :cond_3

    return-void

    .line 1576
    :cond_3
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$6;->val$volVal:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "%"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1577
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity$6;->val$musicBtn:Z

    if-eqz p1, :cond_2d

    .line 1578
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$6;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iput p2, p1, Lcom/folha/reader/Prefs;->musicVol:I

    .line 1579
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$6;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->applyMusicVolume()V
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$900(Lcom/folha/reader/ReaderActivity;)V

    goto :goto_35

    .line 1581
    :cond_2d
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$6;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iput p2, p1, Lcom/folha/reader/Prefs;->ttsVolume:I

    .line 1583
    :goto_35
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$6;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$6;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {p1, p2}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 1584
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 1588
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 1592
    return-void
.end method
