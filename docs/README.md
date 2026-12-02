# Documentação — Orchestra Portal

Visão geral e setup: [../README.md](../README.md).  
Branch de trabalho atual: **`portal_modulos`**.

| Documento | Conteúdo |
|---|---|
| [DOCS.md](DOCS.md) | Status do produto, backlog e checklist operacional |
| [DEPLOY.md](DEPLOY.md) | Deploy com Docker Compose / VPS |
| [MOBILE_API.md](MOBILE_API.md) | Contrato da API mobile (`/api/v1`) |
| [PWA.md](PWA.md) | Site mobile / PWA (`/m/`) |
| [CHANGELOG.md](CHANGELOG.md) | Histórico de versões |
| [gaps-e-oportunidades.md](gaps-e-oportunidades.md) | Lacunas, débitos técnicos e oportunidades |
| [plano-trabalho-ios.md](plano-trabalho-ios.md) | App iOS — Fases 0–3 feitas; v1.1 (pinning/Face ID) pendente |
| [plano-trabalho-android.md](plano-trabalho-android.md) | App Android — Fases 0–3 feitas; v1.1 (pinning/biometria) pendente |

## Clientes e scripts

| Caminho | Conteúdo |
|---|---|
| [../mobile/README.md](../mobile/README.md) | Índice dos clientes nativos |
| [../mobile/ios/README.md](../mobile/ios/README.md) · [App/README.md](../mobile/ios/App/README.md) | SPM + app Xcode `PortalMembro` (testes no Mac) |
| [../mobile/android/README.md](../mobile/android/README.md) · [PLAY_DATA_SAFETY.md](../mobile/android/PLAY_DATA_SAFETY.md) | Gradle `:app`+`:portal-api` (build no Ubuntu) |
| [../scripts/ci/](../scripts/ci/) | `remote-verify` (Ubuntu), hooks fast/full, Mac coding-only |
| [../scripts/security/](../scripts/security/) | Pipeline Gitleaks…ZAP |
| [../scripts/android/](../scripts/android/) · [../scripts/ios/](../scripts/ios/) | Setup emulador, AAB, TestFlight |

## Ambientes de desenvolvimento

| O quê | Onde |
|---|---|
| Código / commits | Mac (branch `portal_modulos`) |
| Backend Docker, scanners, Android Gradle/emulador | Ubuntu `192.168.50.32` (`pablo`) |
| iOS build/test/device | Mac (Xcode) |
| Pre-commit | `VERIFY_MODE=fast` → Ubuntu (~1 min) |
| Pre-push / verificação completa | `VERIFY_MODE=full` → + image + ZAP |
