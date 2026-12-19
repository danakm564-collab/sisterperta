.class Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->downloadFileWithProgress(Landroid/content/Context;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/lang/String;Ljava/io/File;JJ)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

.field final synthetic val$dlNow:J

.field final synthetic val$totalBytes:J


# direct methods
.method constructor <init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;JJ)V
    .locals 0

    .line 474
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;->val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    iput-wide p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;->val$dlNow:J

    iput-wide p4, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;->val$totalBytes:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 477
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;->val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    iget-wide v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;->val$dlNow:J

    iget-wide v3, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;->val$totalBytes:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->setDownloadingState(JJ)V

    return-void
.end method
