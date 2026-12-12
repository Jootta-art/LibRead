.class public Lcom/folha/reader/ReaderWebView;
.super Landroid/webkit/WebView;
.source "ReaderWebView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 12
    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 13
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 16
    invoke-direct {p0, p1, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 17
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 20
    invoke-direct {p0, p1, p2, p3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 21
    return-void
.end method

.method private isSelection(Landroid/view/ActionMode$Callback;I)Z
    .registers 4

    .line 24
    const/4 v0, 0x1

    if-ne p2, v0, :cond_4

    return v0

    .line 25
    :cond_4
    if-nez p1, :cond_9

    const-string p1, ""

    goto :goto_11

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    .line 26
    :goto_11
    const-string p2, "SelectionActionMode"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_23

    const-string p2, "SelectionPopup"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_22

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :cond_23
    :goto_23
    return v0
.end method

.method private wrap(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;
    .registers 3

    .line 30
    new-instance v0, Lcom/folha/reader/ReaderWebView$1;

    invoke-direct {v0, p0, p1}, Lcom/folha/reader/ReaderWebView$1;-><init>(Lcom/folha/reader/ReaderWebView;Landroid/view/ActionMode$Callback;)V

    return-object v0
.end method


# virtual methods
.method public startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .registers 3

    .line 59
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/folha/reader/ReaderWebView;->isSelection(Landroid/view/ActionMode$Callback;I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 60
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderWebView;->wrap(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/webkit/WebView;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1

    .line 62
    :cond_10
    invoke-super {p0, p1}, Landroid/webkit/WebView;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

.method public startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .registers 4

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/folha/reader/ReaderWebView;->isSelection(Landroid/view/ActionMode$Callback;I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 68
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderWebView;->wrap(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;

    move-result-object p1

    invoke-super {p0, p1, p2}, Landroid/webkit/WebView;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1

    .line 70
    :cond_f
    invoke-super {p0, p1, p2}, Landroid/webkit/WebView;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method
