.class Lcom/folha/reader/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/MainActivity;


# direct methods
.method constructor <init>(Lcom/folha/reader/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/folha/reader/MainActivity$1;->this$0:Lcom/folha/reader/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 103
    iget-object p1, p0, Lcom/folha/reader/MainActivity$1;->this$0:Lcom/folha/reader/MainActivity;

    # invokes: Lcom/folha/reader/MainActivity;->pickEpub()V
    invoke-static {p1}, Lcom/folha/reader/MainActivity;->access$100(Lcom/folha/reader/MainActivity;)V

    .line 104
    return-void
.end method
