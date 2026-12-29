# [SEV-1] Full Web Tier Outage: Nginx 502 + Apache VHost + UFW 443

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Customers are receiving `502 Bad Gateway` and HTTPS timeouts across the production web tier.

**Scope & Acceptance Criteria:**
1. Fix the upstream port inside `/etc/nginx/sites-available/edge.conf` so it forwards traffic to `127.0.0.1:8080` (not `127.0.0.1:19999`).
2. Fix `/etc/apache2/sites-available/backend.conf` so `ServerName` is `api.corp.internal`.
3. Ensure `/var/www/app/health.sh` is executable (`+x`) and allow `443/tcp` through `ufw`.
