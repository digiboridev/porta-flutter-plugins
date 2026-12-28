# R8 must not reshape the classes of Media3 Transformer. Several of them keep a
# nullable android.media.metrics.LogSessionId, a class that exists since Android 12
# only. Merged with unrelated classes, such a field becomes a plain Object and gets
# a cast to LogSessionId where it is read; below Android 12 that cast fails even
# for null, and Transformer.start() throws NoClassDefFoundError on the main thread.
# Unused code is still removed and names are still shortened.
-keep,allowshrinking,allowobfuscation class androidx.media3.transformer.** { *; }
