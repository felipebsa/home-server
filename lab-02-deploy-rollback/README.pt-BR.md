# lab-02: deploy com volta

[English](README.md)

Publica três versões de um site de teste com o mesmo script `deploy` que roda no servidor. A terceira é quebrada de propósito.

## Como rodar

```bash
./run.sh
```

Ele usa uma pasta temporária e um repositório local no lugar do GitHub, e apaga tudo no fim. Precisa de Docker, Git e da porta 8191 livre.

## O que observar

- No passo 3 o script mostra `FALHOU` e `voltando para`, e o site continua respondendo `versao 2`.
- No passo 4 ele não tenta o commit quebrado de novo.

## Experimente

Tire o bloco `healthcheck` que o `run.sh` escreve e rode de novo. A versão quebrada é publicada, porque ninguém pergunta se a página abre.

## Notas

- [Deploy automático com volta](../notes/deploy/01-automatic-deploys/notes.pt-BR.md)
- [Compose, verificação de saúde e limites](../notes/docker/02-compose-health-limits/notes.pt-BR.md)
