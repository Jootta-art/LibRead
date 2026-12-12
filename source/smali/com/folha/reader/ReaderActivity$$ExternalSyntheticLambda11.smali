.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda11;->f$0:Lcom/folha/reader/ReaderActivity;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda11;->f$0:Lcom/folha/reader/ReaderActivity;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/folha/reader/ReaderActivity;->lambda$speakCurrentPage$79$com-folha-reader-ReaderActivity(Ljava/lang/String;)V

    return-void
.end method
