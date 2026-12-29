# [Post-Deploy Regression] PostgreSQL Tuning: booking (postgres)

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Following the latest release window, canary verification caught a regression on **PostgreSQL Tuning: booking (postgres)** (`DB010`).

- **Host / File:** `/etc/postgresql/16/main/conf.d/booking.conf`
- **Expected baseline:** **`max_connections = 200`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postgresql/16/main/conf.d/booking.conf` without replacing the entire file with a stub.
- Restore **`max_connections = 200`** and confirm the configuration parses cleanly.
