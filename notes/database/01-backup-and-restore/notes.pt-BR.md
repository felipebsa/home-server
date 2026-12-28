# Backup e restauração

[English](notes.en.md)

Data: 27/12/2026.

Um backup que eu nunca restaurei é um chute. Por isso escrevi os dois scripts juntos, e testei o segundo.

## Backup

O [`backup`](../../../examples/server/bin/backup) roda o `pg_dump` em todo projeto que tem um serviço chamado `db`. Eu não copio a pasta do volume, porque o PostgreSQL grava nela o tempo todo e a cópia poderia sair quebrada. O `pg_dump` tira uma foto consistente com o banco rodando.

Os detalhes que importam:

- Ele grava num arquivo `.parcial` e só troca o nome no fim. Uma cópia interrompida no meio nunca parece uma cópia boa.
- Ele lê a cópia com `pg_restore --list` antes de aceitar.
- Ele só apaga as cópias com mais de 14 dias depois que a nova deu certo.
- Só o meu usuário lê os arquivos, porque ali tão os dados de quem usa os projetos.

## Restauração

O [`restaurar`](../../../examples/server/bin/restaurar) não mexe no banco atual até o último momento:

1. Restaura num banco separado. Se o arquivo estiver ruim, para aqui e nada mudou.
2. Desliga a API e faz uma cópia do banco atual.
3. Troca o nome dos dois.

Ele me pede pra digitar o nome do projeto, porque o comando troca todos os dados.

## Um erro que vale lembrar

A primeira versão descobria se o projeto tinha banco com `docker compose config --services | grep -q db`. Uma vez ela pulou um projeto sem avisar. A causa provável: o `grep -q` sai assim que acha a palavra, o comando de antes falha por escrever pra ninguém, e com `pipefail` a linha inteira conta como "não achei". Não consegui reproduzir, mas agora eu guardo a lista primeiro e procuro nela depois.

Um backup que falha em silêncio é pior que um que falha com erro.

## O que falta

As cópias tão no mesmo disco dos bancos. Elas me protegem dos meus próprios erros, não de um disco morto. A regra comum é a 3-2-1: três cópias, em dois tipos de armazenamento, uma fora de casa.

Lab relacionado: [lab-03](../../../lab-03-backup-restore/README.pt-BR.md)
