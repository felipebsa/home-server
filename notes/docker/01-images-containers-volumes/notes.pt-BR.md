# Imagens, containers e volumes

[English](notes.en.md)

Data: 27/12/2026.

## O problema que o Docker resolve

Cada projeto precisa das próprias versões das coisas: um usa Python 3.12, outro usa 3.13, outro precisa de Node. Instalar tudo no mesmo sistema vira bagunça. O Docker empacota cada projeto com o que ele precisa.

## As palavras

- **Dockerfile**: a receita. Diz de qual sistema partir, o que instalar e o que rodar.
- **Imagem**: o resultado da receita. Ela não muda.
- **Container**: uma imagem rodando. Dá pra apagar e criar de novo a qualquer hora.
- **Volume**: um espaço de armazenamento fora do container. O que é salvo ali sobrevive quando o container é trocado.

Container não é máquina virtual: ele usa o kernel do Linux do próprio PC, por isso liga rápido e gasta pouca memória.

## A regra que ficou

Container é descartável, volume não. Todo deploy joga o container antigo fora. Se o banco gravasse dentro dele, todo deploy apagaria os dados. Por isso o PostgreSQL tem um volume, e por isso o `docker compose down -v` é perigoso: o `-v` apaga os volumes.

## PostgreSQL 18

A partir da versão 18, a imagem oficial espera o volume em `/var/lib/postgresql`. Até a 17 era `/var/lib/postgresql/data`. Além disso, os dados de uma versão principal não abrem em outra: eu mudei de versão copiando o banco, não reaproveitando o volume.

Lab relacionado: [lab-01](../../../lab-01-first-container/README.pt-BR.md)
