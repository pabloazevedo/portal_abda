# Plano de trabalho — App iOS (Portal do Membro)

**Objetivo:** app nativo iOS (Swift / SwiftUI) para músicos e coralistas consumirem a API em `/api/v1`, com tokens no Keychain, PDFKit e publicação na App Store.  
**Contrato:** [MOBILE_API.md](MOBILE_API.md) · Gaps: [gaps-e-oportunidades.md](gaps-e-oportunidades.md)  
**Código inicial:** [`mobile/ios/`](../mobile/ios/)

---

## Escopo MVP (v1)

| Inclui | Não inclui (v1) |
|---|---|
| Login / logout / refresh com rotação | Gestão admin (membros, patrimônio, acervo) |
| Lista de partituras por evento + status | Push notifications |
| Abertura de PDF (PDFKit) via Bearer ou ticket `/m/pdf/{ticket}` | Modo offline completo |
| Perfil (`GET /api/v1/auth/me`) | Face ID obrigatório (opcional na v1.1) |
| HTTPS + ATS em produção | Certificate pinning (v1.1) |

---

## Fases

### Fase 0 — Fundação (semana 1)
- [x] Plano documentado e pasta `mobile/ios/`
- [x] Cliente HTTP Swift alinhado à API (`PortalAPIClient`)
- [x] Armazenamento de refresh no Keychain (`KeychainStore`)
- [x] Projeto Xcode (App + Unit Tests) em `mobile/ios/App/` apontando para o pacote `PortalMobile` (`../Sources`)
- [x] Configuração de ambientes: `Debug` → `http://127.0.0.1:8000` (env `PORTAL_API_BASE_URL`); `Release` → HTTPS

**Critério de pronto:** build no simulador abre tela de login. ✅ `xcodebuild` build + test OK.

### Fase 1 — Autenticação (semana 1–2)
- [x] `POST /api/v1/auth/login` com `client: "ios"` (`LoginView` + `AppSession`)
- [x] Access token só em memória; refresh no Keychain (`KeychainStore` / `SessionStore`)
- [x] Interceptor: em `401`, `POST /api/v1/auth/refresh` e retry uma vez (`PortalAPIClient`)
- [x] Logout: `POST /api/v1/auth/logout` + limpar Keychain
- [x] Tela de erro para usuário sem `musician_id` / vínculo
- [x] Restauração de sessão no boot (`restoreSessionIfPossible`)
- [x] Testes unitários/integração do refresh (token antigo inválido após rotação): `RefreshRotationTests` + `RefreshRotationIntegrationTests`

**Critério de pronto:** login → lista → logout no simulador contra stack Docker local. ✅ UI ligada.

### Fase 2 — Partituras (semana 2–3)
- [x] `GET /api/v1/me/partituras` com UI por evento (`PartiturasListView`)
- [x] Badges: `available` | `not_yet_available` | `expired` (`PartituraStatusBadge`)
- [x] Download autenticado do PDF (`PortalAPIClient.downloadPDF`)
- [x] Viewer nativo com **PDFKit** (bytes em memória; sem gravar em Files)
- [x] Empty state e pull-to-refresh
- [x] Unit tests de badges + build/test no simulador

**Critério de pronto:** músico com distribuição `available` abre PDF no simulador/device.

### Fase 3 — Endurecimento e App Store (semana 3–4)
- [x] ATS: só HTTPS em Release (`Info.plist`); exceção Debug documentada (`Info-Debug.plist` + README)
- [x] Não logar tokens / PII (`AppConfig.logsTokensOrPII`; sem `print` de credenciais)
- [x] Privacy Nutrition Labels (`PrivacyInfo.xcprivacy` — conta, sem tracking)
- [x] Ícones (AppIcon 1024), splash/AccentColor, suporte iPhone + iPad (`TARGETED_DEVICE_FAMILY=1,2`)
- [x] Script TestFlight (`scripts/ios/archive-testflight.sh` + `ExportOptions-TestFlight.plist`) — upload requer `DEVELOPMENT_TEAM` da orquestra
- [ ] (v1.1) Certificate pinning; Face ID para reabrir a sessão — ver checklist abaixo

**Critério de pronto (Fase 3 MVP):** build TestFlight instalável pela equipe da orquestra (archive local pronto; envio depende da conta Apple).

#### Pendências para fechar v1.1 (iOS)

**Certificate pinning**
- [ ] Domínio HTTPS estável de staging/prod (não localhost)
- [ ] Pins SPKI (`sha256/…`) do certificado atual + pin de backup para rotação
- [ ] Implementação no cliente (`URLSession` delegate / TrustKit) só em Release/staging
- [ ] Teste: app conecta com pin certo; falha controlada se o cert mudar sem atualizar o pin
- [ ] Procedimento documentado de rotação quando renovar o TLS

**Face ID (reabrir sessão)**
- [ ] Capability Face ID + `NSFaceIDUsageDescription` no Info.plist
- [ ] Fluxo: refresh no Keychain; access token só em memória após `LocalAuthentication`
- [ ] Política de falhas (N tentativas → login completo de novo)
- [ ] Teste em device com Face ID/Touch ID (ou simulador com biometria enroll)
- [ ] Decisão de produto: biometria opcional vs. obrigatória na v1.1

**Comum**
- [ ] Apple Developer Team / `DEVELOPMENT_TEAM` para assinar e testar em device
- [ ] Conta de revisão/demo com partituras

---

## Arquitetura

```
mobile/ios/
├── Package.swift                 # SPM local
├── Sources/PortalMobile/
│   ├── API/PortalAPIClient.swift
│   ├── API/Models.swift
│   ├── Auth/KeychainStore.swift
│   └── Auth/SessionStore.swift
├── App/                          # XcodeGen → PortalMembro.xcodeproj
│   ├── PortalMembro/             # SwiftUI, PDFKit, PrivacyInfo, AppIcon
│   ├── PortalMembroTests/
│   └── project.yml
└── README.md
```

```
LoginView → AppSession / SessionStore
PartiturasListView → PortalAPIClient.listPartituras()
PDFViewer → PDFKit (bytes em memória)
```

---

## Testes

| Camada | O quê |
|---|---|
| Unit (XCTest) | Parse de modelos, Keychain mock, refresh/retry |
| Integração | Contra `localhost:8000` (opt-in; CI com stack Docker) |
| Backend já existente | `tests/test_mobile_api.py` com `client: "ios"` |
| Manual | Simulador iOS 17+ e 1 device físico Safari/ATS |

---

## Dependências do backend

- Conta com vínculo a membro e acesso App/PWA liberado
- Evento com partituras distribuídas e janela `available`
- `HTTPS_ONLY=1` e domínio válido em produção ([DEPLOY.md](DEPLOY.md))

---

## Riscos

| Risco | Mitigação |
|---|---|
| ATS bloqueia HTTP em device | Usar HTTPS de staging cedo; localhost só simulador |
| PDF grande / memória | Stream + PDFKit; evitar carregar bytes inteiros na UI thread |
| Refresh concurrent | Mutex / actor no `SessionStore` |
| Rejeição App Store (conta demo) | Conta de revisão com partituras de exemplo |

---

## Marcos e donos

| Marco | Entrega |
|---|---|
| M1 | Pacote Swift + login no simulador |
| M2 | Lista + PDF |
| M3 | TestFlight |
| M4 | App Store (após feedback da orquestra) |
