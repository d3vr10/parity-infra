# Cloudflare (public edge)

Creates a remotely-managed Cloudflare Tunnel, a proxied CNAME for `app_host`, Always Use HTTPS, and SSL mode `full`.

The k8s stack reads `tunnel_token` from remote state and writes it into a gitignored Helm values file plus a Kubernetes Secret. Nothing secret is committed.

Origin is Traefik `websecure` (`https://traefik.traefik.svc.cluster.local:443`) with `no_tls_verify` because Traefik uses its default certificate. Clients still only see Cloudflare HTTPS.
