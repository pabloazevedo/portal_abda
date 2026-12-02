# Clientes mobile — Orchestra Portal

| Plataforma | Plano | Código | Build / teste |
|---|---|---|---|
| iOS | [plano-trabalho-ios.md](../docs/plano-trabalho-ios.md) | [ios/](ios/) — SPM + app `PortalMembro` | **Mac** (Xcode) |
| Android | [plano-trabalho-android.md](../docs/plano-trabalho-android.md) | [android/](android/) — `:app` + `:portal-api` | **Ubuntu** `192.168.50.32` |

Contrato: [MOBILE_API.md](../docs/MOBILE_API.md) · PWA: [PWA.md](../docs/PWA.md) · Gaps: [gaps-e-oportunidades.md](../docs/gaps-e-oportunidades.md).

Backend local: `docker compose up -d` → `http://localhost:8000` (no Mac) ou IP LAN do host Docker.

## Status MVP (v1)

| Fase | iOS | Android |
|---|---|---|
| 0 Fundação | Feito | Feito |
| 1 Auth | Feito | Feito |
| 2 Partituras + PDF | Feito | Feito |
| 3 Endurecimento / store scripts | Feito (TestFlight script) | Feito (AAB internal) |
| v1.1 Pinning + biometria | Pendente (checklist no plano) | Pendente (checklist no plano) |

## Device físico

Backend e tablet/iPad na **mesma LAN**.

**iPad / iPhone (Debug):** no Mac, backend em `http://<IP-do-Mac>:8000` (ex.: `192.168.50.16`). Build com `PORTAL_API_BASE_URL=http://<IP>:8000`. Detalhes: [ios/App/README.md](ios/App/README.md).

**Tablet Android:** build no Ubuntu com  
`./gradlew :app:assembleDevDebug -PportalApiBaseUrl=http://<IP-do-backend>:8000`  
e `adb install`. Detalhes: [android/README.md](android/README.md).

## Esteira

```bash
bash scripts/ci/install-hooks.sh
bash scripts/ci/remote-verify.sh                 # fast: scanners ∥ Android
VERIFY_MODE=full bash scripts/ci/remote-verify.sh
```
