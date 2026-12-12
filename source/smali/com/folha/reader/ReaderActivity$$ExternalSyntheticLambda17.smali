.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:Ljava/util/Locale;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Ljava/util/Locale;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda17;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda17;->f$1:Ljava/util/Locale;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda17;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda17;->f$1:Ljava/util/Locale;

    check-cast p1, Landroid/speech/tts/Voice;

    check-cast p2, Landroid/speech/tts/Voice;

    invoke-virtual {v0, v1, p1, p2}, Lcom/folha/reader/ReaderActivity;->lambda$showVoiceDialog$76$com-folha-reader-ReaderActivity(Ljava/util/Locale;Landroid/speech/tts/Voice;Landroid/speech/tts/Voice;)I

    move-result p1

    return p1
.end method
