# Pipeline de segurança

Orquestrador: `pipeline.sh` (containers). Invocado pelo Ubuntu via `scripts/ci/remote-verify.sh` ou CI.

```bash
bash scripts/security/pipeline.sh fast   # Gitleaks, Bandit, Semgrep, SCA, Trivy FS (paralelo)
bash scripts/security/pipeline.sh all    # + imagem Docker + Trivy image + ZAP
```

Relatórios em `security-reports/` (gitignored). Política e backlog: [docs/DOCS.md](../../docs/DOCS.md).