.class Lcom/folha/reader/MainActivity$BookAdapter;
.super Landroid/widget/BaseAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/folha/reader/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BookAdapter"
.end annotation


# instance fields
.field private final covers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final inflater:Landroid/view/LayoutInflater;

.field private mode:I

.field final synthetic this$0:Lcom/folha/reader/MainActivity;


# direct methods
.method private constructor <init>(Lcom/folha/reader/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 730
    iput-object p1, p0, Lcom/folha/reader/MainActivity$BookAdapter;->this$0:Lcom/folha/reader/MainActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 731
    iget-object p1, p0, Lcom/folha/reader/MainActivity$BookAdapter;->this$0:Lcom/folha/reader/MainActivity;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/MainActivity$BookAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 732
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$BookAdapter;->covers:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/MainActivity$1;)V
    .registers 3

    .line 730
    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity$BookAdapter;-><init>(Lcom/folha/reader/MainActivity;)V

    return-void
.end method

.method private decode(Ljava/io/File;I)Landroid/graphics/Bitmap;
    .registers 7

    .line 788
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 789
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 790
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 791
    nop

    .line 792
    :goto_10
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v3, v1, 0x2

    div-int/2addr v2, v3

    if-lt v2, p2, :cond_19

    move v1, v3

    goto :goto_10

    .line 793
    :cond_19
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 794
    iput v1, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 795
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_28} :catch_29

    return-object p1

    .line 796
    :catch_29
    move-exception p1

    .line 797
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 743
    iget-object v0, p0, Lcom/folha/reader/MainActivity$BookAdapter;->this$0:Lcom/folha/reader/MainActivity;

    # getter for: Lcom/folha/reader/MainActivity;->books:Ljava/util/List;
    invoke-static {v0}, Lcom/folha/reader/MainActivity;->access$200(Lcom/folha/reader/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 748
    iget-object v0, p0, Lcom/folha/reader/MainActivity$BookAdapter;->this$0:Lcom/folha/reader/MainActivity;

    # getter for: Lcom/folha/reader/MainActivity;->books:Ljava/util/List;
    invoke-static {v0}, Lcom/folha/reader/MainActivity;->access$200(Lcom/folha/reader/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    .line 753
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9

    .line 758
    iget v0, p0, Lcom/folha/reader/MainActivity$BookAdapter;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    const v0, 0x7f040004

    goto :goto_c

    :cond_9
    const v0, 0x7f040003

    .line 759
    :goto_c
    nop

    .line 760
    if-eqz p2, :cond_23

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Integer;

    if-eqz v2, :cond_23

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, v0, :cond_31

    .line 761
    :cond_23
    iget-object p2, p0, Lcom/folha/reader/MainActivity$BookAdapter;->inflater:Landroid/view/LayoutInflater;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 762
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 764
    :cond_31
    iget-object p3, p0, Lcom/folha/reader/MainActivity$BookAdapter;->this$0:Lcom/folha/reader/MainActivity;

    # getter for: Lcom/folha/reader/MainActivity;->books:Ljava/util/List;
    invoke-static {p3}, Lcom/folha/reader/MainActivity;->access$200(Lcom/folha/reader/MainActivity;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/Book;

    .line 765
    const p3, 0x7f030046

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 766
    const/high16 v0, 0x7f030000

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 767
    const v2, 0x7f030024

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 768
    const v3, 0x7f030010

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 770
    iget-object v4, p1, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 771
    iget-object p3, p1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    if-eqz p3, :cond_79

    iget-object p3, p1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_76

    goto :goto_79

    :cond_76
    iget-object p3, p1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    goto :goto_7b

    :cond_79
    :goto_79
    const-string p3, "Autor desconhecido"

    :goto_7b
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 772
    iget p3, p1, Lcom/folha/reader/Book;->percent:I

    if-lez p3, :cond_98

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p1, Lcom/folha/reader/Book;->percent:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "% lido"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_9a

    :cond_98
    const-string p3, "Ainda n\u00e3o iniciado"

    .line 773
    :goto_9a
    iget-object v0, p1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_d0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "  \u00b7  "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v1, :cond_c6

    const-string v0, " cap\u00edtulo"

    goto :goto_c8

    :cond_c6
    const-string v0, " cap\u00edtulos"

    :goto_c8
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 774
    :cond_d0
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 776
    iget-object p3, p0, Lcom/folha/reader/MainActivity$BookAdapter;->covers:Ljava/util/HashMap;

    iget-object v0, p1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Bitmap;

    .line 777
    if-nez p3, :cond_105

    invoke-virtual {p1}, Lcom/folha/reader/Book;->coverFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_105

    .line 778
    invoke-virtual {p1}, Lcom/folha/reader/Book;->coverFile()Ljava/io/File;

    move-result-object p3

    iget-object v0, p0, Lcom/folha/reader/MainActivity$BookAdapter;->this$0:Lcom/folha/reader/MainActivity;

    iget v2, p0, Lcom/folha/reader/MainActivity$BookAdapter;->mode:I

    if-nez v2, :cond_f2

    const/16 v2, 0x5a

    goto :goto_f4

    :cond_f2
    const/16 v2, 0xdc

    :goto_f4
    # invokes: Lcom/folha/reader/MainActivity;->dp(I)I
    invoke-static {v0, v2}, Lcom/folha/reader/MainActivity;->access$300(Lcom/folha/reader/MainActivity;I)I

    move-result v0

    invoke-direct {p0, p3, v0}, Lcom/folha/reader/MainActivity$BookAdapter;->decode(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 779
    if-eqz p3, :cond_105

    iget-object v0, p0, Lcom/folha/reader/MainActivity$BookAdapter;->covers:Ljava/util/HashMap;

    iget-object p1, p1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 781
    :cond_105
    invoke-virtual {v3, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 782
    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 783
    return-object p2
.end method

.method setMode(I)V
    .registers 3

    .line 736
    iget v0, p0, Lcom/folha/reader/MainActivity$BookAdapter;->mode:I

    if-ne v0, p1, :cond_5

    return-void

    .line 737
    :cond_5
    iput p1, p0, Lcom/folha/reader/MainActivity$BookAdapter;->mode:I

    .line 738
    invoke-virtual {p0}, Lcom/folha/reader/MainActivity$BookAdapter;->notifyDataSetChanged()V

    .line 739
    return-void
.end method
