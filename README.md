# Finanças do Paulo

App de controle financeiro pessoal: lançamentos, importação de extrato (OFX/CSV) com conciliação, contas e cartões, contas fixas, orçamento, metas, fechamento do mês, patrimônio, visão do ano, fluxo de caixa de 90 dias, análises e dicas automáticas. Funciona no navegador e pode ser instalado no celular como aplicativo.

- **Site:** https://pauloceq.github.io/financas/
- **Dados:** ficam no Supabase, nas tabelas `fin_meta` e `fin_tx`, e cada conta só enxerga os próprios dados (RLS). Nenhum dado financeiro fica neste repositório.
- **Login:** o mesmo e-mail e senha do painel da loja, se usar o mesmo projeto do Supabase.

## Configuração (uma vez só)

1. **GitHub Pages:** em *Settings → Pages*, escolha *Deploy from a branch*, depois `main` e `/ (root)`, e clique em *Save*.
2. **Tabelas:** no Supabase, abra *SQL Editor → New query*, cole o conteúdo de [`schema.sql`](schema.sql) e clique em *Run*. O app também mostra esse texto se as tabelas ainda não existirem. O script não mexe nas tabelas da loja.
3. **Primeiro acesso:** o app já vem ligado ao projeto do Supabase da loja (chave *publishable*, que é pública por natureza). Basta entrar com e-mail e senha e escolher o arquivo de backup para importar os dados.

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
