.class Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;
.super Ljava/lang/Object;
.source "OtaUpdateDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->buildContentView(JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;


# direct methods
.method constructor <init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 279
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->access$100(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->access$200(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 280
    :cond_0
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->access$000(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 281
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->access$000(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;

    move-result-object p1

    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-interface {p1, v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;->onUpdateClicked(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)V

    :cond_1
    :goto_0
    return-void
.end method
