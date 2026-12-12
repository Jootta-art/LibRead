.class public final synthetic Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity$8;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity$8;Ljava/lang/String;II)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$0:Lcom/folha/reader/ReaderActivity$8;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$0:Lcom/folha/reader/ReaderActivity$8;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$2:I

    iget v3, p0, Lcom/folha/reader/ReaderActivity$8$$ExternalSyntheticLambda2;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/folha/reader/ReaderActivity$8;->lambda$onRangeStart$1$com-folha-reader-ReaderActivity$8(Ljava/lang/String;II)V

    return-void
.end method
