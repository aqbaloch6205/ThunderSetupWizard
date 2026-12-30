.class public final Lcom/thunder/suw/ThunderHooks;
.super Ljava/lang/Object;


# Loads com.thunder.setupwizard only if it is a system app. Any failure leaves stock behaviour.
.method public static init(Landroid/app/Application;)V
    .registers 6

    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const-string v1, "com.thunder.setupwizard"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v0

    # FLAG_SYSTEM: stops a user-installed impostor from running inside setup wizard
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I
    and-int/lit8 v0, v0, 0x1
    if-eqz v0, :done

    # CONTEXT_INCLUDE_CODE | CONTEXT_IGNORE_SECURITY
    const/4 v2, 0x3
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    const-string v2, "com.thunder.setupwizard.hook.SuwBridge"
    invoke-virtual {v1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/function/BiConsumer;
    invoke-interface {v1, p0, v0}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end
    .catchall {:try_start .. :try_end} :failed

    :done
    return-void

    :failed
    move-exception v0
    const-string v1, "ThunderSuw"
    const-string v2, "hook not loaded, stock UI"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method
