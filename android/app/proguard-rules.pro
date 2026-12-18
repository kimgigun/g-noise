# Flutter wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Just Audio
-keep class com.google.android.exoplayer2.** { *; }

# Flutter engine references Play Core (deferred components), not used by this app
-dontwarn com.google.android.play.core.**
