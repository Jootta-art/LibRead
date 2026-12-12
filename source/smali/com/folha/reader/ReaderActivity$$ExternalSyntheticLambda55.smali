.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;->f$3:Ljava/io/File;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/folha/reader/ReaderActivity;->lambda$buildFonts$34$com-folha-reader-ReaderActivity(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
