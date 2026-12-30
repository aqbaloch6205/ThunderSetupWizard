# Thunder SetupWizard 0.1

Build: push to GitHub, run the workflow, download ThunderSetupWizard.apk.

## Install once (ROM or KSU/Magisk module)
1. Put the APK at system_ext/app/ThunderSetupWizard/ThunderSetupWizard.apk (it must be a system app).
2. In BOTH setup wizard APKs: add rom/smali/com/thunder/suw/ThunderHooks.smali as a new dex
   (next free classesN.dex) and add the one hook line to the Application class in classes2.dex
   (the patched copies are in rom/smali for reference).
3. Keep the original signatures (replace dex only). Keep a backup of the stock APKs.
4. Delete the odex/vdex (oat folder) of both wizards, then reboot.

## Update later
adb install -r ThunderSetupWizard.apk, then force-stop both wizards.

## Debug
adb logcat -s ThunderSuw            # hook status + view ids of every screen
adb shell settings put global thunder_suw_skin 0   # kill switch

thunder-test.jks is a test key kept in the repo. Keep the repo private and use your own key for release.
