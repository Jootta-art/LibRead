.class Lcom/folha/reader/ReaderActivity$Bridge;
.super Ljava/lang/Object;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/folha/reader/ReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/ReaderActivity;


# direct methods
.method private constructor <init>(Lcom/folha/reader/ReaderActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 3152
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Lcom/folha/reader/ReaderActivity$1;)V
    .registers 3

    .line 3152
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity$Bridge;-><init>(Lcom/folha/reader/ReaderActivity;)V

    return-void
.end method

.method static synthetic lambda$gestureEnd$5(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 3224
    # invokes: Lcom/folha/reader/ReaderActivity;->hideGestureHintDelayed()V
    invoke-static {p0}, Lcom/folha/reader/ReaderActivity;->access$2800(Lcom/folha/reader/ReaderActivity;)V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Folha"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3265
    return-void
.end method

.method public exit()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3244
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda9;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3245
    return-void
.end method

.method public gesture(Ljava/lang/String;I)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3192
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3220
    return-void
.end method

.method public gestureEnd()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3224
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance v2, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda0;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3225
    return-void
.end method

.method public gestureStart(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3181
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda3;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3188
    return-void
.end method

.method synthetic lambda$exit$9$com-folha-reader-ReaderActivity$Bridge()V
    .registers 2

    .line 3244
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {v0}, Lcom/folha/reader/ReaderActivity;->finish()V

    return-void
.end method

.method synthetic lambda$gesture$4$com-folha-reader-ReaderActivity$Bridge(Ljava/lang/String;I)V
    .registers 6

    .line 3193
    const-string v0, "size"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    .line 3194
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    const/16 v0, 0x24

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/16 v0, 0xc

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/folha/reader/Prefs;->size:I

    .line 3195
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->sSize:Landroid/widget/SeekBar;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$2900(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p2}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p2

    iget p2, p2, Lcom/folha/reader/Prefs;->size:I

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3196
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->vSize:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3000(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->size:I

    const-string v1, " px"

    # invokes: Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;
    invoke-static {p2, v0, v1}, Lcom/folha/reader/ReaderActivity;->access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3197
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {p1, p2}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 3198
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Tamanho do texto: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->size:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    goto/16 :goto_1e5

    .line 3199
    :cond_78
    const-string v0, "line"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x64

    const/4 v2, 0x5

    if-eqz v0, :cond_f4

    .line 3200
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    const/16 v0, 0xf0

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/folha/reader/Prefs;->line:I

    .line 3201
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->sLine:Landroid/widget/SeekBar;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3200(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p2}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p2

    iget p2, p2, Lcom/folha/reader/Prefs;->line:I

    sub-int/2addr p2, v1

    div-int/2addr p2, v2

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3202
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->vLine:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3300(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->line:I

    const-string v1, "x"

    # invokes: Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;
    invoke-static {p2, v0, v1}, Lcom/folha/reader/ReaderActivity;->access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3203
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {p1, p2}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 3204
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Entrelinha: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v2}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v2

    iget v2, v2, Lcom/folha/reader/Prefs;->line:I

    # invokes: Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v2, v1}, Lcom/folha/reader/ReaderActivity;->access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    goto/16 :goto_1e5

    .line 3205
    :cond_f4
    const-string v0, "margin"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 3206
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    const/16 v0, 0x60

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/16 v0, 0x8

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/folha/reader/Prefs;->margin:I

    .line 3207
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->sMargin:Landroid/widget/SeekBar;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3400(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p2}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p2

    iget p2, p2, Lcom/folha/reader/Prefs;->margin:I

    sub-int/2addr p2, v0

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3208
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->vMargin:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3500(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->margin:I

    const-string v1, " dp"

    # invokes: Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;
    invoke-static {p2, v0, v1}, Lcom/folha/reader/ReaderActivity;->access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3209
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {p1, p2}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 3210
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Margem: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->margin:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    goto :goto_1e5

    .line 3211
    :cond_16d
    const-string v0, "bright"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e5

    .line 3212
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Lcom/folha/reader/Prefs;->bright:I

    .line 3213
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->sBright:Landroid/widget/SeekBar;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3600(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p2}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p2

    iget p2, p2, Lcom/folha/reader/Prefs;->bright:I

    sub-int/2addr p2, v2

    div-int/2addr p2, v2

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3214
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->vBright:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3700(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->bright:I

    const-string v1, "%"

    # invokes: Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;
    invoke-static {p2, v0, v1}, Lcom/folha/reader/ReaderActivity;->access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3215
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->applyBrightness()V
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$3800(Lcom/folha/reader/ReaderActivity;)V

    .line 3216
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {p1, p2}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 3217
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Brilho: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->bright:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    .line 3219
    :cond_1e5
    :goto_1e5
    return-void
.end method

.method synthetic lambda$gestureStart$3$com-folha-reader-ReaderActivity$Bridge(Ljava/lang/String;)V
    .registers 6

    .line 3182
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    const/4 v1, 0x1

    # setter for: Lcom/folha/reader/ReaderActivity;->interacted:Z
    invoke-static {v0, v1}, Lcom/folha/reader/ReaderActivity;->access$2102(Lcom/folha/reader/ReaderActivity;Z)Z

    .line 3183
    const-string v0, "size"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Tamanho do texto: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v1

    iget v1, v1, Lcom/folha/reader/Prefs;->size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " px"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    goto/16 :goto_bc

    .line 3184
    :cond_36
    const-string v0, "margin"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Margem: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v1

    iget v1, v1, Lcom/folha/reader/Prefs;->margin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    goto :goto_bc

    .line 3185
    :cond_65
    const-string v0, "line"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_96

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Entrelinha: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v2}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v2

    iget v2, v2, Lcom/folha/reader/Prefs;->line:I

    const-string v3, "x"

    # invokes: Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2, v3}, Lcom/folha/reader/ReaderActivity;->access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    goto :goto_bc

    .line 3186
    :cond_96
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Brilho: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;
    invoke-static {v1}, Lcom/folha/reader/ReaderActivity;->access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;

    move-result-object v1

    iget v1, v1, Lcom/folha/reader/Prefs;->bright:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/folha/reader/ReaderActivity;->access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    .line 3187
    :goto_bc
    return-void
.end method

.method synthetic lambda$menu$11$com-folha-reader-ReaderActivity$Bridge()V
    .registers 4

    .line 3255
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    # setter for: Lcom/folha/reader/ReaderActivity;->lastMenuAt:J
    invoke-static {v0, v1, v2}, Lcom/folha/reader/ReaderActivity;->access$2002(Lcom/folha/reader/ReaderActivity;J)J

    .line 3256
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    const/4 v1, 0x1

    # setter for: Lcom/folha/reader/ReaderActivity;->interacted:Z
    invoke-static {v0, v1}, Lcom/folha/reader/ReaderActivity;->access$2102(Lcom/folha/reader/ReaderActivity;Z)Z

    .line 3257
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->panelOpen:Z
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$2200(Lcom/folha/reader/ReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->closePanel()V
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$2300(Lcom/folha/reader/ReaderActivity;)V

    goto :goto_22

    .line 3258
    :cond_1d
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->openPanel()V
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$2400(Lcom/folha/reader/ReaderActivity;)V

    .line 3259
    :goto_22
    return-void
.end method

.method synthetic lambda$nextChapter$1$com-folha-reader-ReaderActivity$Bridge()V
    .registers 5

    .line 3161
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->chapter:I
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$3900(Lcom/folha/reader/ReaderActivity;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;
    invoke-static {v2}, Lcom/folha/reader/ReaderActivity;->access$4100(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Book;

    move-result-object v2

    iget-object v2, v2, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ge v0, v2, :cond_37

    .line 3162
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ttsActive:Z
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$4200(Lcom/folha/reader/ReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # setter for: Lcom/folha/reader/ReaderActivity;->ttsAdvancingChapter:Z
    invoke-static {v0, v1}, Lcom/folha/reader/ReaderActivity;->access$4302(Lcom/folha/reader/ReaderActivity;Z)Z

    .line 3163
    :cond_24
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->chapter:I
    invoke-static {v2}, Lcom/folha/reader/ReaderActivity;->access$3900(Lcom/folha/reader/ReaderActivity;)I

    move-result v2

    add-int/2addr v2, v1

    const/4 v1, 0x0

    # invokes: Lcom/folha/reader/ReaderActivity;->loadChapter(IF)V
    invoke-static {v0, v2, v1}, Lcom/folha/reader/ReaderActivity;->access$4000(Lcom/folha/reader/ReaderActivity;IF)V

    .line 3164
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # setter for: Lcom/folha/reader/ReaderActivity;->ttsAdvancingChapter:Z
    invoke-static {v0, v3}, Lcom/folha/reader/ReaderActivity;->access$4302(Lcom/folha/reader/ReaderActivity;Z)Z

    goto :goto_4f

    .line 3166
    :cond_37
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ttsActive:Z
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$4200(Lcom/folha/reader/ReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->stopTts()V
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$4400(Lcom/folha/reader/ReaderActivity;)V

    .line 3167
    :cond_44
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    const-string v1, "Fim do livro"

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3169
    :goto_4f
    return-void
.end method

.method synthetic lambda$prevChapter$2$com-folha-reader-ReaderActivity$Bridge()V
    .registers 4

    .line 3175
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->chapter:I
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$3900(Lcom/folha/reader/ReaderActivity;)I

    move-result v0

    if-lez v0, :cond_17

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->chapter:I
    invoke-static {v1}, Lcom/folha/reader/ReaderActivity;->access$3900(Lcom/folha/reader/ReaderActivity;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    # invokes: Lcom/folha/reader/ReaderActivity;->loadChapter(IF)V
    invoke-static {v0, v1, v2}, Lcom/folha/reader/ReaderActivity;->access$4000(Lcom/folha/reader/ReaderActivity;IF)V

    .line 3176
    :cond_17
    return-void
.end method

.method synthetic lambda$selection$6$com-folha-reader-ReaderActivity$Bridge(Ljava/lang/String;)V
    .registers 3

    .line 3229
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->handleSelection(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/folha/reader/ReaderActivity;->access$2700(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$state$0$com-folha-reader-ReaderActivity$Bridge(Ljava/lang/String;)V
    .registers 3

    .line 3155
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->onReaderState(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/folha/reader/ReaderActivity;->access$4500(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$toc$10$com-folha-reader-ReaderActivity$Bridge()V
    .registers 2

    .line 3249
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->showToc()V
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$2500(Lcom/folha/reader/ReaderActivity;)V

    return-void
.end method

.method synthetic lambda$ttsScrub$7$com-folha-reader-ReaderActivity$Bridge(Ljava/lang/String;)V
    .registers 4

    .line 3234
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    const/4 v1, 0x0

    # invokes: Lcom/folha/reader/ReaderActivity;->handleTtsScrub(Ljava/lang/String;Z)V
    invoke-static {v0, p1, v1}, Lcom/folha/reader/ReaderActivity;->access$2600(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$ttsSeekTo$8$com-folha-reader-ReaderActivity$Bridge(Ljava/lang/String;)V
    .registers 4

    .line 3239
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    const/4 v1, 0x1

    # invokes: Lcom/folha/reader/ReaderActivity;->handleTtsScrub(Ljava/lang/String;Z)V
    invoke-static {v0, p1, v1}, Lcom/folha/reader/ReaderActivity;->access$2600(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method public media(I)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/folha/reader/MediaRunnable;

    invoke-direct {v2, v0, p1}, Lcom/folha/reader/MediaRunnable;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public menu()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3254
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda11;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3260
    return-void
.end method

.method public nextChapter()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3160
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda4;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3170
    return-void
.end method

.method public prevChapter()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3174
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda6;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3177
    return-void
.end method

.method public selection(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3229
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda8;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3230
    return-void
.end method

.method public state(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3155
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda7;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3156
    return-void
.end method

.method public toc()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3249
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda1;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3250
    return-void
.end method

.method public ttsScrub(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3234
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda2;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3235
    return-void
.end method

.method public ttsSeekTo(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 3239
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda5;-><init>(Lcom/folha/reader/ReaderActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3240
    return-void
.end method
