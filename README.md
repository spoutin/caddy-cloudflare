# Caddy with Cloudflare DNS (`ghcr.io/spoutin/caddy-cloudflare`)

Minimal, automated multi-arch (`linux/amd64`, `linux/arm64`) Docker image built from the official `caddy:<version>-builder` and `caddy:<version>-alpine` images with `github.com/caddy-dns/cloudflare` compiled in.

## Usage

```yaml
services:
  caddy:
    image: ghcr.io/spoutin/caddy-cloudflare:2
```

Available tags:
- `ghcr.io/spoutin/caddy-cloudflare:2`
- `ghcr.io/spoutin/caddy-cloudflare:latest`
- `ghcr.io/spoutin/caddy-cloudflare:<caddy-version>` (e.g., `2.11.9`)

## Automation
- **Dependabot** checks daily for new official `caddy` Docker tags and groups the `-builder` and `-alpine` bumps into a single PR.
- **PR validation** builds the image and verifies `dns.providers.cloudflare` is present in `caddy list-modules`.
- **Auto-merge** automatically approves and squash-merges passing Dependabot PRs, triggering a multi-arch publish to GHCR.
- **Weekly rebuild** (Sundays 04:00 UTC) picks up Alpine OS and `github.com/caddy-dns/cloudflare` security patches between Caddy releases.
