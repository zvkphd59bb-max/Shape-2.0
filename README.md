# Shape 2.0.1 — módulos editáveis
Substitua no repositório GitHub os arquivos `index.html` e `README.md` pelos deste pacote. Mantenha `config.js` e `manifest.webmanifest` que já estão no repositório.

## IMPORTANTE — preparar o banco antes de usar os módulos
1. Abra o Supabase > SQL Editor > New query.
2. Abra o arquivo `shape-2.0.1-setup.sql` deste pacote, copie todo o conteúdo e cole no editor.
3. Clique Run e confirme `Success`.
4. Depois atualize os arquivos do GitHub e aguarde o Pages publicar.

## Funcionalidades
- Alimentação: criar, listar, editar e excluir registros com horário, alimentos/porções e macros.
- Treinamento: criar, listar, editar e excluir treinos/exercícios, séries, repetições, carga e notas.
- Evolução: criar, listar, editar e excluir medições, metas e observações.
- Aparência: editar tema, cor de destaque, nome e símbolo do aplicativo.
- Cada registro é protegido por RLS e pertence exclusivamente ao usuário autenticado.

O app usa `config.js` existente. Não publique chaves `sb_secret_` nem `service_role`.
