# Google Mobile Ads pulls in WorkManager 2.7 / Room 2.2. Their consumer rules
# retain the classes but not the constructors invoked through reflection.
# R8 full mode can otherwise remove them before AndroidX Startup runs.
-keep class * extends androidx.room.RoomDatabase {
    <init>();
}

# WorkManager also creates input mergers through Class.newInstance().
-keep class * extends androidx.work.InputMerger {
    public <init>();
}
