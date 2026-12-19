.class Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;

.field final synthetic val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;


# direct methods
.method constructor <init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;

    iput-object p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 190
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$actRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 191
    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$500(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 192
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;

    iget-wide v1, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$installedCode:J

    iget-object v3, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    invoke-static {v0, v1, v2, v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$600(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V

    :cond_0
    return-void
.end method
