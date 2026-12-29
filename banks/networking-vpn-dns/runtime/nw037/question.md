# [Post-Deploy Regression] BIND9 DNS Zone File for jade.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **BIND9 DNS Zone File for jade.internal** (`NW037`).

- **Host / File:** `/etc/bind/zones/db.jade.internal`
- **Expected baseline:** **`10.50.37.10`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/bind/zones/db.jade.internal` without replacing the entire file with a stub.
- Restore **`10.50.37.10`** and confirm the configuration parses cleanly.
