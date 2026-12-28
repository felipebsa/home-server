# Trazendo um banco da nuvem

[English](notes.en.md)

Data: 27/12/2026.

Dois projetos tinham dados reais no PostgreSQL do Railway. A ordem que eu segui:

1. **Igualar as versões.** A nuvem usava o PostgreSQL 18 e o meu era 17. Um `pg_dump` mais velho se recusa a copiar de um servidor mais novo, então passei o meu pra 18 antes.
2. **Copiar, só lendo.** Os bancos não tinham endereço público, então a cópia foi por SSH, com o `pg_dump` rodando dentro do container da nuvem. A sessão foi aberta só pra leitura.
3. **Ensaiar.** Restaurei num banco temporário e contei as linhas de cada tabela dos dois lados.
4. **Copiar de novo e restaurar pra valer**, perto da hora de trocar o endereço.
5. **Testar o endereço novo**, e conferir que o navegador não chamava mais a API antiga.
6. **Desligar o antigo sem apagar.** Também olhei os registros antigos pra ver se alguém tinha gravado algo entre a cópia e o desligamento.
7. **Apagar só dias depois.**

## Por que não apagar na hora

Desligar se desfaz com um clique. Apagar não. Durante esses dias, o volume antigo é mais um backup.

## O perigo depois

Assim que as pessoas usam o endereço novo, a cópia antiga fica desatualizada. Rodar a mesma cópia de novo trocaria dados novos por dados velhos.

Script: [`copiar-railway`](../../../examples/server/bin/copiar-railway)
