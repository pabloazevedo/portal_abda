# Play Console — Data safety (Portal Membro)

Preencha o formulário **Data safety** / **Segurança dos dados** com:

| Campo | Valor |
|---|---|
| Coleta dados? | Sim |
| Dados coletados | Conta: nome de usuário, e-mail (se fornecido), ID de usuário |
| Finalidade | Funcionalidade do app (login, partituras) |
| Compartilhado com terceiros? | Não |
| Vendido? | Não |
| Criptografia em trânsito | Sim (HTTPS em staging/prod) |
| Usuário pode solicitar exclusão | Via secretaria / conta no portal web |
| Ads / tracking / analytics de marketing | Não |
| Localização aproximada/precisa | Não |
| Dados financeiros | Não |

App não usa Advertising ID. Refresh token fica no Keystore/EncryptedSharedPreferences; access token só em memória.
