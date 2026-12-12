.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda36;->f$0:Lcom/folha/reader/ReaderActivity;

    iput p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda36;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda36;->f$0:Lcom/folha/reader/ReaderActivity;

    iget v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda36;->f$1:I

    invoke-virtual {v0, v1}, Lcom/folha/reader/ReaderActivity;->lambda$advanceTtsPage$82$com-folha-reader-ReaderActivity(I)V

    return-void
.end method
