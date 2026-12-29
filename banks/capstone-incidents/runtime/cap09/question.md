# [SEV-1] Edge HAProxy + TLS Protocol + DNS Resolver Failure

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Edge proxies failed TLS compliance checks and dropped upstream backend routing.

**Scope & Acceptance Criteria:**
1. Fix `/etc/haproxy/haproxy.cfg` backend server port from `19999` to `8080`.
2. Harden `/etc/apache2/sites-available/edge-tls.conf` to `SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1`.
3. Confirm `haproxy -c -f /etc/haproxy/haproxy.cfg` passes.
