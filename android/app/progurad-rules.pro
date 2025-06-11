####################################
# Flutter Engine
####################################
-keep class io.flutter.** { *; }
-dontwarn io.flutter.**

####################################
# Firebase + Jackson JSON
####################################
-keep class com.fasterxml.jackson.** { *; }
-dontwarn com.fasterxml.jackson.databind.**
-dontwarn com.fasterxml.jackson.core.**
-dontwarn com.fasterxml.jackson.**

# Suppress missing class warnings from R8 (generated automatically)
-dontwarn java.beans.ConstructorProperties
-dontwarn java.beans.Transient
-dontwarn org.w3c.dom.bootstrap.DOMImplementationRegistry

# Optional: Avoid stripping reflection-used classes
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes InnerClasses
-keepattributes EnclosingMethod
