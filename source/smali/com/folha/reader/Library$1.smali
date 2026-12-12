.class Lcom/folha/reader/Library$1;
.super Ljava/lang/Object;
.source "Library.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/Library;->list(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/folha/reader/Book;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/folha/reader/Book;Lcom/folha/reader/Book;)I
    .registers 5

    .line 110
    iget-wide v0, p2, Lcom/folha/reader/Book;->lastOpened:J

    iget-wide p1, p1, Lcom/folha/reader/Book;->lastOpened:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 107
    check-cast p1, Lcom/folha/reader/Book;

    check-cast p2, Lcom/folha/reader/Book;

    invoke-virtual {p0, p1, p2}, Lcom/folha/reader/Library$1;->compare(Lcom/folha/reader/Book;Lcom/folha/reader/Book;)I

    move-result p1

    return p1
.end method
