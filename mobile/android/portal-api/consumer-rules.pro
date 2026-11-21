# Keep kotlinx.serialization generated serializers for API models.
-keepattributes *Annotation*, InnerClasses, Signature
-dontnote kotlinx.serialization.AnnotationsKt
-keep,includedescriptorclasses class org.orchestra.portal.api.**$$serializer { *; }
-keepclassmembers class org.orchestra.portal.api.** {
    *** Companion;
}
-keepclasseswithmembers class org.orchestra.portal.api.** {
    kotlinx.serialization.KSerializer serializer(...);
}
-keep class org.orchestra.portal.api.PortalApiException { *; }
-keep class org.orchestra.portal.api.PortalApiException$* { *; }
