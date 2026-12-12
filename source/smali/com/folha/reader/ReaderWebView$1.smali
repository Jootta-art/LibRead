.class Lcom/folha/reader/ReaderWebView$1;
.super Ljava/lang/Object;
.source "ReaderWebView.java"

# interfaces
.implements Landroid/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderWebView;->wrap(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/ReaderWebView;

.field final synthetic val$cb:Landroid/view/ActionMode$Callback;


# direct methods
.method constructor <init>(Lcom/folha/reader/ReaderWebView;Landroid/view/ActionMode$Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lcom/folha/reader/ReaderWebView$1;->this$0:Lcom/folha/reader/ReaderWebView;

    iput-object p2, p0, Lcom/folha/reader/ReaderWebView$1;->val$cb:Landroid/view/ActionMode$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .registers 4

    .line 47
    iget-object v0, p0, Lcom/folha/reader/ReaderWebView$1;->val$cb:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 4

    .line 33
    iget-object v0, p0, Lcom/folha/reader/ReaderWebView$1;->val$cb:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    .line 34
    invoke-interface {p2}, Landroid/view/Menu;->clear()V

    .line 35
    return p1
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/folha/reader/ReaderWebView$1;->val$cb:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1}, Landroid/view/ActionMode$Callback;->onDestroyActionMode(Landroid/view/ActionMode;)V

    .line 53
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 4

    .line 40
    iget-object v0, p0, Lcom/folha/reader/ReaderWebView$1;->val$cb:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    .line 41
    invoke-interface {p2}, Landroid/view/Menu;->clear()V

    .line 42
    return p1
.end method
