.class public final synthetic Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity$Bridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity$Bridge;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;->f$0:Lcom/folha/reader/ReaderActivity$Bridge;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;->f$0:Lcom/folha/reader/ReaderActivity$Bridge;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda10;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/folha/reader/ReaderActivity$Bridge;->lambda$gesture$4$com-folha-reader-ReaderActivity$Bridge(Ljava/lang/String;I)V

    return-void
.end method
