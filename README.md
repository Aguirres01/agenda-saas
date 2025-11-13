# AgendaSaaS — Monorepo

Este repositório contém:

- `web/` — aplicação web (Next.js + TypeScript + Tailwind)
- `mobile/` — app mobile (Flutter) para Android/iOS
- `supabase/` — schema do banco, RLS e Edge Functions
- `docs/` — documentação no formato “livro de engenharia”

## Próximos passos (resumo)

1. Criar projeto no Supabase e aplicar `supabase/schema.sql` e `supabase/rls_policies.sql`.
2. Criar projeto no Vercel apontando para `web/` (Next.js).
3. Configurar variáveis de ambiente em `web/.env.local` com `NEXT_PUBLIC_SUPABASE_URL` e `NEXT_PUBLIC_SUPABASE_ANON_KEY`.
4. Rodar `npm install` e `npm run dev` dentro de `web/`.
5. Criar projeto Flutter usando o conteúdo de `mobile/` e testar no emulador ou dispositivo.
6. Evoluir a partir dos documentos em `docs/`.

Leia `docs/06-dev-guide.md` para instruções mais detalhadas de desenvolvimento.
