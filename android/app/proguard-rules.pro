# Keep WorkManager and Room database classes instantiated via reflection
-keep class androidx.work.** { *; }
-keep class * extends androidx.work.ListenableWorker { *; }
-keep class * extends androidx.work.InputMerger { *; }
-keep class * extends androidx.room.RoomDatabase { *; }
-keep class * extends androidx.room.RoomOpenHelper { *; }
-keep class androidx.work.impl.WorkDatabase { *; }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }

# Keep flutter_local_notifications (including Gson / TypeToken reflection)
-keep class com.dexterous.** { *; }
-keepattributes Signature
-keepattributes *Annotation*
-keep class com.google.gson.** { *; }
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken { *; }

# Keep home_widget and our AppWidgetProvider
-keep class es.antonborri.home_widget.** { *; }
-keep class com.attendflow.attend_flow.AttendanceWidgetProvider { *; }

# Keep AndroidX startup initializers
-keep class androidx.startup.** { *; }
-keep class * extends androidx.startup.Initializer { *; }
