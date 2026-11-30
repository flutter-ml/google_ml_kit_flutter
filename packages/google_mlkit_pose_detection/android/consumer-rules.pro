# Consumer R8/ProGuard rules for apps that depend on google_mlkit_pose_detection.
# Without them, release builds with R8 full mode (default since AGP 9) crash on launch.

# WorkManager (pulled in by ML Kit) creates WorkDatabase_Impl by reflection,
# so its no-arg constructor must not be removed.
-keep class androidx.work.impl.WorkDatabase_Impl { <init>(); }
