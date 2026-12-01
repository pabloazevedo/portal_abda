<div align="center">

# Orchestra Portal — Gestão para Orquestra & Coral

### Plataforma multilíngue para membros, patrimônio, acervo, programação e apps do músico

[![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.115-009688?style=for-the-badge&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![Redis](https://img.shields.io/badge/Redis-7-DC382D?style=for-the-badge&logo=redis&logoColor=white)](https://redis.io/)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/Version-1.3.1-blue?style=for-the-badge)](VERSION)

</div>

---

## Sobre o projeto

O **Orchestra Portal** centraliza a operação administrativa e artística de orquestra e coral: cadastro multimembro, patrimônio com QR/barcode, acervo de partituras, programação de eventos, distribuição digital e clientes mobile (PWA + apps nativos).

Branch de desenvolvimento atual: **`portal_modulos`**. Documentação detalhada em [`docs/`](docs/README.md).

### Problema que resolve

Planilhas dispersas, instrumentos sem rastreio e partituras fora de controle. O portal oferece:

- Cadastro único de pessoa com vários papéis (músico, maestro, chefe de naipe, arquivista, arranjador, coralista, compositor).
- Patrimônio com empréstimos, QR Code e código de barras.
- Acervo (obra / arranjo / partes) + programação e distribuição por janela de acesso.
- Apps e PWA para o músico abrir partituras no celular/tablet.
- i18n nativo (PT-BR, EN, ES).

---

## Funcionalidades

### Pessoas
- Multimembro e hierarquia de maestros; instrumentos N:N; vozes SATB para coralistas.
- Aniversariantes com CSV; formulários i18n.

### Patrimônio
- Identificador interno + UUID; QR e Code128 gerados no cadastro.
- Empréstimos/devoluções; status Disponível / Emprestado / Manutenção / Baixa.

### Acervo e programação
- Obras, arranjos, grade e partes; busca no acervo.
- Eventos, programa, distribuição com janela `available` / `not_yet_available` / `expired`.
- Preview PDF da grade; feed iCal.

### Portal do músico
- **PWA** em `/m/` (liga/desliga em Configurações → Sistema).
- **API** Bearer `/api/v1` — ver [docs/MOBILE_API.md](docs/MOBILE_API.md).
- **iOS** `PortalMembro` (SwiftUI / PDFKit) — Fases 0–3; v1.1 pinning/Face ID.
- **Android** `PortalMembro` (Compose / PdfRenderer) — Fases 0–3; v1.1 pinning/biometria.

### Admin web
- Templates Jinja + **SPA React** (`frontend/`) montada no Docker para módulos selecionáveis.
- Usuários de sistema × membros; release notes / versão (`VERSION`).

### Segurança e qualidade
- bcrypt, sessões assinadas, rate limit, reset one-time, validação por magic bytes, `HTTPS_ONLY`.
- Pipeline: Gitleaks, Bandit, Semgrep, SCA, Trivy, ZAP (containers).
- Mac → Ubuntu: pre-commit `VERIFY_MODE=fast`, pre-push `full`.

---

## Stack

| Camada | Tecnologia |
|---|---|
| Backend | Python 3.12, FastAPI, Uvicorn, SQLAlchemy 2, Jinja2 |
| Dados | PostgreSQL 15, Redis 7 |
| Frontend | Jinja templates + React/Vite (SPA) |
| Mobile | iOS Swift/SPM · Android Kotlin/Compose |
| Ops | Docker Compose, scripts CI/security em `scripts/` |

---

## Como começar

### Pré-requisitos

Docker Engine 24+ e Docker Compose v2. Não é necessário instalar Python/Postgres/Redis no host.

### Instalação

```bash
git clone <seu-repo> portal_abda
cd portal_abda
cp .env.example .env
# Gere SECRET_KEY e ajuste ADMIN_PASSWORD
python -c "import secrets; print(secrets.token_urlsafe(32))"
```

Variáveis principais: `SECRET_KEY`, `DATABASE_URL`, `REDIS_URL`, `HTTPS_ONLY`, `SMTP_*` (opcional). Detalhes: [docs/DEPLOY.md](docs/DEPLOY.md).

### Execução

```bash
docker compose up -d --build
docker compose logs -f app
```

App em **http://localhost:8000** · Swagger API: `/api/docs` · OpenAPI: `/api/openapi.json`.

Na primeira subida: tabelas + seed de `instrumentos_base`.

---

## Ambientes de desenvolvimento

| Função | Host |
|---|---|
| Código, commits, iOS (Xcode) | Mac |
| Docker backend, scanners, Android Gradle/emulador | Ubuntu `192.168.50.32` (`pablo`) |

```bash
bash scripts/ci/install-hooks.sh          # pre-commit=fast, pre-push=full
bash scripts/ci/remote-verify.sh          # scanners ∥ Android no Ubuntu
VERIFY_MODE=full bash scripts/ci/remote-verify.sh
bash scripts/ci/mac-coding-only.sh        # remove Docker local do Mac (opcional)
```

Testes backend:

```bash
docker compose exec app pytest tests/ -q
```

---

## Estrutura de pastas

```
portal_abda/
├── app/                 # FastAPI, models, i18n, routers/
├── frontend/            # SPA React (Vite)
├── templates/ · static/ · uploads/
├── migrations/ · tests/ · tests_audit/
├── mobile/
│   ├── ios/             # SPM PortalMobile + App PortalMembro
│   └── android/         # :portal-api + :app (flavors dev/staging/prod)
├── scripts/
│   ├── ci/              # remote-verify, hooks, mac-coding-only
│   ├── security/        # pipeline.sh (fast | all)
│   ├── android/ · ios/
├── docs/                # status, deploy, mobile, gaps, planos
├── docker-compose.yml · Dockerfile
├── VERSION · requirements.txt · requirements-dev.txt
└── README.md
```

Índice da documentação: [`docs/README.md`](docs/README.md).

| Doc | Conteúdo |
|---|---|
| [DOCS.md](docs/DOCS.md) | Status e backlog |
| [DEPLOY.md](docs/DEPLOY.md) | Deploy VPS / Compose |
| [MOBILE_API.md](docs/MOBILE_API.md) | Contrato `/api/v1` |
| [PWA.md](docs/PWA.md) | Site `/m/` |
| [CHANGELOG.md](docs/CHANGELOG.md) | Versões |
| [gaps-e-oportunidades.md](docs/gaps-e-oportunidades.md) | Lacunas |
| [plano-trabalho-ios.md](docs/plano-trabalho-ios.md) / [android](docs/plano-trabalho-android.md) | Roadmap mobile |

---

## Segurança

Controles: bcrypt (custo 12), cookies assinados, rate limit em login/reset, tokens de reset one-time com hash, uploads por magic bytes, `HTTPS_ONLY` em produção, esteira de scanners no Ubuntu/CI.

**Não abra issue pública** para vulnerabilidades. Use o canal privado da orquestra (`security@…`) com descrição, repro e impacto. Checklist: [docs/DOCS.md](docs/DOCS.md).

---

## Contribuição

Trabalho atual na branch **`portal_modulos`**. Conventional Commits; PEP 8 + type hints; strings i18n nos três idiomas; testes para regras de negócio alteradas.

```bash
git checkout portal_modulos
git checkout -b feat/minha-feature
# ...
bash scripts/ci/install-hooks.sh   # verificação remota no commit/push
docker compose exec app pytest tests/ -q
```

Áreas prioritárias: ensaios/presença, manutenção de instrumentos, S3 em produção, migrations formais, v1.1 mobile (pinning/biometria). Ver [gaps](docs/gaps-e-oportunidades.md).

---

## Licença

MIT — Copyright (c) 2026 Orchestra Portal. Veja `LICENSE`.

---

<div align="center">

*"A música expressa o que não pode ser dito e sobre o que é impossível permanecer em silêncio."* — Victor Hugo

[⬆ Voltar ao topo](#orchestra-portal--gestão-para-orquestra--coral)

</div>
