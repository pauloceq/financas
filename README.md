# Finanças do Paulo

App de controle financeiro pessoal: lançamentos, contas e cartões, orçamento, metas, análises e dicas automáticas. Funciona no navegador e pode ser instalado no celular como aplicativo.

- **Site:** https://pauloceq.github.io/financas/
- **Dados:** ficam no Supabase, nas tabelas `fin_meta` e `fin_tx`, e cada conta só enxerga os próprios dados (RLS). Nenhum dado financeiro fica neste repositório.
- **Login:** o mesmo e-mail e senha do painel da loja, se usar o mesmo projeto do Supabase.

## Configuração (uma vez só)

1. **GitHub Pages:** em *Settings → Pages*, escolha *Deploy from a branch*, depois `main` e `/ (root)`, e clique em *Save*.
2. **Tabelas:** no Supabase, abra *SQL Editor → New query*, cole o conteúdo de [`schema.sql`](schema.sql) e clique em *Run*. O app também mostra esse texto se as tabelas ainda não existirem. O script não mexe nas tabelas da loja.
3. **Primeiro acesso:** abra o site e informe a Project URL e a chave *anon/publishable* do Supabase. Se o painel da loja já estiver configurado neste navegador, o app usa a mesma configuração sozinho. Depois é só entrar e escolher o arquivo de backup para importar os dados.

## Instalar no celular

- **Android (Chrome):** menu ⋮ → *Instalar app*.
- **iPhone (Safari):** botão Compartilhar → *Adicionar à Tela de Início*.

## Arquivos

| Arquivo | Para que serve |
|---|---|
| `index.html` | O app inteiro (HTML, CSS e JavaScript) |
| `manifest.webmanifest`, `icon-*.png`, `icon.svg` | Nome e ícone do app instalado |
| `sw.js` | Guarda a estrutura do app para abrir rápido e sem internet |
| `schema.sql` | Cria as tabelas no Supabase |
