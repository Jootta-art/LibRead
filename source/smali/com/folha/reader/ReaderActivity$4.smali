.class Lcom/folha/reader/ReaderActivity$4;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/ReaderActivity;

.field final synthetic val$label:Landroid/widget/TextView;

.field final synthetic val$min:I

.field final synthetic val$setter:Lcom/folha/reader/ReaderActivity$IntSetter;

.field final synthetic val$step:I

.field final synthetic val$suffix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/folha/reader/ReaderActivity;IILandroid/widget/TextView;Ljava/lang/String;Lcom/folha/reader/ReaderActivity$IntSetter;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    .line 950
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$4;->this$0:Lcom/folha/reader/ReaderActivity;

    iput p2, p0, Lcom/folha/reader/ReaderActivity$4;->val$min:I

    iput p3, p0, Lcom/folha/reader/ReaderActivity$4;->val$step:I

    iput-object p4, p0, Lcom/folha/reader/ReaderActivity$4;->val$label:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/folha/reader/ReaderActivity$4;->val$suffix:Ljava/lang/String;

    iput-object p6, p0, Lcom/folha/reader/ReaderActivity$4;->val$setter:Lcom/folha/reader/ReaderActivity$IntSetter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 953
    if-nez p3, :cond_3

    return-void

    .line 954
    :cond_3
    iget p1, p0, Lcom/folha/reader/ReaderActivity$4;->val$min:I

    iget p3, p0, Lcom/folha/reader/ReaderActivity$4;->val$step:I

    mul-int/2addr p2, p3

    add-int/2addr p1, p2

    .line 955
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$4;->val$label:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/folha/reader/ReaderActivity$4;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$4;->val$suffix:Ljava/lang/String;

    # invokes: Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;
    invoke-static {p3, p1, v0}, Lcom/folha/reader/ReaderActivity;->access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 956
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$4;->val$setter:Lcom/folha/reader/ReaderActivity$IntSetter;

    invoke-interface {p2, p1}, Lcom/folha/reader/ReaderActivity$IntSetter;->set(I)V

    .line 957
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$4;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$4;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {p1, p2}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 958
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$4;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->scheduleApply()V
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$800(Lcom/folha/reader/ReaderActivity;)V

    .line 959
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 963
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 967
    return-void
.end method
