.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda25;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda25;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda25;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda25;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/folha/reader/ReaderActivity;->lambda$onActivityResult$38$com-folha-reader-ReaderActivity(Ljava/lang/String;)V

    return-void
.end method
