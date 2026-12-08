# Shape 2.0 — primeira versão conectada

Inclui cadastro, login, recuperação de senha, sessão persistente, leitura do papel user/admin e personalização inicial de tema/cor salva na conta.

## Publicar
1. Envie `index.html`, `config.js` e `manifest.webmanifest` para o repositório GitHub Pages.
2. No Supabase, vá a Authentication → URL Configuration.
3. Configure Site URL e Redirect URLs com o endereço HTTPS final do GitHub Pages (inclua o caminho do repositório).
4. Confirme Authentication → Sign In / Providers → Email habilitado.
5. Teste cadastro e login.

A chave `sb_publishable_...` é destinada ao navegador. Nunca coloque `sb_secret_...` ou `service_role` no site.

Esta é a primeira etapa: autenticação e preferências visuais. Alimentação, treinos, evolução e gestão administrativa detalhada ainda serão desenvolvidos. Antes de abrir o cadastro ao público, testar isolamento com duas contas diferentes e revisar as políticas RLS.
