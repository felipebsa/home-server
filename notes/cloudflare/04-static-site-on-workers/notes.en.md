# A static site on Cloudflare Workers

[Português](notes.pt-BR.md)

Date: 2026-12-29. Updated on 2026-12-31, after moving a second site.

My main site, [felipebsa.com.br](https://felipebsa.com.br), is only HTML, CSS and images. It does not need my PC, so I moved it from Netlify to Cloudflare Workers. It now stays up even when the PC is off.

## Tunnel or Workers

| | Tunnel | Workers static assets |
|---|---|---|
| Where the files are | On my PC | On Cloudflare |
| PC turned off | The site goes down | The site stays up |
| Works for | Anything that runs in a container | Here, only sites without an API or a database |
| Who builds | The deploy timer on the PC | Cloudflare, after each push to `main` |

## 1. Two files in the repository

`wrangler.jsonc` tells Cloudflare which folder to publish. My site uses Astro, which puts the final files in `dist`:

```jsonc
{
  "name": "meusite",
  "compatibility_date": "2026-12-17",
  "assets": {
    "directory": "./dist",
    "not_found_handling": "404-page"
  }
}
```

`404-page` shows my own `404.html` when the address does not exist.

`public/_redirects` keeps old links working. One rule per line: old address, new address, code.

```text
/links / 301
```

`301` means the change is permanent.

## 2. Connect the repository

In the Cloudflare dashboard: **Workers & Pages > Create application > GitHub**. I gave access only to the repository of the site.

| Field | Value |
|---|---|
| Project name | The same as `name` in `wrangler.jsonc` |
| Build command | `npm run build` |
| Deploy command | `npx wrangler deploy` |

If the build needs a variable, it goes in the **Build** settings. The other list of variables only exists after the site is running. Mine needed the public address, or the preview image of the link came out incomplete. A new variable only applies to the next build.

At the end there is a `.workers.dev` address. I tested pages, redirects and the 404 there before touching the domain.

## 3. Move the domain

Cloudflare does not accept the domain in the Worker while a CNAME with the same name exists. So:

1. Write down the old record, to be able to go back.
2. In **DNS > Records**, delete only the CNAME of the main domain.
3. Right after, in the Worker: **Domains** tab, at the top of the page, and add a custom domain. It is not the **Domains** item in the side menu. Type the whole address, including the subdomain.

Between steps 2 and 3 the site is down, so I did one right after the other. Cloudflare creates the new record and the certificate.

`www` is another name, with its own record. Mine still goes through Netlify, which only redirects to the address without `www`.

### When the address was on the tunnel

Woodshop ran on my PC, so its address led to the tunnel. The order was:

1. In the tunnel, delete the route of that address.
2. In DNS, check if its CNAME is gone too, and delete it if not.
3. Add the custom domain in the Worker.

I kept the container running on the PC until the new address was tested. To go back, I would only have to create the route again.

At first I added the domain without the subdomain, and the site stayed down with error 1016 until I noticed. This error means that Cloudflare does not know where to send the address. The step is only done when the address appears in the list of the **Domains** tab.

## What I learned

- Changing the host is changing where a name points. The domain and the code stay the same.
- Test on the temporary address first. The domain is the last step.
- Other records in the same list, such as the email ones, have nothing to do with the site and should not be touched.

## References

- [Static assets](https://developers.cloudflare.com/workers/static-assets/)
- [Workers Builds](https://developers.cloudflare.com/workers/ci-cd/builds/)
- [Custom domains](https://developers.cloudflare.com/workers/configuration/routing/custom-domains/)
