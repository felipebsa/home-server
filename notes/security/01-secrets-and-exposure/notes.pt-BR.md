# Segredos e o que expor

[English](notes.en.md)

Data: 27/12/2026.

## Onde os segredos ficam

Senhas e chaves ficam num arquivo `.env` ao lado do `compose.yaml`, fora do Git e com permissão `600`, pra só o meu usuário ler. O repositório só tem o `.env.example`, com os nomes e sem os valores.

- Uma senha pra cada projeto, gerada com `openssl rand -hex 32`. Se uma vazar, as outras tão seguras.
- A `SECRET_KEY` assina os logins. Quem tem ela consegue se passar por qualquer usuário.
- O token do túnel permite conectar outra máquina no lugar da minha.

## Como eles vazam sem ninguém perceber

- **Histórico do terminal**: um comando com senha dentro fica salvo num arquivo. Por isso o [`tunel-token`](../../../examples/server/bin/tunel-token) e o [`guardar-segredo`](../../../examples/server/bin/guardar-segredo) pedem o valor sem mostrar.
- **Mensagens de erro**: um programa que não consegue conectar pode imprimir o endereço inteiro, com a senha junto. O script de cópia esconde os endereços nos erros.
- **Prints** de uma tela de configuração.

Se um segredo apareceu onde não devia, apagar a mensagem não basta. O certo é criar um novo e cancelar o antigo.

## Antes de publicar um projeto

- Toda rota que muda ou mostra dados privados pede login? Eu testo a API direto, porque esconder um botão não protege nada.
- Alguém consegue se cadastrar como administrador?
- Tem limite de tentativas de login?
- A página de documentação da API (`/docs`) tá desligada?
- Sobrou dado de teste ou senha padrão?

Se um projeto não tem login e deixa apagar coisas, ele fica só neste PC.

## Os robôs chegam rápido

Dois dias depois de publicar o primeiro subdomínio, cerca de um quarto dos pedidos em 24 horas veio de robôs procurando arquivos `.env` e falhas conhecidas. Alguns tentaram nomes que eu nunca criei, como `app.` e `dev.`.

Nenhuma das tentativas que eu encontrei recebeu conteúdo. Também pedi `/.env` e `/.git/config` em cada endereço meu, e todos responderam 404. É uma conferência rápida pra repetir depois de publicar:

```bash
curl -s -o /dev/null -w '%{http_code}\n' https://SEU-ENDERECO/.env
```

Isso também mostra que o número de pedidos no painel não é o número de visitantes.

## As camadas daqui

Nenhuma porta aberta no roteador, portas só em `127.0.0.1`, bancos sem porta, uma rede separada pro que é público, `no-new-privileges` e limite de memória nos containers. Nenhuma delas basta sozinha.

Uma coisa que eu não esqueço: estar no grupo `docker` é quase o mesmo que ser o administrador.
