# [SEV-1] TLS Certificate Path + Renewal Cron + Permissions

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

HTTPS ingress failed after cert renewal pointed at an expired directory and the private key had loose permissions.

**Scope & Acceptance Criteria:**
1. Update `/etc/nginx/conf.d/tls-edge.conf` so `ssl_certificate` uses `/etc/letsencrypt/live/corp/fullchain.pem`.
2. Tighten `/opt/tls/privkey.pem` mode to `0600`.
3. Update `/etc/cron.d/cert-renew` to run `certbot renew --quiet`.
