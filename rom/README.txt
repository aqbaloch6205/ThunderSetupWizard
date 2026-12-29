1. APK (platform signed) -> /system_ext/priv-app/ThunderSetupWizard/ThunderSetupWizard.apk
2. privapp-permissions XML -> /system_ext/etc/permissions/
3. Remove the old wizard: Provision (AOSP) or Google SetupWizard + Pixel SetupWizard (GApps).
4. If stuck on test boot: adb shell settings put global device_provisioned 1
   adb shell settings put secure user_setup_complete 1
