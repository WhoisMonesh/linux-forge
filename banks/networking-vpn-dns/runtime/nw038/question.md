# [Post-Deploy Regression] BIND9 DNS Zone File for jet.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **BIND9 DNS Zone File for jet.internal** (`NW038`).

- **Host / File:** `/etc/bind/zones/db.jet.internal`
- **Expected baseline:** **`10.50.38.10`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/bind/zones/db.jet.internal` without replacing the entire file with a stub.
- Restore **`10.50.38.10`** and confirm the configuration parses cleanly.
