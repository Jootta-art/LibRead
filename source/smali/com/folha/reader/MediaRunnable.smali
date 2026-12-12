.class final Lcom/folha/reader/MediaRunnable;
.super Ljava/lang/Object;
.source "MediaRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final act:Lcom/folha/reader/ReaderActivity;

.field private final what:I


# direct methods
.method public constructor <init>(Lcom/folha/reader/ReaderActivity;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MediaRunnable;->act:Lcom/folha/reader/ReaderActivity;

    iput p2, p0, Lcom/folha/reader/MediaRunnable;->what:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/folha/reader/MediaRunnable;->act:Lcom/folha/reader/ReaderActivity;

    iget p0, p0, Lcom/folha/reader/MediaRunnable;->what:I

    invoke-static {v0, p0}, Lcom/folha/reader/ReaderActivity;->access$9100(Lcom/folha/reader/ReaderActivity;I)V

    return-void
.end method
