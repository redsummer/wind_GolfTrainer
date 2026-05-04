# ProGuard rules for Wind Golf Trainer

# Keep Android classes
-keep class android.** { *; }
-keep class androidx.** { *; }

# Keep Room database classes
-keep class androidx.room.** { *; }
-keepattributes *Annotation*

# Keep custom application classes
-keep class com.golfsystem.coac.** { *; }
-keepclassmembers class com.golfsystem.coac.entity.** { *; }
-keepclassmembers class com.golfsystem.coac.dao.** { *; }

# Keep Serializable classes
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}

# Remove logging
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}
