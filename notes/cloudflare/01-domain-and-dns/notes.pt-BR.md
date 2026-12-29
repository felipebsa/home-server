# Domínio, nameservers e DNS

[English](notes.en.md)

Data: 27/12/2026. Escrita durante a montagem do servidor. Ainda vou estudar esse tema, com o [guia de estudo](../03-study-guide/notes.pt-BR.md).

## Quem faz o quê

- **Registrador**: onde eu comprei o domínio e onde eu renovo.
- **Nameservers**: dizem quem responde as perguntas sobre o domínio.
- **Registros de DNS**: as respostas. "Onde fica `woodshop`?"

Quando fui pro Cloudflare, eu não transferi o domínio. Ele continua no registrador, e eu só troquei os nameservers. Daí em diante, quem responde é o Cloudflare.

## Os registros que eu uso

- **A**: um nome leva a um endereço IP.
- **CNAME**: um nome leva a outro nome. Os meus subdomínios levam ao túnel.

Subdomínio é de graça. Com um domínio eu posso ter quantos projetos quiser: `woodshop.`, `aureaden.` e por aí vai.

## Nuvem laranja e nuvem cinza

- **Proxied (laranja)**: o visitante fala com o Cloudflare, que fala com o meu servidor. O endereço da minha casa não aparece.
- **DNS only (cinza)**: o Cloudflare só responde o endereço, e o visitante vai direto. Uso nos nomes que levam a outros serviços, como o `www` e os registros de e-mail.

O meu site principal ficou cinza enquanto tava no Netlify. Em 29/12/2026 eu [passei ele pro Cloudflare](../04-static-site-on-workers/notes.pt-BR.md).

## Cuidado na troca

Antes de trocar os nameservers, compare os registros importados com os antigos, um por um. Um registro que falta derruba um site ou um e-mail que tava funcionando. A troca pode levar de minutos a um dia pra chegar em todo mundo, porque as respostas ficam guardadas no caminho.
