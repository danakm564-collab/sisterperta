.class public final Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;
    }
.end annotation


# static fields
.field private static final CHECK_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final CONNECT_TIMEOUT_MS:I = 0x2710

.field private static final DEFAULT_FALLBACK_1:Ljava/lang/String; = "https://github.com/danakm564-collab/sisterperta/releases/latest/download/version.json"

.field private static final DEFAULT_FALLBACK_2:Ljava/lang/String; = "https://raw.githubusercontent.com/danakm564-collab/sisterperta/main/public/version.json"

.field private static final DEFAULT_FALLBACK_3:Ljava/lang/String; = "https://sister.cure.my.id/version.json"

.field private static final DEFAULT_FILEPROVIDER_AUTHORITY:Ljava/lang/String; = "com.unej.sisterforstudent.fileprovidermg"

.field private static final DEFAULT_PRIMARY_URL:Ljava/lang/String; = "https://sisterperta.vercel.app/version.json"

.field private static final DOWNLOAD_CANCELLED:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final DOWNLOAD_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final DOWNLOAD_READ_TIMEOUT_MS:I = 0x7530

.field private static final KEY_AWAITING_PERMISSION:Ljava/lang/String; = "awaiting_install_permission"

.field private static final KEY_PENDING_APK_PATH:Ljava/lang/String; = "pending_apk_path"

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final MAX_REDIRECTS:I = 0x6

.field private static final NOTIF_CHANNEL_ID:Ljava/lang/String; = "sister_ota_updates"

.field private static final NOTIF_ID:I = 0xbc40

.field private static final PREFS_NAME:Ljava/lang/String; = "sister_ota_prefs"

.field private static final READ_TIMEOUT_MS:I = 0x3a98

.field private static final TAG:Ljava/lang/String; = "SisterOTA"

.field private static volatile activeDialogRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

.field private static volatile checkedThisSession:Z

.field private static volatile dismissedThisSession:Z

.field private static volatile downloadedApkFile:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 68
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->MAIN_HANDLER:Landroid/os/Handler;

    .line 69
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->CHECK_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 70
    sput-boolean v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->checkedThisSession:Z

    .line 71
    sput-boolean v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->dismissedThisSession:Z

    const/4 v0, 0x0

    .line 73
    sput-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    .line 74
    sput-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->downloadedApkFile:Ljava/io/File;

    .line 75
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->activeDialogRef:Ljava/lang/ref/WeakReference;

    .line 76
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->DOWNLOAD_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 77
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->DOWNLOAD_CANCELLED:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Ljava/util/List;
    .locals 0

    .line 48
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getVersionCheckUrls(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ljava/lang/String;J)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-static {p0, p1, p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->fetchUrlAsString(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Landroid/content/Context;Ljava/io/File;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)Z
    .locals 0

    .line 48
    invoke-static {p0, p1, p2, p3, p4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->isValidUpdateApk(Landroid/content/Context;Ljava/io/File;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/io/File;)V
    .locals 0

    .line 48
    invoke-static {p0, p1, p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->proceedToInstall(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)V
    .locals 0

    .line 48
    invoke-static {p0, p1, p2, p3, p4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->startDownloadAndInstall(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)V

    return-void
.end method

.method static synthetic access$1300()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 48
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->DOWNLOAD_CANCELLED:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$1400(Landroid/content/Context;)V
    .locals 0

    .line 48
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cancelNotification(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1502(Z)Z
    .locals 0

    .line 48
    sput-boolean p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->dismissedThisSession:Z

    return p0
.end method

.method static synthetic access$1600(Ljava/io/File;)V
    .locals 0

    .line 48
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cleanOldUpdates(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1700(Ljava/io/File;)V
    .locals 0

    .line 48
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->safeDelete(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1800(Landroid/content/Context;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/lang/String;Ljava/io/File;JJ)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-static/range {p0 .. p7}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->downloadFileWithProgress(Landroid/content/Context;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/lang/String;Ljava/io/File;JJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Landroid/content/Context;IZLjava/lang/String;)V
    .locals 0

    .line 48
    invoke-static {p0, p1, p2, p3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->showDownloadNotification(Landroid/content/Context;IZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;)Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->parseReleaseInfo(Ljava/lang/String;)Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2000()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 48
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->DOWNLOAD_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$302(Z)Z
    .locals 0

    .line 48
    sput-boolean p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->checkedThisSession:Z

    return p0
.end method

.method static synthetic access$402(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;
    .locals 0

    .line 48
    sput-object p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    return-object p0
.end method

.method static synthetic access$500(Landroid/app/Activity;)Z
    .locals 0

    .line 48
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->isActivityAlive(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V
    .locals 0

    .line 48
    invoke-static {p0, p1, p2, p3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->showUpdateDialogIfPossible(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V

    return-void
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .locals 1

    .line 48
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->MAIN_HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 48
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->CHECK_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$900()Ljava/io/File;
    .locals 1

    .line 48
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->downloadedApkFile:Ljava/io/File;

    return-object v0
.end method

.method static synthetic access$902(Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 48
    sput-object p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->downloadedApkFile:Ljava/io/File;

    return-object p0
.end method

.method private static canInstallPackages(Landroid/content/Context;)Z
    .locals 3

    .line 556
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    .line 560
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v2
.end method

.method private static cancelNotification(Landroid/content/Context;)V
    .locals 1

    .line 778
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    const v0, 0xbc40

    .line 779
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static checkForUpdate(Landroid/app/Activity;)V
    .locals 5

    .line 136
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->isActivityAlive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 137
    :cond_0
    sget-boolean v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->dismissedThisSession:Z

    if-eqz v0, :cond_1

    return-void

    .line 140
    :cond_1
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    if-eqz v0, :cond_2

    .line 141
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getInstalledVersionCode(Landroid/content/Context;)J

    move-result-wide v0

    .line 142
    sget-object v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v2, v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_2

    .line 143
    sget-object v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    invoke-static {p0, v0, v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->showUpdateDialogIfPossible(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V

    return-void

    .line 148
    :cond_2
    sget-boolean v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->checkedThisSession:Z

    if-eqz v0, :cond_3

    return-void

    .line 149
    :cond_3
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->CHECK_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_4

    return-void

    .line 151
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 152
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 153
    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getInstalledVersionCode(Landroid/content/Context;)J

    move-result-wide v2

    .line 155
    new-instance p0, Ljava/lang/Thread;

    new-instance v4, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;

    invoke-direct {v4, v0, v2, v3, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;-><init>(Landroid/content/Context;JLjava/lang/ref/WeakReference;)V

    const-string v0, "SisterOTA-Check"

    invoke-direct {p0, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 204
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static cleanOldUpdates(Ljava/io/File;)V
    .locals 2

    .line 786
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 788
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 789
    aget-object v1, p0, v0

    invoke-static {v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->safeDelete(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private static downloadFileWithProgress(Landroid/content/Context;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/lang/String;Ljava/io/File;JJ)Ljava/lang/String;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "Server mengembalikan kode HTTP "

    const/16 v1, 0x7530

    move-object/from16 v2, p2

    move-wide/from16 v3, p6

    .line 443
    invoke-static {v2, v3, v4, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->openConnectionFollowingRedirects(Ljava/lang/String;JI)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 445
    :try_start_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_8

    const/16 v3, 0x12c

    if-ge v2, v3, :cond_8

    .line 450
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    int-to-long v2, v0

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p4

    .line 453
    :goto_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 454
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 455
    new-instance v7, Ljava/io/FileOutputStream;

    move-object/from16 v8, p3

    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    const/16 v8, 0x4000

    .line 457
    :try_start_1
    new-array v8, v8, [B

    const/4 v9, -0x1

    move-wide v10, v4

    move-wide v12, v10

    const/4 v14, -0x1

    .line 462
    :goto_1
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v15

    if-eq v15, v9, :cond_7

    .line 463
    sget-object v16, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->DOWNLOAD_CANCELLED:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual/range {v16 .. v16}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v16
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v16, :cond_1

    .line 492
    :try_start_2
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 493
    :catchall_0
    :try_start_3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 498
    :catchall_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v0, 0x0

    return-object v0

    :cond_1
    const/4 v9, 0x0

    .line 466
    :try_start_4
    invoke-virtual {v7, v8, v9, v15}, Ljava/io/FileOutputStream;->write([BII)V

    .line 467
    invoke-virtual {v0, v8, v9, v15}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v4, v15

    add-long/2addr v10, v4

    .line 470
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v19, v4, v12

    const-wide/16 v21, 0x78

    cmp-long v9, v19, v21

    if-gez v9, :cond_3

    const-wide/16 v17, 0x0

    cmp-long v9, v2, v17

    if-lez v9, :cond_2

    cmp-long v9, v10, v2

    if-ltz v9, :cond_2

    goto :goto_2

    :cond_2
    move-wide v4, v12

    move-object/from16 v12, p0

    goto :goto_5

    .line 474
    :cond_3
    :goto_2
    sget-object v9, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v12, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;

    move-object/from16 p2, v12

    move-object/from16 p3, p1

    move-wide/from16 p4, v10

    move-wide/from16 p6, v2

    invoke-direct/range {p2 .. p7}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$4;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;JJ)V

    invoke-virtual {v9, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v12, 0x0

    cmp-long v9, v2, v12

    if-lez v9, :cond_6

    const-wide/16 v12, 0x64

    mul-long v19, v10, v12

    move-wide/from16 p2, v4

    .line 481
    div-long v4, v19, v2

    invoke-static {v12, v13, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v5, v4

    add-int/lit8 v4, v14, 0x4

    if-ge v5, v4, :cond_5

    const/16 v4, 0x64

    if-ne v5, v4, :cond_4

    goto :goto_3

    :cond_4
    move-object/from16 v12, p0

    goto :goto_4

    .line 484
    :cond_5
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Mengunduh pembaruan ("

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "%)"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x1

    move-object/from16 v12, p0

    invoke-static {v12, v5, v9, v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->showDownloadNotification(Landroid/content/Context;IZLjava/lang/String;)V

    move v14, v5

    goto :goto_4

    :cond_6
    move-object/from16 v12, p0

    move-wide/from16 p2, v4

    :goto_4
    move-wide/from16 v4, p2

    :goto_5
    move-wide v12, v4

    const-wide/16 v4, 0x0

    const/4 v9, -0x1

    goto/16 :goto_1

    .line 490
    :cond_7
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 492
    :try_start_5
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 493
    :catchall_2
    :try_start_6
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 496
    :catchall_3
    :try_start_7
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->toHex([B)Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 498
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catchall_4
    move-exception v0

    .line 492
    :try_start_8
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 493
    :catchall_5
    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 494
    :catchall_6
    :try_start_a
    throw v0

    .line 447
    :cond_8
    new-instance v3, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    :catchall_7
    move-exception v0

    .line 498
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 499
    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method private static fetchUrlAsString(Ljava/lang/String;J)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "HTTP "

    const/16 v1, 0x3a98

    .line 623
    invoke-static {p0, p1, p2, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->openConnectionFollowingRedirects(Ljava/lang/String;JI)Ljava/net/HttpURLConnection;

    move-result-object p0

    .line 625
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p2, 0xc8

    if-lt p1, p2, :cond_2

    const/16 p2, 0x12c

    if-ge p1, p2, :cond_2

    .line 629
    new-instance p1, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 630
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/16 v0, 0x1000

    .line 632
    :try_start_1
    new-array v0, v0, [B

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 635
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    add-int/2addr v2, v3

    const/high16 v4, 0x40000

    if-le v2, v4, :cond_0

    goto :goto_1

    .line 638
    :cond_0
    invoke-virtual {p2, v0, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 641
    :cond_1
    :goto_1
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 643
    :catchall_0
    :try_start_3
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-direct {p1, p2, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 645
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p1

    :catchall_1
    move-exception p2

    .line 641
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 642
    :catchall_2
    :try_start_5
    throw p2

    .line 627
    :cond_2
    new-instance p2, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception p1

    .line 645
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 646
    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public static formatSize(J)Ljava/lang/String;
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    .line 819
    const-string p0, ""

    return-object p0

    :cond_0
    long-to-double p0, p0

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    .line 820
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double v0, p0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmpl-double v6, v0, v2

    if-ltz v6, :cond_1

    .line 822
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    new-array v0, v5, [Ljava/lang/Object;

    aput-object p1, v0, v4

    const-string p1, "%.1f MB"

    invoke-static {p0, p1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    .line 824
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v0

    .line 825
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "%.0f KB"

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getInstalledVersionCode(Landroid/content/Context;)J
    .locals 2

    .line 714
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 715
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getVersionCodeFromInfo(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static getStringResOrDefault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 702
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 704
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 705
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    return-object p2
.end method

.method private static getVersionCheckUrls(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 692
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 693
    const-string v1, "ota_version_url_primary"

    const-string v2, "https://sisterperta.vercel.app/version.json"

    invoke-static {p0, v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getStringResOrDefault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 694
    const-string v1, "ota_version_url_fallback_1"

    const-string v2, "https://github.com/danakm564-collab/sisterperta/releases/latest/download/version.json"

    invoke-static {p0, v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getStringResOrDefault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    const-string v1, "ota_version_url_fallback_2"

    const-string v2, "https://raw.githubusercontent.com/danakm564-collab/sisterperta/main/public/version.json"

    invoke-static {p0, v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getStringResOrDefault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 696
    const-string v1, "ota_version_url_fallback_3"

    const-string v2, "https://sister.cure.my.id/version.json"

    invoke-static {p0, v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getStringResOrDefault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static getVersionCodeFromInfo(Landroid/content/pm/PackageInfo;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 724
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    .line 725
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    return-wide v0

    .line 727
    :cond_1
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v0, p0

    return-wide v0
.end method

.method private static isActivityAlive(Landroid/app/Activity;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 803
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 804
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private static isValidUpdateApk(Landroid/content/Context;Ljava/io/File;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)Z
    .locals 9

    const-string v0, "Archive versionCode not newer: archive="

    const-string v1, "Package mismatch: expected="

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    .line 567
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x186a0

    cmp-long v7, v3, v5

    if-gez v7, :cond_0

    goto/16 :goto_0

    .line 570
    :cond_0
    iget-wide v3, p2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J

    const-wide/16 v5, 0x0

    const-string v7, "SisterOTA"

    cmp-long v8, v3, v5

    if-lez v8, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-wide v5, p2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J

    cmp-long v8, v3, v5

    if-eqz v8, :cond_1

    .line 571
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "APK size mismatch: expected="

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide p2, p2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " actual="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 575
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    if-nez p1, :cond_2

    return v2

    .line 577
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iget-object v3, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 578
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " got="

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 581
    :cond_3
    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getVersionCodeFromInfo(Landroid/content/pm/PackageInfo;)J

    move-result-wide p0

    cmp-long p2, p0, p3

    if-gtz p2, :cond_4

    .line 583
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " installed="

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :cond_4
    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 588
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Package archive validation failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_0
    return v2
.end method

.method private static launchSystemInstaller(Landroid/app/Activity;Ljava/io/File;)V
    .locals 4

    const/4 v0, 0x1

    .line 536
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 538
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_0

    .line 539
    const-string v2, "ota_fileprovider_authority"

    const-string v3, "com.unej.sisterforstudent.fileprovidermg"

    invoke-static {p0, v2, v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getStringResOrDefault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 540
    invoke-static {p0, v2, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 541
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_0

    .line 543
    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 545
    :goto_0
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 546
    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 547
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 548
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cancelNotification(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 550
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed launching installer: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SisterOTA"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Gagal membuka installer APK: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method public static onAppResumed(Landroid/app/Activity;)V
    .locals 9

    .line 212
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->isActivityAlive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 214
    :cond_0
    const-string v0, "sister_ota_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 215
    const-string v2, "awaiting_install_permission"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x0

    .line 216
    const-string v5, "pending_apk_path"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_5

    if-eqz v4, :cond_5

    .line 220
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 222
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v6, 0x0

    cmp-long v8, v3, v6

    if-nez v8, :cond_1

    goto :goto_1

    .line 228
    :cond_1
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->canInstallPackages(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 229
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 230
    invoke-static {p0, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->launchSystemInstaller(Landroid/app/Activity;Ljava/io/File;)V

    goto :goto_0

    .line 232
    :cond_2
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->activeDialogRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    if-eqz v0, :cond_3

    .line 233
    invoke-virtual {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 234
    const-string p0, "Izin pemasangan belum aktif. Tekan Pasang untuk mencoba lagi."

    invoke-virtual {v0, p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->setReadyToInstallState(Ljava/lang/String;)V

    goto :goto_0

    .line 236
    :cond_3
    const-string v0, "Izin pemasangan aplikasi belum diaktifkan."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void

    .line 224
    :cond_4
    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 243
    :cond_5
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    if-eqz v0, :cond_7

    sget-boolean v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->dismissedThisSession:Z

    if-nez v0, :cond_7

    .line 244
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->activeDialogRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    if-eqz v0, :cond_6

    .line 245
    invoke-virtual {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_7

    .line 246
    :cond_6
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->getInstalledVersionCode(Landroid/content/Context;)J

    move-result-wide v0

    .line 247
    sget-object v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v2, v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_7

    .line 248
    sget-object v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->cachedRelease:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    invoke-static {p0, v0, v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->showUpdateDialogIfPossible(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V

    :cond_7
    return-void
.end method

.method private static openConnectionFollowingRedirects(Ljava/lang/String;JI)Ljava/net/HttpURLConnection;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x6

    if-gt v1, v2, :cond_3

    .line 596
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 597
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 598
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v3, 0x2710

    .line 599
    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 600
    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 601
    const-string v3, "GET"

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 602
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SisterForPerta-OTA/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-virtual {p0, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    const-string v3, "Cache-Control"

    const-string v4, "no-cache"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->connect()V

    .line 606
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0x12d

    if-eq v3, v4, :cond_1

    const/16 v4, 0x12e

    if-eq v3, v4, :cond_1

    const/16 v4, 0x12f

    if-eq v3, v4, :cond_1

    const/16 v4, 0x133

    if-eq v3, v4, :cond_1

    const/16 v4, 0x134

    if-ne v3, v4, :cond_0

    goto :goto_1

    :cond_0
    return-object p0

    .line 608
    :cond_1
    :goto_1
    const-string v3, "Location"

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 609
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz v3, :cond_2

    .line 610
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_2

    .line 613
    new-instance p0, Ljava/net/URL;

    invoke-direct {p0, v2, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 614
    invoke-virtual {p0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 611
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "Redirect tanpa header Location."

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 619
    :cond_3
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "Terlalu banyak redirect HTTP."

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method private static parseReleaseInfo(Ljava/lang/String;)Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 650
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 651
    const-string p0, "versionCode"

    const-wide/16 v1, -0x1

    invoke-virtual {v0, p0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/16 v1, 0x0

    cmp-long p0, v4, v1

    if-gtz p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 654
    :cond_0
    const-string p0, "versionName"

    const-string v3, ""

    invoke-virtual {v0, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 655
    const-string p0, "apkUrl"

    invoke-virtual {v0, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 656
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1

    const-string p0, "downloadUrl"

    invoke-virtual {v0, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 657
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_2

    const-string p0, "url"

    invoke-virtual {v0, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_2
    move-object v7, p0

    .line 659
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 660
    const-string p0, "fallbackApkUrls"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v9, 0x0

    if-eqz p0, :cond_4

    const/4 v10, 0x0

    .line 662
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_4

    .line 663
    invoke-virtual {p0, v10, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 664
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_3

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 668
    :cond_4
    const-string p0, "size"

    invoke-virtual {v0, p0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    const-string p0, "apkSize"

    invoke-virtual {v0, p0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 669
    const-string p0, "sha256"

    invoke-virtual {v0, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 670
    const-string p0, "forceUpdate"

    invoke-virtual {v0, p0, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v12

    .line 672
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 673
    const-string p0, "changelog"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 674
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_6

    .line 675
    check-cast p0, Lorg/json/JSONArray;

    .line 676
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v9, v0, :cond_8

    .line 677
    invoke-virtual {p0, v9, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 678
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_5

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 680
    :cond_6
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 681
    check-cast p0, Ljava/lang/String;

    const-string v0, "\\r?\\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 682
    :goto_2
    array-length v0, p0

    if-ge v9, v0, :cond_8

    .line 683
    aget-object v0, p0, v9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 684
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_7

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 688
    :cond_8
    new-instance p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    move-object v3, p0

    move-wide v9, v1

    invoke-direct/range {v3 .. v13}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;JLjava/lang/String;ZLjava/util/List;)V

    return-object p0
.end method

.method private static proceedToInstall(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/io/File;)V
    .locals 3

    const-string v0, "package:"

    .line 503
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->isActivityAlive(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 505
    :cond_0
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->canInstallPackages(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 506
    const-string v1, "sister_ota_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 507
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending_apk_path"

    .line 508
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "awaiting_install_permission"

    const/4 v2, 0x1

    .line 509
    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 510
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 512
    const-string p2, "Aktifkan izin pemasangan sumber ini, instalasi akan lanjut otomatis."

    invoke-virtual {p1, p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->setReadyToInstallState(Ljava/lang/String;)V

    .line 513
    const-string p1, "Aktifkan \'Izinkan dari sumber ini\' lalu kembali ke aplikasi."

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 516
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 518
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 520
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 523
    :catchall_0
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.SECURITY_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_0
    return-void

    .line 530
    :cond_1
    const-string v0, "Membuka pemasang sistem Android\u2026"

    invoke-virtual {p1, v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->setReadyToInstallState(Ljava/lang/String;)V

    .line 531
    invoke-static {p0, p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->launchSystemInstaller(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method

.method private static safeDelete(Ljava/io/File;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 797
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static showDownloadNotification(Landroid/content/Context;IZLjava/lang/String;)V
    .locals 7

    .line 732
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_0

    return-void

    .line 735
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "sister_ota_updates"

    const/16 v3, 0x1a

    if-lt v1, v3, :cond_1

    .line 736
    :try_start_1
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v4, "Pembaruan Aplikasi"

    const/4 v5, 0x2

    invoke-direct {v1, v2, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 741
    const-string v4, "Progres unduhan pembaruan OTA Sister for Perta"

    invoke-virtual {v1, v4}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 742
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 745
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v4, "ic_small_notif_logo"

    const-string v5, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    const v1, 0x1080081

    .line 751
    :cond_2
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v3, :cond_3

    .line 752
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 754
    :cond_3
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 756
    :goto_0
    invoke-virtual {v3, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v1, "Sister for Perta"

    .line 757
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 758
    invoke-virtual {p0, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 759
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p3, 0x1

    .line 760
    invoke-virtual {p0, p3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    const/4 p0, 0x0

    if-eqz p2, :cond_5

    const/16 p2, 0x64

    .line 763
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-gtz p1, :cond_4

    goto :goto_1

    :cond_4
    const/4 p3, 0x0

    :goto_1
    invoke-virtual {v3, p2, v1, p3}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_2

    .line 765
    :cond_5
    invoke-virtual {v3, p0, p0, p0}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 766
    invoke-virtual {v3, p3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 769
    :goto_2
    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const p1, 0xbc40

    .line 770
    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method private static showUpdateDialogIfPossible(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V
    .locals 7

    .line 259
    invoke-static {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->isActivityAlive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 260
    :cond_0
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->activeDialogRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    if-eqz v0, :cond_1

    .line 261
    invoke-virtual {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 263
    :cond_1
    new-instance v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    new-instance v6, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;

    invoke-direct {v6, p0, p3, p1, p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;-><init>(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)V

    move-object v1, v0

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;-><init>(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;)V

    .line 288
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->activeDialogRef:Ljava/lang/ref/WeakReference;

    .line 289
    invoke-virtual {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->show()V

    return-void
.end method

.method private static startDownloadAndInstall(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)V
    .locals 10

    .line 298
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->DOWNLOAD_IN_PROGRESS:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 299
    :cond_0
    sget-object v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->DOWNLOAD_CANCELLED:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 301
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 302
    new-instance v9, Ljava/lang/ref/WeakReference;

    invoke-direct {v9, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const-wide/16 v5, 0x0

    .line 303
    iget-wide v7, p2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J

    invoke-virtual {p1, v5, v6, v7, v8}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->setDownloadingState(JJ)V

    .line 304
    const-string p0, "Mengunduh pembaruan Sister for Perta\u2026"

    invoke-static {v4, v1, v2, p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->showDownloadNotification(Landroid/content/Context;IZLjava/lang/String;)V

    .line 306
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;

    move-object v3, v0

    move-object v5, p2

    move-object v6, p1

    move-wide v7, p3

    invoke-direct/range {v3 .. v9}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;-><init>(Landroid/content/Context;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;JLjava/lang/ref/WeakReference;)V

    const-string p1, "SisterOTA-Download"

    invoke-direct {p0, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 432
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static toHex([B)Ljava/lang/String;
    .locals 4

    .line 809
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 810
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 811
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x10

    if-ge v2, v3, :cond_0

    const/16 v3, 0x30

    .line 812
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 813
    :cond_0
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 815
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
