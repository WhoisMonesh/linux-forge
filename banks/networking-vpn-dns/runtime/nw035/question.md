# [Post-Deploy Regression] BIND9 DNS Zone File for horizon.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **BIND9 DNS Zone File for horizon.internal** (`NW035`).

- **Host / File:** `/etc/bind/zones/db.horizon.internal`
- **Expected baseline:** **`10.50.35.10`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/bind/zones/db.horizon.internal` without replacing the entire file with a stub.
- Restore **`10.50.35.10`** and confirm the configuration parses cleanly.
