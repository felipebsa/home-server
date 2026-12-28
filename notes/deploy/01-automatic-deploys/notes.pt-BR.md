# Deploy automático com volta

[English](notes.en.md)

Data: 27/12/2026.

## Empurrar ou puxar

Tem dois jeitos de publicar depois de um commit:

- **Empurrar (push)**: o GitHub conecta no servidor e fala "atualiza". O servidor precisa aceitar conexão de fora.
- **Puxar (pull)**: o servidor pergunta pro GitHub "tem algo novo?". Nada precisa entrar.

Escolhi puxar. O PC fica em casa, e eu não queria abrir uma porta nem guardar uma senha do servidor no GitHub. O preço é esperar até um minuto.

## O que o script faz

O [`deploy`](../../../examples/server/bin/deploy) passa por cada projeto:

1. Faz `git fetch` e compara o commit que tá rodando com o da `main`. Se forem iguais, para ali.
2. Muda pro commit novo, monta a imagem e liga com `--wait`.
3. Se tudo ficou saudável, acabou. Se não, volta pro commit anterior e liga de novo.
4. Anota o commit que falhou, pra não tentar o mesmo a cada minuto.

Um arquivo de trava (`flock`) impede dois deploys do mesmo projeto ao mesmo tempo.

No primeiro teste real, um commit entrou no ar 55 segundos depois do push.

## O que ele não resolve

- A volta traz o código, não o banco. Se uma migração apagou uma coluna, a versão antiga liga sem ela.
- Tem uma interrupção curta enquanto o container é trocado.
- A verificação de saúde só sabe o que eu perguntei. Uma página que abre com o preço errado tá saudável.

Lab relacionado: [lab-02](../../../lab-02-deploy-rollback/README.pt-BR.md)
