# [Post-Deploy Regression] BIND9 DNS Zone File for lens.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **BIND9 DNS Zone File for lens.internal** (`NW044`).

- **Host / File:** `/etc/bind/zones/db.lens.internal`
- **Expected baseline:** **`10.50.44.10`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/bind/zones/db.lens.internal` without replacing the entire file with a stub.
- Restore **`10.50.44.10`** and confirm the configuration parses cleanly.
