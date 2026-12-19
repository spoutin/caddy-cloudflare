# Caddy with Cloudflare DNS (`ghcr.io/spoutin/caddy-cloudflare`)

Minimal, automated multi-arch (`linux/amd64`, `linux/arm64`) Docker image **and standalone Linux binaries** built from the official `caddy:<version>-builder` and `caddy:<version>-alpine` images with `github.com/caddy-dns/cloudflare` compiled in.

## Docker Usage

```yaml
services:
  caddy:
    image: ghcr.io/spoutin/caddy-cloudflare:2
```

Available tags:
- `ghcr.io/spoutin/caddy-cloudflare:2`
- `ghcr.io/spoutin/caddy-cloudflare:latest`
- `ghcr.io/spoutin/caddy-cloudflare:<caddy-version>` (e.g., `2.11.9`)

## Standalone Binary Usage (Ubuntu / Debian LXC)

Download the latest `linux/amd64` binary directly from GitHub Releases:

```bash
curl -sSL -o /usr/bin/caddy \
  https://github.com/spoutin/caddy-cloudflare/releases/latest/download/caddy-linux-amd64
chmod +x /usr/bin/caddy
caddy version
```

*(Also published for `arm64` as `caddy-linux-arm64`, with `checksums.txt`.)*

## Automation
- **Dependabot** checks daily for new official `caddy` Docker tags and groups the `-builder` and `-alpine` bumps into a single PR.
- **PR validation** builds the image and verifies `dns.providers.cloudflare` is present in `caddy list-modules`.
- **Auto-merge** automatically approves and squash-merges passing Dependabot PRs, triggering a multi-arch GHCR publish + GitHub Release binary upload.
- **Weekly rebuild** (Sundays 04:00 UTC) picks up Alpine OS and `github.com/caddy-dns/cloudflare` security patches between Caddy releases.
