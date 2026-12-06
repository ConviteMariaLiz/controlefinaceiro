<p align="center"><a href="#bugs-e-prs"><img src="https://img.shields.io/badge/%F0%9F%90%9E%20Bugs%20e%20PRs-leia%20antes%20de%20abrir-ef4444?style=for-the-badge" alt="Bugs e PRs: leia antes de abrir"></a></p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/logo-escuro.png">
    <img src="docs/logo.png" alt="pega-oferta" width="380">
  </picture>
</p>

<p align="center">Grupo de ofertas no piloto automático: garimpa, troca o link pela sua tag e dispara no WhatsApp.</p>


## 📈 Outras Redes, Rastreamento e WhatsApp que não cai (v1.4.0)

- 🌐 **Outras Redes** (menu novo): posta no Instagram (story com arte), X, Threads, Bluesky, Facebook e LinkedIn pela API oficial do Buffer. Dá para somar várias contas grátis do Buffer, escolher o modelo da arte e ver o texto de cada rede antes.
- 🎯 **Regras das redes** (em Esteira & Fila): cada oferta ganha uma nota de 0 a 100 e você escolhe o que vai para as redes (só as boas, só as bombas, nichos, lojas, preço, limite por dia e horário). Nicho novo: **Brinquedos**.
- 📊 **Rastreamento** (menu novo): de onde vem a sua comissão, canal por canal. Cada grupo e cada rede sai com a própria identificação na loja (tag da Amazon, etiqueta do ML, sub-ID da Shopee e da Awin), e as vendas da Shopee e da Awin voltam sozinhas pela API.
- 🔗 **Link próprio (opcional)**: link curto no seu domínio que conta cada clique ao vivo, mais uma página de **link na bio** com as ofertas dos stories. Funciona com Cloudflare Tunnel (grátis) ou VPS. A Amazon nunca passa por ele.
- 📱 **WhatsApp não cai mais depois de horas**: reconecta sozinho, percebe quando o computador dormiu, não apaga a sessão por erro passageiro e o `npm run tudo` sobe o serviço de novo se ele morrer. O motivo da última queda aparece em Conexões.
- 🛡️ **Segurança**: fontes e conexões (Evolution, Z-API, webhook) não acessam mais endereço interno da máquina ou da rede; cookie de login com `Secure` em HTTPS; relato de cupom da vitrine não aceita mais IP inventado; banco só legível pelo dono.
  - Usa Evolution ou Z-API na sua própria rede? Coloque `PEGA_PERMITIR_ENDPOINT_LOCAL=1` no `.env`.
  - Roda com systemd ou pm2? Agora o painel respeita `PEGA_DADOS_DIR`.

Os pontos de segurança desta versão foram relatados pelo [@garciarsdiego](https://github.com/garciarsdiego). Valeu, Diego! 🛡️

Para atualizar: `git pull`, `npm install` e reinicie o `npm run tudo`.


## ✈️ Canais do Telegram como fonte, sem login (v1.3.0)

- ✅ **Cole o link de um canal público do Telegram em Fontes** (`https://t.me/nome-do-canal` ou `@nome-do-canal`). Os posts novos entram na fila como qualquer outra fonte: com a **sua** tag, só loja oficial, sem duplicar e passando pelos seus filtros.
- 🛡️ **Sem login, sem API ID e sem número de telefone.** O pega lê a prévia pública do canal (`t.me/s/...`), a mesma que abre no navegador. Não tem conta para ser banida.
- ⏱️ Cada canal é lido no máximo uma vez por minuto. Na primeira leitura só entra o que saiu nos últimos 30 minutos, para não encher a fila de post velho.
- ℹ️ Só funciona com **canal público**. Grupo e canal privado não têm prévia pública. Reaproveitar ofertas de canal de outra pessoa é responsabilidade sua ([Termos de uso](TERMOS.md)).

A ideia veio dos testes do Vittor ([Ofertaço](https://x.com/ofertacodagaler)) com o Telegram. Valeu, Ofertaço! 🔥


## 💰 Frete não vira mais o preço da oferta (v1.2.5)

- ✅ **"Fone R$ 99,90 + frete a partir de R$ 12,00" saía com R$ 12,00 de preço.** Com palavras entre "frete" e o valor ("a partir de", "para SP", "por"), o frete era o menor valor da mensagem e virava o preço. Agora o frete fica de fora e sai R$ 99,90.
- ✅ **"Fone com frete" numa linha e "R$ 99,90" na de baixo** saía sem preço. Agora o valor da linha de baixo é o preço.
- ✅ Continua certo: "frete grátis por R$ 99,90" é o preço, e "frete R$ 15" ou "frete: R$ 15" fica de fora.
- 🧪 A leitura de preço ganhou testes com todos os casos já relatados: `npm test`.

**Como atualizar (o banco não é mexido):** [Como atualizar sem perder nada](#como-atualizar-sem-perder-nada).

Valeu mais uma vez ao [@robsonrogerio](https://x.com/robsonrogerio) pelo relato.


## 💰 Preço certo com "frete grátis" na mensagem (v1.2.4)

- ✅ **"Frete grátis por R$ 99,90" e "Frete grátis! Apenas R$ 49,90" agora saem com o preço.** Antes, o primeiro valor depois da palavra "frete" era descartado como se fosse o frete, e a oferta ficava sem preço.
- ✅ **"De R$ 199,90 com frete grátis por R$ 99,90"** saía com R$ 199,90 como preço atual. Agora sai R$ 99,90, de R$ 199,90 (-50%).
- ℹ️ O valor do frete continua fora do preço quando vem colado nele: "frete R$ 15", "frete: R$ 15", "frete de R$ 15".

Vale para as mensagens lidas e para a coleta das fontes. **Como atualizar (o banco não é mexido):** [Como atualizar sem perder nada](#como-atualizar-sem-perder-nada).

Valeu mais uma vez ao [@robsonrogerio](https://x.com/robsonrogerio) pelo relato.

## 🧪 Modo teste em todo envio e mensagens certas no grupo (v1.2.3)

Com o modo teste ligado, alguns envios ainda saíam de verdade. Corrigido: **agora nada sai pro WhatsApp com o modo teste ligado**, e o envio fica registrado como simulado. Valia para:

- ✅ Botão **Disparar** / arrastar para "Disparadas" na Esteira com grupos marcados em "Postar na mão em".
- ✅ Disparo de **cupom**.
- ✅ `POST /api/v1/disparar` com `destinos` (texto livre ou `oferta_id`).
- ✅ Aviso dos **Pedidos VIP** e a ação `enviar` de `/api/whatsapp/baileys`.

Outras correções:

- ✅ **O botão de avisar nos Pedidos VIP funciona.** Antes ele respondia com erro 400 e não mandava nada. Agora monta o aviso com a oferta e o link com a sua tag.
- 🔒 **`/api/v1/disparar` com `oferta_id` + `destinos` passa pelas mesmas conferências do painel:** só link de loja oficial com a sua tag, e respeita as travas anti-ban. Para passar por cima das travas (como o clique manual), mande `"ignorar_travas": true`.
- 📝 **Awin:** a troca de link da Awin funciona, mas o envio para os grupos aceita só Amazon, Mercado Livre, Shopee e AliExpress. O README dizia outra coisa e foi corrigido.

Mensagem que chega no grupo:

- ✅ **Preço certo.** "R$ 199,90 ou 10x de R$ 19,99" virava preço R$ 19,99 com 90% de desconto. Parcela, frete, valor mínimo e cashback não contam mais como preço, e "De R$ X por R$ Y" é lido como está escrito.
- ✅ **Sem cupom inventado.** "Use o cupom abaixo" virava o cupom `ABAIXO` (e "cupom exclusivo", `EXCLUSIVO`). Agora só conta código de verdade (em maiúsculas ou com número). Vale também para os cupons capturados dos grupos espelhados.
- ✅ **Oferta velha não sai mais.** As ofertas só expiravam quando você abria a tela Ofertas, e a que já tinha ido para um grupo podia sair em outro dias depois, com o preço velho. Agora a fila do grupo respeita o "expirar ofertas (horas)".
- ✅ **Telegram:** link com `_` (Mercado Livre, AliExpress) dava erro de formatação e a oferta não saía. Agora ela sai. Mensagem longa demais para legenda de foto vai como texto.

Travas e envio:

- ✅ **O modo teste agora simula exatamente o que aconteceria de verdade.** Ele confere o link e a sua tag e respeita as travas também no envio pelas Conexões. Antes, a simulação mostrava como "enviada" uma oferta que de verdade seria barrada.
- ✅ **Disparo para vários grupos com as travas ligadas** respeita o intervalo entre um grupo e outro.
- ✅ **Piloto com Conexões:** uma oferta sem a sua tag travava o envio de todas as outras para sempre. Agora ela é pulada.
- ✅ **Vários números de WhatsApp:** se o número do grupo cair, a oferta não sai mais por outro número.
- ✅ **Configuração inválida** (ex.: limite diário vazio ou com letras) não desliga mais o limite.

Segurança:

- 🔒 **Trocar a senha desconecta as outras sessões**, e a sessão vence em 30 dias também no servidor. **Depois de atualizar, o painel pede login de novo uma vez.**
- 🔒 **Senha errada 8 vezes seguidas trava o login daquele e-mail por 15 minutos.**
- 🔒 **Na vitrine pública, cada visitante conta uma vez por dia** no "cupom não funciona" (antes 3 cliques da mesma pessoa expiravam o cupom).
- 🔒 **"Esgotou" num grupo espelhado só expira cupom quando a mensagem fala de cupom e da loja.** Antes podia expirar um cupom qualquer.
- ✅ **Aviso dos Pedidos VIP** para número cadastrado sem o 55 vai para o número certo.

ℹ️ Os envios manuais (Esteira, cupom) continuam passando por cima das travas: é você decidindo na hora. O modo teste vale para todos.

**Como atualizar (o banco não é mexido):** [Como atualizar sem perder nada](#como-atualizar-sem-perder-nada).

Valeu de novo ao [@robsonrogerio](https://x.com/robsonrogerio) pelo relato.

## 🛡️ Atualização de segurança: trava anti-ban e links (v1.2.2)

- ✅ **O "Intervalo (seg)" agora vale de verdade.** Antes o valor era salvo mas ignorado. Agora o sistema espera o intervalo entre um envio e outro, em todos os grupos.
- ✅ **Janela de horário no fuso de Brasília.** Em servidor/Docker em UTC, "09:00–23:00" virava 06:00–20:00. O limite diário também zera à meia-noite de Brasília. Outro fuso: `PEGA_FUSO` no `.env`.
- ✅ **Modo simulação segue as mesmas travas** e um disparo para vários grupos não passa do limite diário. Janela que vira a meia-noite (ex.: 18:00–02:00) funciona.
- 🔒 **Tag do Mercado Livre colada errado não passa mais.** Quem colou o link da vitrine (`.../social/seuperfil`) no campo da tag estava postando com `matt_word=https` (sem comissão). Agora o painel avisa na hora de salvar, e essas ofertas ficam fora da fila até a tag ser corrigida. **Confira a sua em Contas de Afiliado:** precisa ser `usuario:ID` ou a URL longa do Gerador de Links (com `matt_word=` e `matt_tool=`).
- 🔒 **Só domínio real de loja conta como oficial** (lista fixa). `amazon.zz`, `shopee.xyz` e parecidos são barrados.
- 🔒 **O servidor não acessa mais endereço local ou de rede interna** (127.0.0.1, 192.168.x.x, 169.254.169.254...) vindo de link de mensagem ou foto de oferta, nem depois de redirecionamento.

ℹ️ O botão de envio manual na Esteira continua passando por cima das travas: é você decidindo na hora.

**Como atualizar (o banco não é mexido):** o mesmo de sempre, veja [Como atualizar sem perder nada](#como-atualizar-sem-perder-nada).

Valeu de novo ao [@robsonrogerio](https://x.com/robsonrogerio) e ao [@ottomktdigital](https://x.com/ottomktdigital) pelos relatos.

## 🚨 Atualização importante: grupos espelhados (v1.2.1)

Quem espelha grupo de WhatsApp (Modo Rataria) estava vendo quase todas as ofertas caírem em **"Não combinaram"**, e o grupo parava de enviar. Corrigido:

- ✅ **Qualquer link vindo do grupo agora chega na loja com a SUA tag.** Vale para `link.amazon`, `amzn.to`, `meli.la`, `bit.ly` e também para os encurtadores próprios dos grupos.
- ✅ **Link do Mercado Livre de outro afiliado** (aquele que abre a vitrine dele) agora vira o produto com a sua tag.
- ✅ **Mensagem com vários links:** o sistema ignora convite de grupo e Instagram e fica com o link da loja. Link sem `https://` também funciona.
- ✅ **A fila não trava mais.** Se uma oferta vier sem a sua tag, ela sai da fila com o motivo "Link sem a sua tag de afiliado" e as outras continuam sendo enviadas.
- ✅ **As ofertas dos últimos 3 dias que caíram em "Não combinaram" voltam sozinhas pra fila** alguns minutos depois de atualizar.

⚠️ Confira se as suas tags estão salvas em **Contas de Afiliado**. No Mercado Livre precisa ter o usuário **e** o ID.

**Como atualizar (o banco não é mexido):** pare o sistema, faça uma cópia da pasta `dados` e rode `git pull`, `npm install` e `npm run tudo`. Passo a passo completo: [Como atualizar sem perder nada](#como-atualizar-sem-perder-nada).

Na **VPS com pm2**:

```bash
cd pega-oferta
cp -r dados "dados-backup-$(date +%Y%m%d-%H%M)"
git pull && npm install
pm2 restart pega-oferta
```

## 📜 Termos de uso e fontes de terceiros (v1.2)

- O pega-oferta agora tem **[Termos de uso](TERMOS.md)**. Em resumo: o software roda na sua máquina e **cada um é responsável pelo próprio grupo**.
- **Atualizou?** Ao abrir o painel, ele pede para você ler e aceitar os termos uma vez. Suas fontes, grupos e configurações continuam como estavam.
- **Instalação nova:** as fontes de sites de terceiros (agregadores) vêm **desligadas**. Você liga em **Fontes** (ou no passo de fontes da instalação) confirmando que respeita os termos desses sites.
- Para atualizar, é o passo a passo de sempre: [Como atualizar sem perder nada](#como-atualizar-sem-perder-nada).

## 🔒 Atualização de segurança (atualize já)

Versões anteriores deixavam quase toda a API do painel responder **sem login**. Quem alcançasse o servidor (mesma rede Wi-Fi ou uma VPS aberta na internet) podia trocar suas tags de afiliado, ler seus tokens (Telegram, Awin) e tomar a sua conta. Esta versão corrige isso:

- **Toda a `/api` exige login.** A `/api/v1` aceita token de API (`Authorization: Bearer po_live_...`) e não fica mais aberta quando não há token cadastrado.
- **Resetar a conta** pede login **e** a senha atual. Esqueceu a senha? No computador do painel: `npm run resetar-conta`.
- **Pedidos de outros sites são bloqueados** (Origin, Host e `Content-Type: application/json` conferidos).
- **O painel escuta só em `127.0.0.1`.** Na VPS, use `npm run producao` e um proxy com HTTPS (veja [Subir em produção](#subir-em-produção)).
- **Painel, coletor e WhatsApp se autenticam** com um segredo gerado na sua máquina (`dados/segredo-interno`). O serviço do WhatsApp agora sempre exige esse token.
- **Tokens salvos não voltam inteiros** para o navegador (aparecem como `••••1234`).
- **Comissão:** link curto da Shopee vindo de agregador (`s.shopee.com.br`, `shope.ee`) agora é aberto até o produto. E o envio é **bloqueado** se o link não tiver a **sua** tag.

**Como atualizar (o banco não é mexido):**

No seu computador (Mac / Linux / Windows), é o passo a passo de sempre: [Como atualizar sem perder nada](#como-atualizar-sem-perder-nada). Pare o sistema, faça a cópia da pasta `dados`, `git pull`, `npm install` e `npm run tudo`.

Na **VPS com pm2**, o comando de subir mudou (agora é o build de produção, só em `127.0.0.1`):

```bash
cd pega-oferta
cp -r dados "dados-backup-$(date +%Y%m%d-%H%M)"
git pull && npm install
cd servicos/whatsapp && npm install && cd ../..
pm2 delete pega-oferta
pm2 start "npm run producao" --name pega-oferta && pm2 save
```

Depois coloque um proxy com HTTPS na frente (veja [VPS](#vps-ubuntudebian)) e **feche a porta 3000 no firewall** (ex.: `sudo ufw deny 3000`).

No **Docker**: `git pull && docker compose up -d --build`. A porta passa a ser publicada só em `127.0.0.1`.

**Depois de atualizar:**

1. Se o seu painel ficou exposto na internet ou em rede compartilhada, **troque** o token do bot do Telegram (no @BotFather), o token da Awin, a Secret da API da Shopee e a sua senha, e **revogue** os tokens de API em **Conexões**. Confira também se as suas tags em **Contas de Afiliado** continuam certas.
2. **Extensão do Chrome:** recarregue-a em `chrome://extensions` e cole um token de API (**Conexões → Gerar token**) no campo novo.
3. **Agentes / n8n / scripts** que chamavam a `/api/v1` sem token: passem a enviar o token.
4. **Acessa o painel por domínio ou IP?** Coloque o endereço em `NEXT_PUBLIC_APP_URL` (ou vários, separados por vírgula, em `PEGA_HOSTS_PERMITIDOS`) no `.env`.

Valeu ao [@robsonrogerio](https://x.com/robsonrogerio) pelo relato de segurança, feito em privado e com tudo testado em ambiente isolado.

## 🚀 Nova versão: cada grupo com a sua esteira

- **Meus Grupos** virou um CRM no estilo WhatsApp: clica no grupo e vê as ofertas como mensagens (as que foram e as próximas a sair). Envio automático **Ligado/Desligado** e um **Configurar** em perguntas simples: tipo de oferta (14 nichos), desconto mínimo, faixa de preço, lojas, ritmo ("N ofertas a cada M minutos") e por qual WhatsApp enviar.
- **Esteira & Fila** redesenhada: **Chegaram → Na fila → Enviadas**, e ao lado o que **não combinou** com o grupo, com o motivo.
- **Só link oficial de loja** (Amazon, Mercado Livre, Shopee, AliExpress) com a **sua** tag. Página de agregador, link encurtado de terceiros e vitrine de afiliado de outra pessoa são barrados.
- **Fontes por nicho** (14 nichos), opcionais: leem ofertas públicas de sites de terceiros e só funcionam se você ligar, assumindo a responsabilidade (veja os [Termos de uso](TERMOS.md)). Os feeds de notícia, que não trazem link de loja, são desligados.
- **Vários WhatsApps:** cada grupo envia pelo número em que está.

### Como atualizar sem perder nada

O seu banco fica na pasta `dados/`, que o Git **não mexe**. Na primeira vez que a versão nova sobe, ela só **acrescenta** tabelas e fontes novas: nada é apagado nem renomeado. Mesmo assim, faça a cópia de segurança.

**Mac / Linux**

```bash
cd pega-oferta
# 1) pare o sistema (Ctrl+C no terminal onde ele roda)
# 2) cópia de segurança do banco
cp -r dados "dados-backup-$(date +%Y%m%d-%H%M)"
# 3) baixe a atualização
git stash            # guarda alguma mudança sua, se tiver
git pull
npm install
cd servicos/whatsapp && npm install && cd ../..
# 4) suba de novo
npm run tudo
```

**Windows (PowerShell)**

```powershell
cd pega-oferta
Copy-Item -Recurse dados "dados-backup-$(Get-Date -Format yyyyMMdd-HHmm)"
git stash
git pull
npm install
cd servicos/whatsapp; npm install; cd ../..
npm run tudo
```

Deu problema? Pare o sistema e volte a cópia: `rm -rf dados && mv dados-backup-AAAAMMDD-HHMM dados` (no Windows, apague a pasta `dados` e renomeie a cópia para `dados`).

## ⚠️ Atualização anterior (troca de links)

Se você instalou antes desta versão, **atualize** (`git pull`) e confira suas tags em **Contas de Afiliado**:

- **Mercado Livre:** o link agora leva `matt_word` **e** `matt_tool`. Antes ia só o `matt_tool`, que não identifica a conta. Cole de novo o link gerado no Gerador de Links do ML.
- **Shopee:** dá para ligar a **API oficial** (AppID + Secret) e o sistema passa a gerar o link curto `s.shopee.com.br`, que é o jeito garantido de creditar.
- **AliExpress:** a chave agora vai pelo deep link oficial `s.click.aliexpress.com`.
- **Awin:** o link mantém o ID da loja e troca só o seu Publisher ID (antes saía com `awinmid=0`).
- **Lojas trocadas:** sites com domínio terminando em "a.com" (ex.: `loja.com.br`) eram confundidos com a Amazon. Corrigido.

Valeu ao [@eduardomrigo](https://x.com/eduardomrigo) pelo toque.

## Pedágio

O Pega Oferta é grátis para sempre. O pedágio é outro, e não custa nada:

1. Seguir o **[@mongarde_](https://x.com/mongarde_)** no X.
2. Cadastrar o seu projeto no ranking do **[mamaevireidev.com.br](https://mamaevireidev.com.br)**.
3. Dar uma força ao **[Clara Finance](https://github.com/cesaroeduardo/clara-finance?utm_source=mamaevireidev&utm_medium=ranking&utm_campaign=clara-finance&mvd_cid=zVTQdltE9CLQS7Yf)**, projeto de um amigo (uma estrela já ajuda).
4. Seguir o **[@joaoedicao](https://x.com/joaoedicao)** no X.

Dentro do sistema, a seção **Pedágio** tem os mesmos links.

Motor de grupo de ofertas completo, aberto e grátis. Você baixa, roda no seu computador ou numa VPS e liga as suas próprias contas de afiliado:

- **Fontes** — fontes por nicho de sites de terceiros (opcionais, vêm desligadas), qualquer feed RSS e a API oficial de afiliados da Shopee.
- **Meus Grupos** — CRM no estilo WhatsApp: cada grupo com nicho, desconto, preço, lojas e ritmo próprios, e envio automático liga/desliga.
- **Esteira** — Chegaram → Na fila → Enviadas, por grupo, com o motivo de cada oferta que não combinou.
- **Espelho** — lê ofertas de grupos do WhatsApp em que você está e leva o produto para a sua esteira com a sua tag. Use só com grupos que permitem isso.
- **Ofertas** — cada oferta chega com foto, preço, desconto e cupom. Repetida não entra (3 camadas: código do produto, URL e título).
- **Troca de link** — Amazon, Mercado Livre, Shopee, AliExpress e Awin. Cola qualquer link e ele sai com a sua comissão. Nos grupos só vão ofertas de Amazon, Mercado Livre, Shopee e AliExpress (link de loja oficial com a sua tag).
- **Disparo** — WhatsApp por QR code (Baileys, vários números), Telegram e vitrine pública. Editor da mensagem com 13 variáveis e prévia no estilo balão do WhatsApp.
- **Radar de Cupons** — guarda os cupons que aparecem nas ofertas e avisa quando expiram.
- **Monitor de Preço** — cola um link e o preço que quer pagar. Bateu, a oferta entra pronta.
- **Pedidos VIP** — quem pede um produto no seu privado ("quero air fryer até 300") é avisado quando a oferta aparece.
- **API** — tudo que importa um agente (Claude Code, n8n, Make, OpenBot) faz por `/api/v1`.

Nada de tag minha aqui dentro: cada pessoa cola as dela no painel, e tudo fica no seu banco local.

<p align="center">
  <img src="docs/prints/acesso.png" alt="Tela de acesso do Pega Oferta" width="820">
</p>

---

## Começar em 3 comandos

Precisa do [Node.js 22.5+](https://nodejs.org) (Mac, Windows ou Linux). O banco é SQLite nativo do Node, não precisa instalar nada além disso.

```bash
git clone https://github.com/matheusmongarde/pega-oferta.git
cd pega-oferta
./instalar.sh        # no Windows: instalar.bat (ou dois cliques nele)
```

O instalador baixa as dependências do painel e do WhatsApp, sobe tudo e abre **http://localhost:3000/instalar**. Lá você cria a sua conta e segue, um passo por vez: **WhatsApp** (QR code), **Afiliados** (suas tags), **Fontes BR** (1 clique) e **Pronto**. Todo passo tem **pular por agora**: dá para ligar depois.

> Prefere na mão? `npm install`, depois `cd servicos/whatsapp && npm install && cd ../..` e `npm run tudo`.

Da próxima vez, é só `npm run tudo` dentro da pasta.

## Como a oferta anda

```
fonte / grupo espelhado  →  limpa o texto  →  troca o link pela sua tag  →  barra repetida
        →  Ofertas (nova → aprovada → enviada)  →  WhatsApp · Telegram · Vitrine
```

- O coletor roda sozinho a cada 20 segundos. Para puxar na hora: **Ofertas → Sincronizar agora**.
- O **Piloto Automático** (em Esteira & Fila) dispara as aprovadas no intervalo que você escolher, respeitando limite por dia e horário.
- Comece em **modo teste**: nada sai de verdade, o envio fica registrado como simulado. Desligue em **Esteira & Fila** quando estiver pronto.

## Tags de afiliado

| Loja | O que colar | Como o link sai |
| --- | --- | --- |
| Amazon | sua tag (`seunome-20`) | `amazon.com.br/dp/ID?tag=seunome-20` |
| Mercado Livre | `matt_word:matt_tool` (ou o link longo do Gerador de Links) | `?matt_word=seuusuario&matt_tool=12345678` |
| Shopee | AppID + Secret da Open API (recomendado) ou o Affiliate ID | link curto oficial `s.shopee.com.br/...` (sem API: `utm_source=an_<ID>`) |
| AliExpress | sua `aff_short_key` do Portals | deep link oficial `s.click.aliexpress.com/deep_link.htm` |
| Awin | seu Publisher ID | troca o `awinaffid` mantendo a loja (`awinmid`). Serve na troca de link; ofertas Awin não vão para os grupos |

Cole em **Contas de Afiliado**. Não sabe qual é a sua? Gere um link no portal da loja e cole no **extrator**: ele acha a tag sozinho.

> **Mercado Livre precisa dos dois:** `matt_word` (seu usuário) **e** `matt_tool` (o ID). Só o `matt_tool` não identifica a sua conta e a venda não cai pra você.

## Agentes e API

1. **Conexões → API do Sistema & Tokens → Novo token** (um por agente).
2. Use sempre o header `Authorization: Bearer po_live_...`.

| Método | Rota | Faz |
| --- | --- | --- |
| `GET` | `/api/v1/status` | saúde da operação, WhatsApp conectados e contadores |
| `GET` | `/api/v1/grupos` | grupos do WhatsApp conectados |
| `GET` / `POST` | `/api/v1/ofertas` | lista ou manda ofertas novas para o catálogo |
| `POST` | `/api/v1/disparar` | dispara uma oferta nos grupos escolhidos |
| `GET` / `POST` | `/api/v1/cupons` | lista ou cadastra cupons no Radar |

## Subir em produção

### VPS (Ubuntu/Debian)

O painel escuta só em `127.0.0.1:3000`: ninguém de fora acessa direto. Para abrir no navegador, use um proxy com HTTPS na frente.

```bash
./instalar.sh                    # instala tudo
cp .env.example .env             # e coloque o seu domínio em NEXT_PUBLIC_APP_URL
npm i -g pm2 && pm2 start "npm run producao" --name pega-oferta && pm2 save
```

Proxy com HTTPS automático usando o [Caddy](https://caddyserver.com) (`/etc/caddy/Caddyfile`):

```
ofertas.seudominio.com.br {
  reverse_proxy 127.0.0.1:3000
}
```

Só quer usar sem domínio? Acesse por túnel SSH, sem abrir porta nenhuma: `ssh -L 3000:127.0.0.1:3000 usuario@ip-da-vps` e abra `http://localhost:3000`.

> **Não** abra a porta 3000 no firewall e **não** rode `npm run dev` / `npm run tudo` na VPS: são para o seu computador.

### Docker

```bash
docker compose up -d --build
```

A porta é publicada só em `127.0.0.1:3000`. Para acessar de fora, use o mesmo proxy com HTTPS.

O WhatsApp por QR precisa de uma máquina ligada o tempo todo: seu computador ou uma VPS.

## Comandos

| Comando | Faz |
| --- | --- |
| `./instalar.sh` / `instalar.bat` | instala tudo e abre a instalação no navegador |
| `npm run tudo` | painel + WhatsApp + coletor de 20s + piloto automático (no seu computador) |
| `npm run producao` | o mesmo, com build de produção (VPS) |
| `npm run dev` | só o painel, em desenvolvimento |
| `npm run build && npm start` | só o painel, em produção |
| `npm run resetar-conta` | esqueceu a senha: apaga só o login (tags, ofertas e WhatsApp ficam) |
| `npm run typecheck` | confere os tipos |
| `npm test` | roda os testes (leitura de preço). Precisa do Node 22.6+ |

## Problemas comuns

- **WhatsApp não gera QR (npm 11 bloqueando scripts):** dentro de `servicos/whatsapp`, rode `npm approve-scripts --allow-scripts-pending` e `npm install` de novo.
- **`node:sqlite` não encontrado:** o Node está velho. Precisa ser 22.5 ou mais novo (`node -v`).
- **Nenhuma oferta chegando:** veja se tem fonte ativa em **Fontes & Espelho** e clique em **Ofertas → Sincronizar agora**.
- **"O link dessa oferta não tem a SUA tag":** a tag daquela loja está vazia ou incompleta em **Contas de Afiliado** (no Mercado Livre precisa do `matt_word` e do `matt_tool`).
- **"Endereço não permitido":** você abriu o painel por um domínio ou IP que não está em `NEXT_PUBLIC_APP_URL` / `PEGA_HOSTS_PERMITIDOS` no `.env`.
- **Esqueci a senha:** `npm run resetar-conta` na pasta do pega-oferta e crie a conta de novo em `/instalar`.
- **Começar do zero:** pare o sistema e apague a pasta `dados/`. Para desconectar o WhatsApp, apague `servicos/whatsapp/.sessao*`.
- **Logo:** os arquivos ficam em `marca/` (símbolo em SVG) e `docs/` (PNG claro e escuro).

## Privacidade

- Tudo fica na pasta `dados/` (SQLite) e as sessões do WhatsApp em `servicos/whatsapp/.sessao*`. As duas estão no `.gitignore`.
- Senha com `scrypt` e sessão em cookie `HttpOnly` assinado. Toda a API exige login ou token.
- Painel, coletor e WhatsApp conversam com um segredo local (`dados/segredo-interno`), que nunca sai da sua máquina.
- Nenhum dado, token ou link de afiliado vai para servidor de terceiro.

## Estrutura

```
src/app/(painel)    telas do painel
src/app/instalar    instalação guiada (conta, WhatsApp, afiliados, fontes)
src/app/api/v1      API dos agentes
src/lib             regras: coletor, parser, troca de link, disparo, banco
servicos/whatsapp   WhatsApp por QR code (Baileys), disparo e espelho
extensao-chrome/    extensão para capturar oferta direto da loja
scripts/tudo.mjs    sobe tudo junto + coletor de 20s + piloto
```

## 💛 Amigos do projeto

**Vittor ([Ofertaço](https://x.com/ofertacodagaler))**, amigo e apaixonado pelo pega-oferta desde o começo. Testou espelhamento, publicação em outras redes e o Telegram na prática, e muita ideia das próximas versões saiu dos testes dele. Tmj, Ofertaço!

## Termos de uso

Ao usar o pega-oferta você aceita os **[Termos de uso](TERMOS.md)**. O resumo: o software roda na **sua** máquina e o autor não tem acesso a ela. **Cada um é responsável pelo próprio grupo**: o que divulga, as regras dos programas de afiliados e das plataformas (inclusive o risco de banimento no WhatsApp), a LGPD e os termos dos sites de terceiros que ligar como fonte. O painel pede o aceite na criação da conta e de novo a cada versão nova dos termos.

O pega-oferta não tem parceria com nenhuma loja, agregador ou plataforma citada. Se você é dono de um site usado como fonte e não quer que ele apareça, abra uma issue ou fale com o [@mongarde_](https://x.com/mongarde_) que a fonte sai do projeto.

MIT. Use, mude, venda o seu grupo com ele. Só não esquece de seguir o [@mongarde_](https://x.com/mongarde_).

## Bugs e PRs

**Este projeto é de vocês.** O código está inteiro aqui, de graça. Baixe, modifique, adapte para o seu cliente, venda, monte sua empresa em cima dele e vá ganhar dinheiro. Sério, fique à vontade: foi para isso que ele foi aberto.

**Não aceitamos Pull Requests.** 🙏 Não é falta de humildade: PR foge do escopo do projeto e atrapalha o desenvolvimento local. Quer algo diferente? Faça um fork e deixe do seu jeito. Os Pull Requests estão desligados neste repositório.

**Achou um bug ou um problema?** Abra uma [issue](../../issues) contando o que aconteceu e como reproduzir. A gente vai ter o maior prazer do mundo em corrigir. 💚

**Não colocamos empresas comerciais nos nossos projetos.** Todas as funções são grátis, 0800, para todo mundo. Integração, patrocínio ou serviço pago de terceiro não entra, nem por PR nem por issue.

**Bots abrindo PR e issue automática:** economizem seus tokens. Vão ser fechados sem leitura. 😄
