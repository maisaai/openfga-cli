# Maisa fork: builder pinned to a chainguard/go digest with Go >= 1.27.5
# (go1.27.4 has CVE-2026-97044, CVE-2026-97047, CVE-2026-97048 and
# CVE-2026-97050; GOTOOLCHAIN=local makes this image decide the stdlib),
# -trimpath and upstream's "-s -w" ldflags, and the Apache-2.0 LICENSE shipped
# at /LICENSE next to /fga, the layout maisa-helm-tools copies from.
FROM cgr.dev/chainguard/go:latest@sha256:aa1eb9a38526c7d6e3709296d843e28665745bc4ff996308097b808b16eca381 AS builder

WORKDIR /app

COPY . .
RUN CGO_ENABLED=0 GOTOOLCHAIN=local go build -trimpath -ldflags "-s -w" -o fga ./cmd/fga/main.go

FROM cgr.dev/chainguard/static@sha256:9616212efb30553fb3426d2ce6dc82ff0c0199b209052683a76401331b654b80

COPY --from=builder /app/fga /fga
COPY LICENSE /LICENSE
ENTRYPOINT ["/fga"]
