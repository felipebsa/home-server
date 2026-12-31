# Roadmap

[English](ROADMAP.md)

O que já tá feito e o que eu ainda quero estudar, por área. As perguntas são o que eu quero conseguir responder com as minhas palavras.

## Linux

- [x] Serviços e timers com systemd
- [ ] Acesso ao servidor por SSH, de outro computador
  - Como eu desligo o login por senha e uso só chaves?
- [ ] Atualizações de segurança automáticas
  - Quais atualizações pedem reinício, e quando ele deve acontecer?

## Docker

- [x] Imagens, containers e volumes
- [x] Compose, verificação de saúde e limites
- [x] Portas, redes e proxy reverso
- [ ] Limpar imagens antigas sem apagar o que tá em uso

## Deploy

- [x] Deploy automático com volta
- [ ] Rodar os testes antes de publicar
  - Um teste que falha no GitHub deve impedir o deploy no PC?
- [ ] Migrações que dá pra desfazer

## Banco

- [x] Backup diário e restauração testada
- [x] Trazer o PostgreSQL da nuvem
- [ ] Backup fora do PC
  - Se o disco morrer hoje, quanto eu perco?
- [ ] Backup do SQLite

## Cloudflare

Já funciona no servidor. O que falta é estudar direito, com o [guia de estudo](notes/cloudflare/03-study-guide/notes.pt-BR.md).

- [ ] Domínio e DNS (em uso, a estudar)
- [ ] Túnel e TLS (em uso, a estudar)
- [x] Um site estático no Workers, com o domínio principal
- [ ] Proxy, CDN e cache
- [ ] Cloudflare Access, pra pedir login antes de o projeto abrir

## Operação

- [x] Decidir o que fica em casa e o que fica na nuvem
- [ ] Aviso quando um site cair
- [x] Cabo de rede, com o Wi-Fi de reserva
- [ ] Nobreak pro PC e pro roteador
  - Quanto tempo o servidor precisa aguentar numa queda de energia?
