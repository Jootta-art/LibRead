.class Lcom/folha/reader/Epub$Item;
.super Ljava/lang/Object;
.source "Epub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/folha/reader/Epub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Item"
.end annotation


# instance fields
.field href:Ljava/lang/String;

.field props:Ljava/lang/String;

.field type:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Lcom/folha/reader/Epub$Item;->type:Ljava/lang/String;

    .line 44
    iput-object p3, p0, Lcom/folha/reader/Epub$Item;->props:Ljava/lang/String;

    .line 45
    return-void
.end method
