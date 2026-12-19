.class Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;
.super Ljava/lang/Object;
.source "OtaUpdateDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->setDownloadingState(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

.field final synthetic val$finalPct:I


# direct methods
.method constructor <init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;I)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    iput p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;->val$finalPct:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 341
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->access$300(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    .line 343
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-static {v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->access$400(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    int-to-float v0, v0

    .line 344
    iget v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;->val$finalPct:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    mul-float v0, v0, v2

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 345
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->access$400(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method
