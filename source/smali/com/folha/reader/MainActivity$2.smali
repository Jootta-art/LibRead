.class Lcom/folha/reader/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/MainActivity;->sliderRow(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/folha/reader/MainActivity$ValueSink;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/MainActivity;

.field final synthetic val$cap:Landroid/widget/TextView;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$min:I

.field final synthetic val$sink:Lcom/folha/reader/MainActivity$ValueSink;


# direct methods
.method constructor <init>(Lcom/folha/reader/MainActivity;ILandroid/widget/TextView;Ljava/lang/String;Lcom/folha/reader/MainActivity$ValueSink;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1038
    iput-object p1, p0, Lcom/folha/reader/MainActivity$2;->this$0:Lcom/folha/reader/MainActivity;

    iput p2, p0, Lcom/folha/reader/MainActivity$2;->val$min:I

    iput-object p3, p0, Lcom/folha/reader/MainActivity$2;->val$cap:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/folha/reader/MainActivity$2;->val$label:Ljava/lang/String;

    iput-object p5, p0, Lcom/folha/reader/MainActivity$2;->val$sink:Lcom/folha/reader/MainActivity$ValueSink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 1041
    iget p1, p0, Lcom/folha/reader/MainActivity$2;->val$min:I

    add-int/2addr p1, p2

    .line 1042
    iget-object p2, p0, Lcom/folha/reader/MainActivity$2;->val$cap:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/folha/reader/MainActivity$2;->val$label:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ": "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1043
    iget-object p2, p0, Lcom/folha/reader/MainActivity$2;->val$sink:Lcom/folha/reader/MainActivity$ValueSink;

    invoke-interface {p2, p1}, Lcom/folha/reader/MainActivity$ValueSink;->on(I)V

    .line 1044
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 1048
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 1052
    return-void
.end method
