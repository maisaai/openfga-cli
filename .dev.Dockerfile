# Maisa fork: builder pinned to a chainguard/go digest with Go >= 1.27.5
# (go1.27.4 has CVE-2026-97044 and CVE-2026-97047, among others), -trimpath and
# upstream's "-s -w" ldflags, and the Apache-2.0 LICENSE shipped at /LICENSE
# next to /fga, the layout maisa-helm-tools copies from.
FROM cgr.dev/chainguard/go:1.27.5@sha256:3cf0f74ef97e2085ae7cfe05c06d434e2b7ea60f1ff65e2cafd6458ca520ccdc AS builder

WORKDIR /app

COPY . .
RUN CGO_ENABLED=0 GOTOOLCHAIN=local go build -trimpath -ldflags "-s -w" -o fga ./cmd/fga/main.go

FROM cgr.dev/chainguard/static@sha256:fc42af33e643f20d08baf03cddcc1c02ba57052dfb02edb0d79f3fc47bcea8d9

COPY --from=builder /app/fga /fga
COPY LICENSE /LICENSE
ENTRYPOINT ["/fga"]
