# Portal Mobile — iOS (SPM)

Pacote Swift **PortalMobile** + app **PortalMembro** ([plano iOS](../../docs/plano-trabalho-ios.md)).  
Fases 0–3 concluídas; v1.1 (pinning / Face ID) documentada no plano.

## Conteúdo do pacote

- `PortalAPIClient` — login / refresh / logout / me / partituras / PDF (`client: "ios"`)
- `KeychainStore` — refresh token no Keychain
- `SessionStore` — access token em memória

## App Xcode

O app vive em [`App/`](App/) e depende deste pacote via SPM local.

```bash
open mobile/ios/App/PortalMembro.xcodeproj
```

Detalhes (ATS, TestFlight, device): [App/README.md](App/README.md).

## Uso do pacote

```swift
import PortalMobile

let client = PortalAPIClient(baseURL: URL(string: "http://127.0.0.1:8000")!)
let tokens = try await client.login(username: "musico", password: "…")
let lista = try await client.listPartituras()
```

## Testes (Mac)

```bash
cd mobile/ios && swift test

cd mobile/ios/App
xcodebuild -project PortalMembro.xcodeproj -scheme PortalMembro \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  CODE_SIGNING_ALLOWED=NO test
```

Android / scanners: Ubuntu — ver [../README.md](../README.md).
