.class Lcom/folha/reader/ReaderActivity$1;
.super Landroid/webkit/WebViewClient;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderActivity;->setupWeb()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/folha/reader/ReaderActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 220
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$1;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onPageFinished$0$com-folha-reader-ReaderActivity$1()V
    .registers 2

    .line 224
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$1;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->inject()V
    invoke-static {v0}, Lcom/folha/reader/ReaderActivity;->access$300(Lcom/folha/reader/ReaderActivity;)V

    return-void
.end method

.method synthetic lambda$onReceivedError$1$com-folha-reader-ReaderActivity$1()V
    .registers 4

    .line 231
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$1;->this$0:Lcom/folha/reader/ReaderActivity;

    const-string v1, "N\u00e3o foi poss\u00edvel abrir este cap\u00edtulo"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 223
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 224
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$1;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/folha/reader/ReaderActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/folha/reader/ReaderActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/folha/reader/ReaderActivity$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 225
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 4

    .line 229
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    .line 230
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 231
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$1;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Lcom/folha/reader/ReaderActivity;->access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/folha/reader/ReaderActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/folha/reader/ReaderActivity$1$$ExternalSyntheticLambda1;-><init>(Lcom/folha/reader/ReaderActivity$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 233
    :cond_17
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 3

    .line 237
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$1;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/folha/reader/ReaderActivity;->handleUrl(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$200(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 3

    .line 243
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$1;->this$0:Lcom/folha/reader/ReaderActivity;

    # invokes: Lcom/folha/reader/ReaderActivity;->handleUrl(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$200(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
