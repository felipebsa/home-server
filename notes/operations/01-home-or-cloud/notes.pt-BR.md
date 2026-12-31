# Casa ou nuvem

[English](notes.en.md)

Data: 27/12/2026.

O servidor de casa não substituiu a nuvem. Ele assumiu a parte que não precisava dela.

## A pergunta que eu faço

**O que acontece se isso ficar fora do ar uma tarde inteira?**

- "Alguém perde dinheiro ou cliente": nuvem.
- "Eu descubro depois e arrumo": casa.

| | Casa | Nuvem |
|---|---|---|
| Custo por mês | Luz e internet que eu já pago | Cobrado pelo uso |
| Acabou a luz ou a internet | Cai | Continua no ar |
| Backup e atualizações | Trabalho meu | Em parte do provedor |
| O que eu aprendo | Quase tudo | Menos |

Então um sistema de empresa, de que pessoas dependem, fica na nuvem, e projeto de portfólio e de estudo vem pra casa.

## Site estático é um caso à parte

Um site sem API nem banco pode ficar no ar na nuvem de graça, então não ganha nada em depender do meu PC. Foi por isso que eu [passei o meu site principal pro Cloudflare](../../cloudflare/04-static-site-on-workers/notes.pt-BR.md). O servidor de casa é pro que precisa de um processo ou de um banco rodando.

## O que custa dinheiro na nuvem

No Railway, a memória é cobrada pelo tempo em uso, mesmo sem visitante. Quando olhei o meu próprio consumo, dividir um PostgreSQL só entre os projetos economizaria pouco, e uma falha derrubaria todos. Tirar projetos inteiros que não precisavam estar lá economizou muito mais.

## O que limita o meu PC

Ele tem um Intel i5-7500T, 11 GB de RAM e um SSD de 240 GB. Um projeto pequeno (site, API e banco) usa algumas centenas de MB, então a memória deve acabar antes do processador. O que falha primeiro é outra coisa: a energia, a internet e o disco único.

Em 30/12/2026 eu fiz um cabo de rede e liguei o PC no roteador com ele. A conexão tá em 1 Gb/s, e o Wi-Fi fica ligado de reserva.

O que falta, por ordem de prioridade: backup fora do PC e nobreak.
