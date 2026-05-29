# Changelog

## 2.1.0 — Git-ready Android + presença + privado

- ZIP limpo para subir ao Git pelo Android.
- Removido `node_modules` do pacote final.
- Adicionado `.gitignore`.
- Adicionado monitoramento de presença dos usuários:
  - hora local
  - data local
  - timezone
  - bateria
  - carregando/não carregando
- Adicionado endpoint `/api/presence`.
- Adicionado endpoint `/api/users/online`.
- Adicionado envio privado estilo WhatsApp:
  - `/api/messages/private`
  - entrega via WebSocket
  - histórico apenas entre remetente e destinatário
  - painel admin vê metadados, não conteúdo
- App principal recebeu painel de mensagens privadas.
- Lista de membros agora mostra hora, data e bateria.
- Painel admin mostra presença dos usuários.
