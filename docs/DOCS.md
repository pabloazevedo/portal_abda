# Orchestra Portal — Documentação do Projeto

Documento vivo de status, backlog e notas operacionais.  
Setup: [../README.md](../README.md) · Deploy: [DEPLOY.md](DEPLOY.md) · Gaps: [gaps-e-oportunidades.md](gaps-e-oportunidades.md).

**Atualizado:** 2026-11-26 · Branch: `portal_modulos` · Versão app: ver `VERSION` (1.3.1)

---

## 1. Status atual (resumo)

| Área | Situação |
|---|---|
| Pessoas (multi-papéis, instrumentos, organograma) | Maduro |
| Patrimônio + QR / barcode + empréstimo | Maduro |
| Auth, RBAC, reset de senha, i18n PT/EN/ES | Maduro |
| Acervo: Obra + Arranjo + grade + partes | Implementado |
| Programação: eventos, programa, iCal | Implementado |
| Distribuição de partituras + API mobile `/api/v1` | Implementado |
| PWA `/m/` | Implementado |
| SPA React (módulos selecionáveis) | Implementado (build no Docker) |
| App iOS PortalMembro (Fases 0–3) | MVP pronto; v1.1 pinning/Face ID pendente |
| App Android PortalMembro (Fases 0–3) | MVP pronto; v1.1 pinning/biometria pendente |
| Esteira de segurança (containers + Ubuntu CI) | Implementada (`fast` no commit, `full` no push) |
| Ensaios / presença / afastamentos | Pendente |
| Manutenção de instrumentos (OS) | Pendente |
| Reserva de salas | Pendente |
| S3 obrigatório em produção | Parcial (volume Docker no MVP) |
| Validação avançada de partitura (OCR/fuzzy) | Stub |

---

## 2. Backlog priorizado

### Alta prioridade

1. **Ensaio + Presença (`Attendance`)** — métrica operacional da regência.
2. **Licenças / afastamentos** — quórum e convocação.
3. **Ordens de manutenção** — status `Manutencao` sem workflow.
4. **Storage S3 em produção** — sair do volume do container quando escalar.
5. **Migrations formais** — hoje SQL manual + `create_all()`; Alembic ou runner.

### Média prioridade

- Self-service do músico no web (além dos apps nativos).
- Convocação por e-mail no evento.
- Ampliar testes da API mobile e DAST autenticado.
- Harden de cabeçalhos (CSP, CSRF nos forms, `nosniff`).
- Mobile-first nos formulários admin Jinja/SPA.

### Baixa / v1.1 mobile

- iOS: certificate pinning + Face ID ([plano iOS](plano-trabalho-ios.md)).
- Android: `CertificatePinner` + biometria ([plano Android](plano-trabalho-android.md)).
- OCR/tags, RFID, OneDrive/Graph, dashboard do maestro.

---

## 3. Segurança (checklist operacional)

Já presente: bcrypt, sessões assinadas, rate limit no login, reset one-time, validação de upload, RBAC, `HTTPS_ONLY`, pipeline containerizada (Gitleaks, Bandit, Semgrep, SCA, Trivy, ZAP).

Antes de produção:

- [ ] `SECRET_KEY` forte (≥ 32 chars), nunca o default
- [ ] `ADMIN_PASSWORD` definido; trocar senha do admin no 1º login
- [ ] Credenciais DB/Redis só via secrets / `.env` (não commitadas)
- [ ] Cookies `HTTPS_ONLY=1` atrás de TLS
- [ ] Bucket S3 privado quando ativado
- [ ] Backup do Postgres habilitado

Reportar vulnerabilidades por canal privado (não issue pública). Ver README.

---

## 4. Testes e esteira

| Suíte | Onde | Foco |
|---|---|---|
| Pytest | `tests/`, `tests_audit/` | Regressão, a11y, IDOR |
| Security pipeline | `scripts/security/pipeline.sh` | `fast` (scanners ∥) ou `all` (+ image + DAST) |
| Remote verify | `scripts/ci/remote-verify.sh` | Ubuntu: security ∥ Android Gradle |
| iOS | Mac: `swift test` + `xcodebuild` | SPM + app simulador/device |
| Android | Ubuntu: `./gradlew …` | Unit + APK/AAB |

### Hooks (Mac → Ubuntu)

```bash
bash scripts/ci/install-hooks.sh
# pre-commit → VERIFY_MODE=fast  (~1 min)
# pre-push   → VERIFY_MODE=full  (image + ZAP)
```

```bash
bash scripts/ci/remote-verify.sh
VERIFY_MODE=full bash scripts/ci/remote-verify.sh
docker compose exec app pytest tests/ -q
```

GitHub Actions: `.github/workflows/security.yml`.

---

## 5. Mobile — onde testar

| Plataforma | Build | Device físico |
|---|---|---|
| iOS | Mac + Xcode | iPad/iPhone: `PORTAL_API_BASE_URL=http://<IP-LAN>:8000` |
| Android | Ubuntu `192.168.50.32` | Tablet: `assembleDevDebug -PportalApiBaseUrl=http://<IP-LAN>:8000` + `adb install` |

Detalhes: [mobile/README.md](../mobile/README.md), planos iOS/Android.

---

## 6. Histórico de documentação

Relatórios pontuais foram consolidados aqui, em [DEPLOY.md](DEPLOY.md) e [gaps-e-oportunidades.md](gaps-e-oportunidades.md). Fonte da verdade: código em `app/`, `frontend/`, `mobile/` e `docker-compose.yml`.
