# Frontend SPA — Orchestra Portal

SPA **React + TypeScript + Vite** montada no build Docker e servida junto com o backend FastAPI/Jinja para módulos selecionáveis da área administrativa.

## Desenvolvimento local (opcional)

Com o backend em `http://localhost:8000`:

```bash
cd frontend
npm install
npm run dev
```

Build de produção (também feito na imagem Docker):

```bash
npm run build
```

## Escopo

- Rotas e páginas em `src/pages/`, layouts em `src/layouts/`
- Auth/API client em `src/auth/` e `src/api/`
- i18n alinhado ao portal (`src/i18n/`)

Templates Jinja em `templates/` continuam cobrindo fluxos server-rendered. Status do produto: [docs/DOCS.md](../docs/DOCS.md).
