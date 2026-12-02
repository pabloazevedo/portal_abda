# Gaps e oportunidades

Documento vivo das lacunas conhecidas e das oportunidades de evolução.  
Atualizado: 2026-11-26. Fonte: [DOCS.md](DOCS.md), [MOBILE_API.md](MOBILE_API.md), [PWA.md](PWA.md), planos iOS/Android.

---

## 1. Produto (funcional)

| Gap | Impacto | Oportunidade |
|---|---|---|
| Ensaios e presença | Regência sem métrica operacional | Modelo `Attendance`, lista por ensaio, exportação |
| Licenças / afastamentos | Quórum e convocação manuais | Fluxo de afastamento com impacto em convocação |
| Ordens de manutenção | Status `Manutencao` sem workflow | OS com histórico, prazo e responsável |
| Reserva de salas | Fora do portal | Calendário de salas integrado à programação |
| Self-service web do músico | Depende da secretaria (apps nativos cobrem partituras) | Área web: ensaios, empréstimos, perfil |
| Matching de instrumentos | Partes vs catálogo inconsistente | Unificar `instrumentos_base` com nomes das partes |
| Convocação por e-mail no evento | Só distribuição de partituras | E-mail de convocação além do link |
| OCR / tags no acervo | Busca só metadados | Indexação de conteúdo e tags |
| Integração OneDrive / Google Drive | Uploads locais ou S3 parcial | Sync com repositórios da orquestra |
| Dashboard do maestro | Visão fragmentada | Painel de presença, naipe e programa |
| RFID no patrimônio | Só QR / barcode | Etiquetas RFID |

---

## 2. Mobile (iOS / Android)

Planos: [plano-trabalho-ios.md](plano-trabalho-ios.md) · [plano-trabalho-android.md](plano-trabalho-android.md) · [`mobile/`](../mobile/).

| Gap | Impacto | Oportunidade |
|---|---|---|
| v1.1 iOS: pinning + Face ID | MVP store-ready; hardening extra | Checklist no plano iOS |
| v1.1 Android: `CertificatePinner` + biometria | Idem | Checklist no plano Android |
| Upload TestFlight / Play internal | Scripts prontos; falta conta Apple/Play da orquestra | `DEVELOPMENT_TEAM` / `PORTAL_UPLOAD_STORE_*` |
| Domínio HTTPS de staging | Pinning e Release reais bloqueados | Staging com TLS válido |
| PWA no iOS | Sem `beforeinstallprompt` | Onboarding A2HS e offline seguro |
| Formulários admin mobile-first | UX pobre no celular | Layout responsivo Jinja/SPA |
| Ampliar `tests/test_mobile_api.py` | Cobertura parcial logout/forgot | Mais casos client=ios/android |

**Já entregue (não são gaps):** apps PortalMembro iOS/Android Fases 0–3 (auth, partituras, PDF, ATS/NSC, ícones, AAB/TestFlight scripts); build Android no Ubuntu; testes iOS no Mac.

---

## 3. Infraestrutura e dados

| Gap | Impacto | Oportunidade |
|---|---|---|
| S3 parcial em produção | Uploads no volume do container | S3 + lifecycle + backup |
| Migrations manuais + `create_all()` | Risco em upgrades | Alembic (ou runner) na esteira |
| DB e Redis no mesmo host (MVP) | Menos resiliência | Serviços gerenciados + backups |
| Validação avançada de partitura | Stub OCR/fuzzy | Pipeline com score e quarentena |
| Observabilidade | Logs básicos | Métricas, tracing, alertas além de `/healthz` |

---

## 4. Segurança e qualidade

| Gap | Impacto | Oportunidade |
|---|---|---|
| CSRF / CSP / cabeçalhos | ZAP ainda gera WARN | CSRF nos forms, CSP, `X-Frame-Options`, `nosniff` |
| IDOR horizontal | Mais RBAC de papel que objeto | Testes de recurso de outro usuário |
| Rate limit só em rotas críticas | Outras superfícies abertas | Limites em busca e scan públicos |
| DAST sem autenticação | ZAP só vê login | Perfil autenticado no ZAP |
| CVEs OS na imagem base | Trivy pode reportar unfixed | Rebuild periódico / distroless |
| A11y e regressão | Playwright parcial | Expandir login, patrimônio, acervo |

**Já entregue:** pipeline containerizada; pre-commit `fast` e pre-push `full` via Ubuntu; remediações de deps e SQL bound queries no histórico recente.

---

## 5. Priorização sugerida

1. **Alta** — Ensaios/presença; S3 em produção; migrations; harden CSP/CSRF.
2. **Média** — Self-service web; testes API mobile; DAST autenticado; forms mobile-first.
3. **Baixa / v1.1** — Pinning + biometria iOS/Android; OCR; RFID; Graph; dashboard maestro.

Detalhe operacional: [DOCS.md](DOCS.md). Contrato mobile: [MOBILE_API.md](MOBILE_API.md).
