# Fase 3 — Release minificado. Não logar / não manter strings de token em cleartext no APK.

# Kotlin / Coroutines
-keepclassmembers class kotlinx.coroutines.** { *; }
-dontwarn kotlinx.coroutines.**

# OkHttp / Okio
-dontwarn okhttp3.**
-dontwarn okio.**
-keepnames class okhttp3.internal.publicsuffix.PublicSuffixDatabase

# kotlinx.serialization (modelos da API)
-keepattributes *Annotation*, InnerClasses, Signature, Exception
-keep,includedescriptorclasses class org.orchestra.portal.api.**$$serializer { *; }
-keepclassmembers class org.orchestra.portal.api.** {
    *** Companion;
}
-keepclasseswithmembers class org.orchestra.portal.api.** {
    kotlinx.serialization.KSerializer serializer(...);
}

# Exceções de domínio (mensagens de UI)
-keep class org.orchestra.portal.api.PortalApiException { *; }
-keep class org.orchestra.portal.api.PortalApiException$* { *; }

# Security crypto / Tink
-dontwarn com.google.crypto.tink.**
-keep class androidx.security.crypto.** { *; }

# Compose / ViewModel — manter apenas o necessário
-keep class org.orchestra.portal.membro.MainActivity { *; }
-keep class * extends androidx.lifecycle.ViewModel

# Remover logs em release (se Log for usado no futuro)
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}
