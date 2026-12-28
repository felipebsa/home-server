# lab-03: backup e restauração

[English](README.md)

Cria um banco com três linhas, faz um backup, apaga a tabela e traz de volta, com os mesmos scripts que rodam no servidor.

## Como rodar

```bash
./run.sh
```

Ele usa uma pasta e um banco temporários, e apaga tudo no fim. A senha no `compose.yaml` é só deste lab.

## O que observar

- No passo 3 a tabela não existe mais.
- No passo 4 o banco atual é copiado antes da troca, mesmo estando quebrado.
- No fim tem três linhas de novo.

## Notas

- [Backup e restauração](../notes/database/01-backup-and-restore/notes.pt-BR.md)
