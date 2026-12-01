# Portal Membro — Android

Projeto Gradle multi-módulo ([plano Android](../../docs/plano-trabalho-android.md)).

| Módulo | Papel |
|---|---|
| `:portal-api` | Cliente HTTP, modelos, sessão / Keystore |
| `:app` | Compose — login, partituras, PDF; flavors `dev` / `staging` / `prod` |

## Host de build (Ubuntu)

**Mac = só código.** Emulador, Gradle e esteira: `192.168.50.32` (`pablo`).

```bash
bash scripts/ci/remote-verify.sh                 # fast: scanners ∥ Android
VERIFY_MODE=full bash scripts/ci/remote-verify.sh
bash scripts/ci/install-hooks.sh                 # pre-commit=fast, pre-push=full
bash scripts/android/setup-ubuntu-user.sh        # SDK + AVD (uma vez)
```

```bash
cd mobile/android
./gradlew :portal-api:test :app:testDevDebugUnitTest :app:assembleDevDebug
# Internal testing AAB (Fase 3):
bash ../../scripts/android/bundle-internal.sh    # FLAVOR=prod|staging|dev
```

Data safety Play Console: [PLAY_DATA_SAFETY.md](PLAY_DATA_SAFETY.md).

## Flavors / ATS

| Flavor | Cleartext | API default |
|---|---|---|
| `dev` | só hosts LAN listados | `http://10.0.2.2:8000` |
| `staging` | não | `https://staging.example.org` |
| `prod` | não | `https://portal.example.org` |

Release: R8/minify ativo; assinatura via `PORTAL_UPLOAD_STORE_*` ou debug (smoke).

## Device físico (tablet)

Mesma LAN que o backend. Exemplo apontando ao Mac/Ubuntu que roda o Docker:

```bash
cd mobile/android
./gradlew :app:assembleDevDebug -PportalApiBaseUrl=http://192.168.50.16:8000
adb install -r app/build/outputs/apk/dev/debug/app-dev-debug.apk
```

Confirme que `network_security_config` do flavor `dev` permite o host LAN usado.

## Fase 3

- Cleartext só em `dev` (domain-config)
- ProGuard/R8 sem vazar tokens
- Ícone adaptive + edge-to-edge + tablets (`sw600dp`)
- AAB internal: `scripts/android/bundle-internal.sh`
- v1.1: certificate pinning + biometria (pendente — checklist no plano)
