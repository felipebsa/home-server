# Compose, verificação de saúde e limites

[English](notes.en.md)

Data: 27/12/2026.

## Compose

Um projeto raramente é um container só. Os meus costumam ter três: site, API e banco. O `compose.yaml` descreve todos, e o `docker compose up -d` faz a realidade ficar igual ao arquivo.

## Rodando não é o mesmo que funcionando

Um container pode estar rodando enquanto a API dentro dele não responde nada. A verificação de saúde (health check) é um comando que o Docker repete pra perguntar "tá tudo bem?". Num site, ela abre a página. No PostgreSQL, é o `pg_isready`.

Eu uso em dois lugares:

- **Ordem de início**: a API só liga quando o banco tá saudável (`condition: service_healthy`).
- **Deploy**: o `docker compose up --wait` falha se um serviço não ficar saudável, e é isso que faz a versão anterior voltar.

## De quanto em quanto tempo perguntar

No começo as minhas APIs eram verificadas a cada 5 segundos. Cada verificação abria o Python só pra fazer um pedido, e isso gastava uns 9% de um núcleo do processador por API, o dia todo, sem nenhum visitante. Mudei pra 30 segundos e caiu pra cerca de 1%.

Pra o deploy continuar rápido, existe o `start_interval: 5s`: ele verifica a cada 5 segundos só enquanto tá ligando.

## Limites

O `mem_limit` define o máximo de memória de cada container. Sem ele, um vazamento num projeto poderia tomar a memória de todos os outros. Com ele, só o container culpado é parado, e ele reinicia.

Exemplo: [site-api-banco/compose.yaml](../../../examples/server/modelos/site-api-banco/compose.yaml)
