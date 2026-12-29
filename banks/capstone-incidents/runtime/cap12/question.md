# [SEV-1] BIND9 DNS Zone NXDOMAIN + Options + Resolver

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Internal services cannot resolve `api.corp.internal` and recursion is misconfigured.

**Scope & Acceptance Criteria:**
1. Fix `/etc/bind/zones/db.corp.internal` so the `api` A record points to `10.20.30.40` (not `192.0.2.99`).
2. Update `/etc/bind/named.conf.options` so `recursion yes;` is set inside the options block.
