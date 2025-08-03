# Flutter engine and plugins
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.** { *; }
-dontwarn io.flutter.embedding.**

# Firebase (if used)
-keepattributes SourceFile, LineNumberTable
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Kotlin metadata
-keep class kotlin.Metadata { *; }

# If using Gson
# -keep class com.google.gson.** { *; }
# -dontwarn com.google.gson.**
