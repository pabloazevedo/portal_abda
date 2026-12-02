# Plano de trabalho — App Android (Portal do Membro)

**Objetivo:** app nativo Android (Kotlin / Jetpack Compose) para músicos e coralistas consumirem a API em `/api/v1`, com refresh no Keystore/EncryptedSharedPreferences, PdfRenderer e publicação na Play Store.  
**Contrato:** [MOBILE_API.md](MOBILE_API.md) · Gaps: [gaps-e-oportunidades.md](gaps-e-oportunidades.md)  
**Código inicial:** [`mobile/android/`](../mobile/android/)

---

## Escopo MVP (v1)

| Inclui | Não inclui (v1) |
|---|---|
| Login / logout / refresh com rotação | Gestão admin |
| Lista de partituras por evento + status | FCM / push |
| Abertura de PDF (PdfRenderer ou Custom Tabs no ticket) | Offline completo |
| Perfil (`GET /api/v1/auth/me`) | Biometria obrigatória (v1.1) |
| HTTPS + Network Security Config | Certificate pinning (v1.1) |

---

## Fases

### Fase 0 — Fundação (semana 1)
- [x] Plano documentado e pasta `mobile/android/`
- [x] Cliente HTTP Kotlin alinhado à API (`PortalApiClient`)
- [x] Persistência segura do refresh (`SecureTokenStore`)
- [x] Projeto Gradle (app + `:portal-api` library) em `mobile/android/`
- [x] Flavors: `dev` (cleartext LAN), `staging`, `prod` (HTTPS only)
- [x] Scripts de setup no Ubuntu de build/emulador (`scripts/android/`) — host `192.168.50.32` (`ub2404202405`)
- [x] Validar `assembleDevDebug` + emulador no Ubuntu (`Portal_API35`, APK instalado, `MainActivity` em foreground)

**Critério de pronto:** `assembleDevDebug` abre tela de login no emulador Ubuntu. ✅

### Fase 1 — Autenticação (semana 1–2)
- [x] `POST /api/v1/auth/login` com `client: "android"`
- [x] Access token em memória (`StateFlow` via `SessionViewModel`); refresh em EncryptedSharedPreferences / Keystore
- [x] Retry em `401` + refresh único (`PortalApiClient`)
- [x] Logout: `POST /api/v1/auth/logout` + limpar store
- [x] Tela quando `has_musician_link == false`
- [x] Testes JUnit do fluxo de refresh (`RefreshRotationTest` + MockWebServer)

**Critério de pronto:** login → partituras → logout no emulador Ubuntu contra Docker.

### Fase 2 — Partituras (semana 2–3)
- [x] `GET /api/v1/me/partituras` em Compose (LazyColumn por evento)
- [x] Chips de status: `available` | `not_yet_available` | `expired`
- [x] Download Bearer do PDF (`PortalApiClient.downloadPDF`)
- [x] Viewer com **PdfRenderer**; cache em cache dir privado, apagar ao fechar
- [x] Pull-to-refresh + empty state

**Critério de pronto:** músico de teste abre PDF no emulador Ubuntu.

### Fase 3 — Endurecimento e Play Store (semana 3–4)
- [x] `network_security_config.xml`: cleartext só em `dev` (hosts LAN); staging/prod HTTPS only
- [x] ProGuard/R8 sem vazar strings de token (`minifyEnabled` + `proguard-rules.pro`)
- [x] Data safety form documentado (`PLAY_DATA_SAFETY.md` — conta, sem ads/tracking)
- [x] Ícones adaptive, edge-to-edge, tablets (`sw600dp` / `supports-screens`)
- [x] Script AAB internal testing (`scripts/android/bundle-internal.sh`) — upload Play Console pela orquestra
- [ ] (v1.1) Certificate pinning (OkHttp `CertificatePinner`); biometria — ver checklist abaixo

**Critério de pronto (Fase 3 MVP):** AAB gerável localmente; instalação na faixa interna depende da conta Play da orquestra.

#### Pendências para fechar v1.1 (Android)

**Certificate pinning (`CertificatePinner`)**
- [ ] Domínio HTTPS real de staging/prod (não `10.0.2.2` / HTTP do flavor `dev`)
- [ ] Pins SPKI (`sha256/…`) do certificado atual + pin de backup para rotação
- [ ] `OkHttpClient` com `CertificatePinner` só em flavors `staging`/`prod`
- [ ] Teste: build staging/prod aponta ao host; falha esperada se o cert mudar sem atualizar o pin
- [ ] Procedimento documentado de rotação quando renovar o TLS

**Biometria (reabrir sessão)**
- [ ] Dependência `androidx.biometric` + `BiometricPrompt`
- [ ] Fluxo: refresh no EncryptedSharedPreferences/Keystore; access token só após biometria
- [ ] Política de falhas (N tentativas → tela de login)
- [ ] Emulador com fingerprint enroll (`adb`) ou device com sensor
- [ ] Decisão de produto: biometria opcional vs. obrigatória na v1.1

**Comum**
- [ ] Build `staging`/`prodRelease` (não só `devDebug`)
- [ ] Conta Play / keystore de upload (`PORTAL_UPLOAD_STORE_*`) para instalar AAB de teste
- [ ] Conta de músico de teste com vínculo e partituras

---

## Arquitetura

```
mobile/android/
├── settings.gradle.kts
├── app/                          # Compose: login, partituras, PDF; flavors
├── portal-api/                   # OkHttp + serialization + sessão
│   └── src/main/java/org/orchestra/portal/
│       ├── api/PortalApiClient.kt
│       ├── api/Models.kt
│       ├── auth/SecureTokenStore.kt
│       └── auth/SessionRepository.kt
└── README.md
```

Build/emulador: Ubuntu `192.168.50.32` (`scripts/android/`, `scripts/ci/remote-verify.sh`).

```
LoginScreen → SessionViewModel / SessionRepository
PartiturasScreen → PortalApiClient.listPartituras()
PdfScreen → PdfRenderer (cache privado)
```

---

## Testes

| Camada | O quê |
|---|---|
| Unit (JUnit) | Models, SecureTokenStore fake, Authenticator |
| Instrumented | Emulador API 29+ contra backend local |
| Backend já existente | `tests/test_mobile_api.py` (login android + refresh) |
| Manual | Emulador + 1 device físico |

---

## Dependências do backend

- Conta com vínculo a membro e acesso App liberado
- Distribuição de partituras com status `available`
- Staging HTTPS ([DEPLOY.md](DEPLOY.md))

---

## Riscos

| Risco | Mitigação |
|---|---|
| Cleartext em prod | Flavor `prod` sem cleartext; lint CI |
| Scoped storage / PDF | Cache privado do app; não usar Downloads públicos |
| Refresh race | Mutex no `SessionRepository` |
| Play rejeição | Conta de demonstração com partituras |

---

## Marcos

| Marco | Entrega |
|---|---|
| M1 | Library Kotlin + login no emulador |
| M2 | Lista + PDF |
| M3 | Internal testing |
| M4 | Produção Play Store |
