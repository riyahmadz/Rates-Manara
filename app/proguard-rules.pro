# Keep WebView JavaScript interface methods (none currently used, but kept for safety
# if a JS bridge is added later).
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
