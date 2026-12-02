package org.orchestra.portal.membro

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import java.io.File

/** Artefatos da Fase 3 (cleartext, ícones, ProGuard) no source tree. */
class Phase3HardeningTest {
    private fun mustFile(vararg relative: String): File {
        val bases = listOf(File("."), File("app"), File("mobile/android/app"))
        for (base in bases) {
            for (rel in relative) {
                val f = File(base, rel)
                if (f.exists()) return f
            }
        }
        error("Arquivo não encontrado: ${relative.joinToString(" | ")}")
    }

    @Test
    fun prodNetworkSecurityDisallowsCleartext() {
        val text = mustFile("src/prod/res/xml/network_security_config.xml").readText()
        assertTrue(text.contains("cleartextTrafficPermitted=\"false\""))
        assertFalse(text.contains("cleartextTrafficPermitted=\"true\""))
    }

    @Test
    fun stagingNetworkSecurityDisallowsCleartext() {
        val text = mustFile("src/staging/res/xml/network_security_config.xml").readText()
        assertTrue(text.contains("cleartextTrafficPermitted=\"false\""))
    }

    @Test
    fun devNetworkSecurityRestrictsCleartextToLanHosts() {
        val text = mustFile("src/dev/res/xml/network_security_config.xml").readText()
        assertTrue(text.contains("10.0.2.2"))
        assertTrue(text.contains("<base-config cleartextTrafficPermitted=\"false\""))
        assertTrue(text.contains("cleartextTrafficPermitted=\"true\""))
    }

    @Test
    fun adaptiveLauncherIconsPresent() {
        assertTrue(mustFile("src/main/res/mipmap-anydpi-v26/ic_launcher.xml").exists())
        assertTrue(mustFile("src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml").exists())
        assertTrue(mustFile("src/main/res/drawable/ic_launcher_foreground.xml").exists())
    }

    @Test
    fun proguardRulesCoverApiModels() {
        val text = mustFile("proguard-rules.pro").readText()
        assertTrue(text.contains("serializer") || text.contains("serialization"))
        assertTrue(text.contains("PortalApiException") || text.contains("okhttp"))
    }
}
