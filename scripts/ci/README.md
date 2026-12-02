# CI local — Mac → Ubuntu

Verificação remota no host Ubuntu `192.168.50.32` (usuário `pablo`): scanners de segurança e build/testes Android. O Mac não precisa de Docker/Android SDK para commits.

| Script | Função |
|---|---|
| `install-hooks.sh` | Instala hooks git (`pre-commit` = fast, `pre-push` = full) |
| `remote-verify.sh` | SSH → Ubuntu: `pipeline.sh` ∥ Gradle Android |
| `mac-coding-only.sh` | Remove stack Docker local do Mac (opcional) |

```bash
bash scripts/ci/install-hooks.sh
bash scripts/ci/remote-verify.sh
VERIFY_MODE=full bash scripts/ci/remote-verify.sh
```

| `VERIFY_MODE` | Conteúdo |
|---|---|
| `fast` (default no commit) | Gitleaks, Bandit, Semgrep, SCA, Trivy FS (+ Android) |
| `full` (default no push) | `fast` + build de imagem + Trivy image + ZAP |

Detalhes do produto: [docs/DOCS.md](../../docs/DOCS.md) · Android: [mobile/android/README.md](../../mobile/android/README.md).
