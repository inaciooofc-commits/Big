# Big Interface — CL Inc. Enterteiments

Interface premium para o projeto **Big**, criado por **Colômbia** e produzido por **Cl Inc. Enterteiments**.

## Estrutura

```text
big-interface/
├── member-app/
│   ├── index.html
│   ├── styles.css
│   ├── app.js
│   └── manifest.json
├── admin-app/
│   ├── index.html
│   ├── admin.css
│   ├── admin.js
│   └── manifest.json
├── shared/
│   └── default-config.json
├── start-preview.sh
└── README.md
```

## Como abrir rápido

No Linux/antiX:

```bash
cd big-interface
chmod +x start-preview.sh
./start-preview.sh
```

Depois abra:

- App principal: `http://localhost:8088/member-app/`
- App admin: `http://localhost:8088/admin-app/`

Sem servidor, também funciona abrindo os arquivos `index.html` diretamente no navegador, mas as alterações compartilhadas entre admin e app principal funcionam melhor via servidor local.

## Regras implementadas na interface

- Email local sempre no formato `nome@big.x`
- Admin criado como `admin@nome`, mas email exibido como `nome@big.x`
- App principal separado do app administrativo
- Painel admin altera nome visual, logo textual, empresa, criador, cores, templates, módulos, avisos, usuários, APIs, loja, conteúdo e logs
- Monitoramento simulado em tempo real com atualização a cada segundo
- Visual anime cyber beach club +16, sem nudez ou conteúdo explícito

## Observação

Este pacote é uma interface/protótipo front-end pronto para integração com backend Node.js, WebSocket, banco de dados e APIs reais.


---

Veja também `README-SERVER.md` para instalar a versão robusta no antiX.
