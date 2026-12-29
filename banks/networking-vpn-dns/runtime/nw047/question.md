# [Post-Deploy Regression] BIND9 DNS Zone File for meadow.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **BIND9 DNS Zone File for meadow.internal** (`NW047`).

- **Host / File:** `/etc/bind/zones/db.meadow.internal`
- **Expected baseline:** **`10.50.47.10`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/bind/zones/db.meadow.internal` without replacing the entire file with a stub.
- Restore **`10.50.47.10`** and confirm the configuration parses cleanly.
