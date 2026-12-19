FROM --platform=$BUILDPLATFORM caddy:2.11.9-builder AS builder

ARG TARGETOS=linux
ARG TARGETARCH=amd64

RUN GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
    xcaddy build --with github.com/caddy-dns/cloudflare

FROM scratch AS binary

COPY --from=builder /usr/bin/caddy /caddy

FROM caddy:2.11.9-alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
